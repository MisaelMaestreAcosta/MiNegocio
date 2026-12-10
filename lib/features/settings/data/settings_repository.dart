import 'package:drift/drift.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/database/data_environment.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';
import 'package:mi_negocio/features/inventory/data/inventory_repository.dart';
import 'package:mi_negocio/features/sales/data/sales_repository.dart';
import 'package:mi_negocio/features/settings/domain/pin_hasher.dart';
import 'package:mi_negocio/features/settings/domain/settings_models.dart';
import 'package:uuid/uuid.dart';

/// Persists business preferences, owner PIN security, audit trail and practice demo seeding (RF-001/002/027 / CA11).
class SettingsRepository {
  SettingsRepository(this._db);

  final AppDatabase _db;
  static const Uuid _uuid = Uuid();
  static const String _singletonId = 'default';

  /// Streams the active [BusinessProfileSettings] row or defaults.
  Stream<BusinessProfileSettings> watchBusinessProfile() {
    return (_db.select(_db.businessProfiles)
          ..where((t) => t.id.equals(_singletonId)))
        .watchSingleOrNull()
        .map((row) {
          if (row == null) return BusinessProfileSettings.defaults;
          return BusinessProfileSettings(
            id: row.id,
            name: row.name,
            currencyCode: row.currencyCode,
            costingMethod: row.costingMethod,
            themeMode: row.themeMode,
            backupFolderPath: row.backupFolderPath,
            secondaryBackupPath: row.secondaryBackupPath,
          );
        });
  }

  /// Creates or updates business profile and backup folder preferences.
  Future<void> saveBusinessProfile({
    required String name,
    String? themeMode,
    String? backupFolderPath,
    String? secondaryBackupPath,
  }) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw ArgumentError.value(
        name,
        'name',
        'El nombre del negocio no puede estar vacío.',
      );
    }

    final cleanPrimary = _emptyToNull(backupFolderPath);
    final cleanSecondary = _emptyToNull(secondaryBackupPath);
    final nowIso = DateTime.now().toUtc().toIso8601String();

    await _db.transaction(() async {
      final existing =
          await (_db.select(_db.businessProfiles)
                ..where((t) => t.id.equals(_singletonId)))
              .getSingleOrNull();
      final effectiveTheme =
          themeMode ??
          existing?.themeMode ??
          BusinessProfileSettings.defaults.themeMode;

      if (existing == null) {
        await _db
            .into(_db.businessProfiles)
            .insert(
              BusinessProfilesCompanion.insert(
                id: _singletonId,
                name: trimmedName,
                themeMode: Value(effectiveTheme),
                backupFolderPath: Value(cleanPrimary),
                secondaryBackupPath: Value(cleanSecondary),
                createdAt: nowIso,
                updatedAt: nowIso,
              ),
            );
      } else {
        await (_db.update(
          _db.businessProfiles,
        )..where((t) => t.id.equals(_singletonId))).write(
          BusinessProfilesCompanion(
            name: Value(trimmedName),
            themeMode: Value(effectiveTheme),
            backupFolderPath: Value(cleanPrimary),
            secondaryBackupPath: Value(cleanSecondary),
            updatedAt: Value(nowIso),
          ),
        );
      }

      await _insertAuditLog(
        eventType: 'BUSINESS_PROFILE_UPDATED',
        actorRole: AppUserRole.owner.dbValue,
        summary: 'Perfil actualizado: $trimmedName ($effectiveTheme)',
      );
    });
  }

  /// Streams the local Owner PIN and active role settings.
  Stream<SecuritySettingsState> watchSecurityConfig() {
    return (_db.select(_db.appSecurityConfigs)
          ..where((t) => t.id.equals(_singletonId)))
        .watchSingleOrNull()
        .map((row) {
          if (row == null) return SecuritySettingsState.defaults;
          return SecuritySettingsState(
            pinEnabled: row.pinEnabled,
            activeRole: AppUserRole.fromDb(row.activeRole),
            sellerCanViewCosts: row.sellerCanViewCosts,
            sellerCanViewReports: row.sellerCanViewReports,
          );
        });
  }

  /// Configures or updates the salted SHA-256 Owner PIN.
  Future<void> setOwnerPin({
    required String newPin,
    String? currentPin,
  }) async {
    PinHasher.validatePinFormat(newPin);
    final nowIso = DateTime.now().toUtc().toIso8601String();

    await _db.transaction(() async {
      final existing =
          await (_db.select(_db.appSecurityConfigs)
                ..where((t) => t.id.equals(_singletonId)))
              .getSingleOrNull();

      if (existing != null &&
          existing.pinEnabled &&
          existing.pinSalt != null &&
          existing.pinHash != null) {
        final ok =
            currentPin != null &&
            PinHasher.verifyPin(
              pin: currentPin,
              salt: existing.pinSalt!,
              expectedHash: existing.pinHash!,
            );
        if (!ok) {
          throw StateError('El PIN actual es incorrecto.');
        }
      }

      final salt = PinHasher.generateSalt();
      final hash = PinHasher.hashPin(pin: newPin, salt: salt);

      if (existing == null) {
        await _db
            .into(_db.appSecurityConfigs)
            .insert(
              AppSecurityConfigsCompanion.insert(
                id: _singletonId,
                pinEnabled: const Value(true),
                pinSalt: Value(salt),
                pinHash: Value(hash),
                activeRole: Value(AppUserRole.owner.dbValue),
                updatedAt: nowIso,
              ),
            );
      } else {
        await (_db.update(
          _db.appSecurityConfigs,
        )..where((t) => t.id.equals(_singletonId))).write(
          AppSecurityConfigsCompanion(
            pinEnabled: const Value(true),
            pinSalt: Value(salt),
            pinHash: Value(hash),
            updatedAt: Value(nowIso),
          ),
        );
      }

      await _insertAuditLog(
        eventType: 'PIN_UPDATED',
        actorRole: AppUserRole.owner.dbValue,
        summary: 'PIN de propietario configurado o actualizado.',
      );
    });
  }

  /// Disables the Owner PIN after verifying [currentPin].
  Future<void> disableOwnerPin({required String currentPin}) async {
    final nowIso = DateTime.now().toUtc().toIso8601String();
    await _db.transaction(() async {
      final existing =
          await (_db.select(_db.appSecurityConfigs)
                ..where((t) => t.id.equals(_singletonId)))
              .getSingleOrNull();
      if (existing == null || !existing.pinEnabled) return;

      if (existing.pinSalt != null && existing.pinHash != null) {
        final ok = PinHasher.verifyPin(
          pin: currentPin,
          salt: existing.pinSalt!,
          expectedHash: existing.pinHash!,
        );
        if (!ok) {
          throw StateError('El PIN actual es incorrecto.');
        }
      }

      await (_db.update(
        _db.appSecurityConfigs,
      )..where((t) => t.id.equals(_singletonId))).write(
        AppSecurityConfigsCompanion(
          pinEnabled: const Value(false),
          pinSalt: const Value(null),
          pinHash: const Value(null),
          updatedAt: Value(nowIso),
        ),
      );

      await _insertAuditLog(
        eventType: 'PIN_DISABLED',
        actorRole: AppUserRole.owner.dbValue,
        summary: 'PIN de propietario desactivado.',
      );
    });
  }

  /// Verifies [pin] against the persisted salted hash (returns true if PIN is disabled).
  Future<bool> verifyOwnerPin(String pin) async {
    final existing =
        await (_db.select(_db.appSecurityConfigs)
              ..where((t) => t.id.equals(_singletonId)))
            .getSingleOrNull();
    if (existing == null ||
        !existing.pinEnabled ||
        existing.pinSalt == null ||
        existing.pinHash == null) {
      return true;
    }
    return PinHasher.verifyPin(
      pin: pin,
      salt: existing.pinSalt!,
      expectedHash: existing.pinHash!,
    );
  }

  /// Switches active role (`OWNER` <-> `SELLER`), requiring [ownerPin] when unlocking Owner if PIN is enabled.
  Future<void> switchRole({
    required AppUserRole targetRole,
    String? ownerPin,
    bool? sellerCanViewCosts,
    bool? sellerCanViewReports,
  }) async {
    final nowIso = DateTime.now().toUtc().toIso8601String();

    await _db.transaction(() async {
      final existing =
          await (_db.select(_db.appSecurityConfigs)
                ..where((t) => t.id.equals(_singletonId)))
              .getSingleOrNull();

      if (targetRole == AppUserRole.owner &&
          existing != null &&
          existing.pinEnabled &&
          existing.pinSalt != null &&
          existing.pinHash != null) {
        final ok =
            ownerPin != null &&
            PinHasher.verifyPin(
              pin: ownerPin,
              salt: existing.pinSalt!,
              expectedHash: existing.pinHash!,
            );
        if (!ok) {
          throw StateError('PIN de propietario incorrecto.');
        }
      }

      if (existing == null) {
        await _db
            .into(_db.appSecurityConfigs)
            .insert(
              AppSecurityConfigsCompanion.insert(
                id: _singletonId,
                activeRole: Value(targetRole.dbValue),
                sellerCanViewCosts: Value(sellerCanViewCosts ?? false),
                sellerCanViewReports: Value(sellerCanViewReports ?? false),
                updatedAt: nowIso,
              ),
            );
      } else {
        await (_db.update(
          _db.appSecurityConfigs,
        )..where((t) => t.id.equals(_singletonId))).write(
          AppSecurityConfigsCompanion(
            activeRole: Value(targetRole.dbValue),
            sellerCanViewCosts: sellerCanViewCosts == null
                ? const Value.absent()
                : Value(sellerCanViewCosts),
            sellerCanViewReports: sellerCanViewReports == null
                ? const Value.absent()
                : Value(sellerCanViewReports),
            updatedAt: Value(nowIso),
          ),
        );
      }

      await _insertAuditLog(
        eventType: 'ROLE_CHANGED',
        actorRole: targetRole.dbValue,
        summary: 'Modo de acceso cambiado a ${targetRole.labelEs}.',
      );
    });
  }

  /// Streams recorded database backups ordered newest first.
  Stream<List<BackupRecord>> watchBackupRecords() {
    return (_db.select(_db.backupRecords)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  /// Streams the latest audit trail entries ordered newest first.
  Stream<List<AuditLog>> watchRecentAuditLogs({int limit = 25}) {
    return (_db.select(_db.auditLogs)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
          ..limit(limit))
        .watch();
  }

  /// Appends an entry to the immutable audit trail.
  Future<void> appendAuditLog({
    required String eventType,
    required String actorRole,
    required String summary,
  }) async {
    await _insertAuditLog(
      eventType: eventType,
      actorRole: actorRole,
      summary: summary,
    );
  }

  /// Seeds sample stationery data strictly inside [DataEnvironment.practice] (CA11).
  Future<void> seedPracticeDemoData({
    required DataEnvironment environment,
  }) async {
    if (environment != DataEnvironment.practice) {
      throw StateError(
        'Solo se pueden cargar datos de ejemplo en modo práctica.',
      );
    }

    final existingProducts = await (_db.select(
      _db.products,
    )..where((t) => t.isActive.equals(true))).get();
    if (existingProducts.isNotEmpty) {
      return;
    }

    final inventoryRepo = InventoryRepository(_db);
    final salesRepo = SalesRepository(_db);

    await inventoryRepo.saveProduct(
      name: 'Cuaderno profesional',
      variantLabel: '100 hojas cuadriculado',
      categoryName: 'Cuadernos',
      salePrice: const Money.fromPesos(9500),
      unitCost: const Money.fromPesos(6100),
      minStockMilli: Quantity.fromUnits(5).milli,
      initialStockMilli: Quantity.fromUnits(20).milli,
    );
    await inventoryRepo.saveProduct(
      name: 'Bolígrafo negro',
      variantLabel: 'Punta fina',
      categoryName: 'Escritura',
      salePrice: const Money.fromPesos(1500),
      unitCost: const Money.fromPesos(700),
      minStockMilli: Quantity.fromUnits(12).milli,
      initialStockMilli: Quantity.fromUnits(30).milli,
      presentationName: 'Caja x12',
      unitsPerPresentationMilli: Quantity.fromUnits(12).milli,
    );
    await inventoryRepo.saveProduct(
      name: 'Borrador escolar',
      variantLabel: 'Blanco',
      categoryName: 'Útiles escolares',
      salePrice: const Money.fromPesos(1000),
      unitCost: const Money.fromPesos(450),
      minStockMilli: Quantity.fromUnits(10).milli,
      initialStockMilli: Quantity.fromUnits(8).milli,
    );
    await inventoryRepo.saveProduct(
      name: 'Resma papel carta',
      variantLabel: '75 g x 500 hojas',
      categoryName: 'Papeles y cartulinas',
      salePrice: const Money.fromPesos(16500),
      unitCost: const Money.fromPesos(11500),
      minStockMilli: Quantity.fromUnits(4).milli,
      initialStockMilli: Quantity.fromUnits(10).milli,
    );
    await salesRepo.saveService(
      name: 'Fotocopia B/N carta',
      defaultPriceCop4: const Money.fromPesos(200).cop4,
      estimatedUnitCostCop4: const Money.fromPesos(60).cop4,
    );

    await _insertAuditLog(
      eventType: 'PRACTICE_SEEDED',
      actorRole: AppUserRole.owner.dbValue,
      summary: 'Datos de ejemplo cargados en la base de práctica.',
    );
  }

  Future<void> _insertAuditLog({
    required String eventType,
    required String actorRole,
    required String summary,
  }) async {
    await _db
        .into(_db.auditLogs)
        .insert(
          AuditLogsCompanion.insert(
            id: _uuid.v7(),
            eventType: eventType,
            actorRole: actorRole,
            summary: summary,
            createdAt: DateTime.now().toUtc().toIso8601String(),
          ),
        );
  }

  String? _emptyToNull(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }
}
