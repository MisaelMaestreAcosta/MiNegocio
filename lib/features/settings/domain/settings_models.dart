/// Active user access role in the stationery desktop application (RF-002).
enum AppUserRole {
  owner('OWNER', 'Propietario'),
  seller('SELLER', 'Vendedor / Mostrador');

  const AppUserRole(this.dbValue, this.labelEs);

  final String dbValue;
  final String labelEs;

  /// Parses the persisted [dbValue] into an [AppUserRole].
  static AppUserRole fromDb(String raw) {
    return AppUserRole.values.firstWhere(
      (r) => r.dbValue == raw,
      orElse: () => AppUserRole.owner,
    );
  }
}

/// Classification of local SQLite database backups (RF-025 / CA09).
enum BackupKind {
  manual('MANUAL', 'Manual'),
  preRestore('PRE_RESTORE', 'Previo a restauración'),
  automatic('AUTO', 'Automático');

  const BackupKind(this.dbValue, this.labelEs);

  final String dbValue;
  final String labelEs;

  /// Parses the persisted [dbValue] into a [BackupKind].
  static BackupKind fromDb(String raw) {
    return BackupKind.values.firstWhere(
      (k) => k.dbValue == raw,
      orElse: () => BackupKind.manual,
    );
  }
}

/// Business profile preferences stored locally in `business_profiles` (RF-027).
class BusinessProfileSettings {
  const BusinessProfileSettings({
    required this.id,
    required this.name,
    required this.currencyCode,
    required this.costingMethod,
    required this.themeMode,
    this.backupFolderPath,
    this.secondaryBackupPath,
  });

  final String id;
  final String name;
  final String currencyCode;
  final String costingMethod;
  final String themeMode;
  final String? backupFolderPath;
  final String? secondaryBackupPath;

  static const defaults = BusinessProfileSettings(
    id: 'default',
    name: 'Papelería familiar',
    currencyCode: 'COP',
    costingMethod: 'WEIGHTED_AVERAGE',
    themeMode: 'LIGHT',
  );
}

/// Local role access and Owner PIN configuration state (RF-001 / RF-002 / RNF-005).
class SecuritySettingsState {
  const SecuritySettingsState({
    required this.pinEnabled,
    required this.activeRole,
    required this.sellerCanViewCosts,
    required this.sellerCanViewReports,
  });

  final bool pinEnabled;
  final AppUserRole activeRole;
  final bool sellerCanViewCosts;
  final bool sellerCanViewReports;

  static const defaults = SecuritySettingsState(
    pinEnabled: false,
    activeRole: AppUserRole.owner,
    sellerCanViewCosts: false,
    sellerCanViewReports: false,
  );
}

/// Result of verifying a backup SQLite file's header, checksum and integrity (CA09).
class BackupVerificationResult {
  const BackupVerificationResult({
    required this.isValid,
    this.sha256Checksum,
    this.fileSizeBytes,
    this.schemaVersion,
    this.errorMessage,
  });

  final bool isValid;
  final String? sha256Checksum;
  final int? fileSizeBytes;
  final int? schemaVersion;
  final String? errorMessage;
}

/// Result returned after creating and verifying a hot SQLite backup (CA09).
class BackupCreationResult {
  const BackupCreationResult({
    required this.recordId,
    required this.filePath,
    this.secondaryFilePath,
    required this.sha256Checksum,
    required this.fileSizeBytes,
  });

  final String recordId;
  final String filePath;
  final String? secondaryFilePath;
  final String sha256Checksum;
  final int fileSizeBytes;
}

/// Result returned after taking a pre-restore snapshot and replacing the database file (CA09).
class RestoreResult {
  const RestoreResult({
    required this.restoredFromPath,
    required this.preRestoreBackupPath,
    required this.verifiedChecksum,
  });

  final String restoredFromPath;
  final String preRestoreBackupPath;
  final String verifiedChecksum;
}
