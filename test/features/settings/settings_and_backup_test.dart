import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/database/data_environment.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';
import 'package:mi_negocio/features/inventory/data/inventory_repository.dart';
import 'package:mi_negocio/features/settings/data/backup_service.dart';
import 'package:mi_negocio/features/settings/data/settings_repository.dart';
import 'package:mi_negocio/features/settings/domain/settings_models.dart';
import 'package:path/path.dart' as p;

void main() {
  const backupService = BackupService();

  test(
    'CA09: creates verified hot SQLite backup, rejects corrupt restore, snapshots pre-restore and restores cleanly',
    () async {
      final tempRoot = await Directory.systemTemp.createTemp('minegocio_ca09_');
      AppDatabase? db;
      try {
        final prodFile = await resolveDatabaseFile(
          DataEnvironment.production,
          baseDirOverride: tempRoot,
        );
        final primaryDir = Directory(p.join(tempRoot.path, 'backups'));
        final secondaryDir = Directory(p.join(tempRoot.path, 'usb_mirror'));
        final preRestoreDir = Directory(p.join(tempRoot.path, 'pre_restore'));

        db = AppDatabase.forFile(prodFile);
        var settingsRepo = SettingsRepository(db);
        var inventoryRepo = InventoryRepository(db);

        await settingsRepo.saveBusinessProfile(
          name: 'Papelería Estrella',
          themeMode: 'LIGHT',
          backupFolderPath: primaryDir.path,
          secondaryBackupPath: secondaryDir.path,
        );
        await inventoryRepo.saveProduct(
          name: 'Cuaderno de prueba',
          salePrice: const Money.fromPesos(8000),
          unitCost: const Money.fromPesos(5000),
          initialStockMilli: Quantity.fromUnits(10).milli,
        );

        final backupResult = await backupService.createBackup(
          db: db,
          environment: DataEnvironment.production,
          destinationDir: primaryDir,
          secondaryDir: secondaryDir,
        );

        final primaryBackupFile = File(backupResult.filePath);
        expect(await primaryBackupFile.exists(), isTrue);
        expect(
          await File(backupResult.secondaryFilePath!).exists(),
          isTrue,
        );

        final verification = await backupService.verifyBackupFile(
          primaryBackupFile,
          expectedSha256: backupResult.sha256Checksum,
        );
        expect(verification.isValid, isTrue);
        expect(verification.schemaVersion, 7);

        // Mutate live database after backup.
        await inventoryRepo.saveProduct(
          name: 'Producto temporal',
          salePrice: const Money.fromPesos(3000),
          initialStockMilli: Quantity.fromUnits(2).milli,
        );
        expect(await db.select(db.products).get(), hasLength(2));

        // Reject corrupt non-SQLite file before touching live DB.
        final corruptFile = File(p.join(tempRoot.path, 'corrupt.db'));
        await corruptFile.writeAsString('corrupt-bytes-not-sqlite');
        await expectLater(
          () => backupService.restoreBackup(
            db: db!,
            environment: DataEnvironment.production,
            backupFile: corruptFile,
            baseDirOverride: tempRoot,
            preRestoreDir: preRestoreDir,
          ),
          throwsStateError,
        );
        expect(await db.select(db.products).get(), hasLength(2));

        // Restore valid backup.
        final restoreResult = await backupService.restoreBackup(
          db: db,
          environment: DataEnvironment.production,
          backupFile: primaryBackupFile,
          expectedSha256: backupResult.sha256Checksum,
          baseDirOverride: tempRoot,
          preRestoreDir: preRestoreDir,
        );
        db = null;

        final preRestoreCheck = await backupService.verifyBackupFile(
          File(restoreResult.preRestoreBackupPath),
        );
        expect(preRestoreCheck.isValid, isTrue);

        // Reopen restored DB and verify pre-mutation state is back.
        db = AppDatabase.forFile(prodFile);
        final restoredProducts = await db.select(db.products).get();
        expect(restoredProducts, hasLength(1));
        expect(restoredProducts.single.name, 'Cuaderno de prueba');

        final restoredProfile = await SettingsRepository(
          db,
        ).watchBusinessProfile().first;
        expect(restoredProfile.name, 'Papelería Estrella');
      } finally {
        await db?.close();
        if (await tempRoot.exists()) {
          await tempRoot.delete(recursive: true);
        }
      }
    },
  );

  test(
    'CA11: guards production data from practice seed/reset and keeps minegocio_real.db untouched',
    () async {
      final tempRoot = await Directory.systemTemp.createTemp('minegocio_ca11_');
      AppDatabase? prodDb;
      AppDatabase? practiceDb;
      try {
        final prodFile = await resolveDatabaseFile(
          DataEnvironment.production,
          baseDirOverride: tempRoot,
        );
        final practiceFile = await resolveDatabaseFile(
          DataEnvironment.practice,
          baseDirOverride: tempRoot,
        );

        prodDb = AppDatabase.forFile(prodFile);
        await InventoryRepository(prodDb).saveProduct(
          name: 'Producto real de producción',
          salePrice: const Money.fromPesos(4500),
          initialStockMilli: Quantity.fromUnits(5).milli,
        );

        // Production guards must block seeding or resetting.
        await expectLater(
          () => SettingsRepository(
            prodDb!,
          ).seedPracticeDemoData(environment: DataEnvironment.production),
          throwsStateError,
        );
        await expectLater(
          () => backupService.resetPracticeDatabase(
            db: prodDb!,
            environment: DataEnvironment.production,
            baseDirOverride: tempRoot,
          ),
          throwsStateError,
        );

        // Practice environment can seed and reset cleanly without affecting production.
        practiceDb = AppDatabase.forFile(practiceFile);
        await SettingsRepository(
          practiceDb,
        ).seedPracticeDemoData(environment: DataEnvironment.practice);
        expect(
          (await practiceDb.select(practiceDb.products).get()).length,
          greaterThanOrEqualTo(4),
        );

        await backupService.resetPracticeDatabase(
          db: practiceDb,
          environment: DataEnvironment.practice,
          baseDirOverride: tempRoot,
        );
        practiceDb = null;

        expect(await practiceFile.exists(), isFalse);
        final prodProducts = await prodDb.select(prodDb.products).get();
        expect(prodProducts, hasLength(1));
        expect(prodProducts.single.name, 'Producto real de producción');
      } finally {
        await prodDb?.close();
        await practiceDb?.close();
        if (await tempRoot.exists()) {
          await tempRoot.delete(recursive: true);
        }
      }
    },
  );

  test(
    'RF-001 / RF-002: hashes Owner PIN with salt, guards role unlock and records audit trail',
    () async {
      final db = AppDatabase.inMemory();
      addTearDown(db.close);
      final repo = SettingsRepository(db);

      await repo.setOwnerPin(newPin: '1234');
      final rawSecurity = await db.select(db.appSecurityConfigs).getSingle();
      expect(rawSecurity.pinEnabled, isTrue);
      expect(rawSecurity.pinSalt, isNotEmpty);
      expect(rawSecurity.pinHash, isNot('1234'));

      // Switching to seller needs no PIN.
      await repo.switchRole(targetRole: AppUserRole.seller);
      var state = await repo.watchSecurityConfig().first;
      expect(state.activeRole, AppUserRole.seller);

      // Unlocking owner requires valid PIN.
      await expectLater(
        () => repo.switchRole(targetRole: AppUserRole.owner, ownerPin: '9999'),
        throwsStateError,
      );

      await repo.switchRole(targetRole: AppUserRole.owner, ownerPin: '1234');
      state = await repo.watchSecurityConfig().first;
      expect(state.activeRole, AppUserRole.owner);

      final logs = await repo.watchRecentAuditLogs().first;
      expect(logs.any((l) => l.eventType == 'PIN_UPDATED'), isTrue);
      expect(logs.any((l) => l.eventType == 'ROLE_CHANGED'), isTrue);
    },
  );
}
