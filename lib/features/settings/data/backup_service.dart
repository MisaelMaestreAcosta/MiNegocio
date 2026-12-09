import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/database/data_environment.dart';
import 'package:mi_negocio/features/settings/domain/settings_models.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

/// Executes verified SQLite hot backups (`VACUUM INTO`), integrity checks, restores and practice resets (RF-025/026 / CA09 / CA11).
class BackupService {
  const BackupService();

  static const Uuid _uuid = Uuid();
  static const String _sqliteMagicHeader = 'SQLite format 3\x00';

  /// Validates that [file] exists, has a valid SQLite header, matches [expectedSha256] and passes `PRAGMA integrity_check`.
  Future<BackupVerificationResult> verifyBackupFile(
    File file, {
    String? expectedSha256,
  }) async {
    if (!await file.exists()) {
      return const BackupVerificationResult(
        isValid: false,
        errorMessage: 'El archivo de respaldo no existe.',
      );
    }

    final bytes = await file.readAsBytes();
    if (bytes.length < 100) {
      return const BackupVerificationResult(
        isValid: false,
        errorMessage: 'El archivo es demasiado pequeño para ser un respaldo SQLite válido.',
      );
    }

    final header = latin1.decode(bytes.sublist(0, 16), allowInvalid: true);
    if (header != _sqliteMagicHeader) {
      return const BackupVerificationResult(
        isValid: false,
        errorMessage: 'El archivo seleccionado no corresponde a una base de datos SQLite válida.',
      );
    }

    final checksum = sha256.convert(bytes).toString();
    if (expectedSha256 != null && checksum != expectedSha256) {
      return BackupVerificationResult(
        isValid: false,
        sha256Checksum: checksum,
        fileSizeBytes: bytes.length,
        errorMessage: 'El checksum SHA-256 del respaldo no coincide.',
      );
    }

    final tempDir = await Directory.systemTemp.createTemp('minegocio_verify_');
    final probeFile = File(p.join(tempDir.path, 'probe.db'));
    await file.copy(probeFile.path);
    final probeDb = AppDatabase.forFile(probeFile);
    try {
      final integrityRow = await probeDb
          .customSelect('PRAGMA integrity_check;')
          .getSingle();
      final integrityValue =
          integrityRow.data.values.first?.toString().toLowerCase() ?? '';
      if (integrityValue != 'ok') {
        return BackupVerificationResult(
          isValid: false,
          sha256Checksum: checksum,
          fileSizeBytes: bytes.length,
          errorMessage: 'Fallo de integridad SQLite: $integrityValue',
        );
      }

      final versionRow = await probeDb
          .customSelect('PRAGMA user_version;')
          .getSingle();
      final schemaVer = versionRow.read<int>('user_version');
      if (schemaVer < 1) {
        return BackupVerificationResult(
          isValid: false,
          sha256Checksum: checksum,
          fileSizeBytes: bytes.length,
          schemaVersion: schemaVer,
          errorMessage: 'La base de datos no contiene esquema MiNegocio válido.',
        );
      }

      return BackupVerificationResult(
        isValid: true,
        sha256Checksum: checksum,
        fileSizeBytes: bytes.length,
        schemaVersion: schemaVer,
      );
    } catch (error) {
      return BackupVerificationResult(
        isValid: false,
        sha256Checksum: checksum,
        fileSizeBytes: bytes.length,
        errorMessage: 'No se pudo abrir o verificar el respaldo: $error',
      );
    } finally {
      await probeDb.close();
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    }
  }

  /// Creates an atomic hot backup via `VACUUM INTO`, verifies it, optionally mirrors it, and persists metadata.
  Future<BackupCreationResult> createBackup({
    required AppDatabase db,
    required DataEnvironment environment,
    required Directory destinationDir,
    Directory? secondaryDir,
    BackupKind kind = BackupKind.manual,
    String? notes,
  }) async {
    if (!await destinationDir.exists()) {
      await destinationDir.create(recursive: true);
    }

    final backupFile = _nextUniqueBackupFile(destinationDir, environment, kind);
    final escapedPath = backupFile.path.replaceAll("'", "''");
    await db.customStatement("VACUUM INTO '$escapedPath';");

    final verification = await verifyBackupFile(backupFile);
    if (!verification.isValid || verification.sha256Checksum == null) {
      if (await backupFile.exists()) {
        await backupFile.delete();
      }
      throw StateError(
        verification.errorMessage ?? 'No se pudo verificar el respaldo generado.',
      );
    }

    String? secondaryFilePath;
    if (secondaryDir != null) {
      if (!await secondaryDir.exists()) {
        await secondaryDir.create(recursive: true);
      }
      final mirrorPath = p.join(secondaryDir.path, p.basename(backupFile.path));
      await backupFile.copy(mirrorPath);
      secondaryFilePath = mirrorPath;
    }

    final recordId = _uuid.v7();
    final nowIso = DateTime.now().toUtc().toIso8601String();
    await db
        .into(db.backupRecords)
        .insert(
          BackupRecordsCompanion.insert(
            id: recordId,
            environment: environment.name,
            filePath: backupFile.path,
            secondaryFilePath: Value(secondaryFilePath),
            fileSizeBytes: verification.fileSizeBytes!,
            sha256Checksum: verification.sha256Checksum!,
            schemaVersionAtBackup: verification.schemaVersion ?? db.schemaVersion,
            backupKind: kind.dbValue,
            notes: Value(notes),
            createdAt: nowIso,
          ),
        );

    await db
        .into(db.auditLogs)
        .insert(
          AuditLogsCompanion.insert(
            id: _uuid.v7(),
            eventType: 'BACKUP_CREATED',
            actorRole: 'OWNER',
            summary:
                'Respaldo ${kind.labelEs} (${environment.name}) verificado · ${verification.sha256Checksum!.substring(0, 12)}',
            createdAt: nowIso,
          ),
        );

    return BackupCreationResult(
      recordId: recordId,
      filePath: backupFile.path,
      secondaryFilePath: secondaryFilePath,
      sha256Checksum: verification.sha256Checksum!,
      fileSizeBytes: verification.fileSizeBytes!,
    );
  }

  /// Verifies [backupFile], saves a pre-restore snapshot, closes [db] and replaces the environment file safely.
  Future<RestoreResult> restoreBackup({
    required AppDatabase db,
    required DataEnvironment environment,
    required File backupFile,
    String? expectedSha256,
    Directory? baseDirOverride,
    required Directory preRestoreDir,
  }) async {
    final verification = await verifyBackupFile(
      backupFile,
      expectedSha256: expectedSha256,
    );
    if (!verification.isValid || verification.sha256Checksum == null) {
      throw StateError(
        verification.errorMessage ?? 'El archivo de respaldo no es válido.',
      );
    }

    final preRestore = await createBackup(
      db: db,
      environment: environment,
      destinationDir: preRestoreDir,
      kind: BackupKind.preRestore,
      notes: 'Respaldo automático previo a restauración desde ${p.basename(backupFile.path)}',
    );

    final targetDbFile = await resolveDatabaseFile(
      environment,
      baseDirOverride: baseDirOverride,
    );

    await db.close();
    await _deleteSidecarFiles(targetDbFile);
    await backupFile.copy(targetDbFile.path);

    return RestoreResult(
      restoredFromPath: backupFile.path,
      preRestoreBackupPath: preRestore.filePath,
      verifiedChecksum: verification.sha256Checksum!,
    );
  }

  /// Closes and deletes the Practice SQLite file without touching Production (CA11).
  Future<void> resetPracticeDatabase({
    required AppDatabase db,
    required DataEnvironment environment,
    Directory? baseDirOverride,
  }) async {
    if (environment != DataEnvironment.practice) {
      throw StateError(
        'Solo se puede reiniciar la base de datos en modo práctica.',
      );
    }

    final practiceDbFile = await resolveDatabaseFile(
      environment,
      baseDirOverride: baseDirOverride,
    );

    await db.close();
    await _deleteSidecarFiles(practiceDbFile);
    if (await practiceDbFile.exists()) {
      await practiceDbFile.delete();
    }
  }

  File _nextUniqueBackupFile(
    Directory dir,
    DataEnvironment environment,
    BackupKind kind,
  ) {
    final now = DateTime.now();
    final stamp =
        '${now.year.toString().padLeft(4, '0')}'
        '${now.month.toString().padLeft(2, '0')}'
        '${now.day.toString().padLeft(2, '0')}_'
        '${now.hour.toString().padLeft(2, '0')}'
        '${now.minute.toString().padLeft(2, '0')}'
        '${now.second.toString().padLeft(2, '0')}_'
        '${now.millisecond.toString().padLeft(3, '0')}';
    final prefix = kind == BackupKind.preRestore ? 'prerestore' : 'backup';
    var candidate = File(
      p.join(dir.path, 'minegocio_${environment.name}_${prefix}_$stamp.db'),
    );
    var suffix = 1;
    while (candidate.existsSync()) {
      candidate = File(
        p.join(
          dir.path,
          'minegocio_${environment.name}_${prefix}_${stamp}_$suffix.db',
        ),
      );
      suffix++;
    }
    return candidate;
  }

  Future<void> _deleteSidecarFiles(File dbFile) async {
    final wal = File('${dbFile.path}-wal');
    final shm = File('${dbFile.path}-shm');
    if (await wal.exists()) {
      await wal.delete();
    }
    if (await shm.exists()) {
      await shm.delete();
    }
  }
}
