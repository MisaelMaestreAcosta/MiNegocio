import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/features/settings/data/backup_service.dart';
import 'package:mi_negocio/features/settings/data/settings_repository.dart';
import 'package:mi_negocio/features/settings/domain/settings_models.dart';

/// Provides [SettingsRepository] bound to the active [AppDatabase].
final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return SettingsRepository(db);
});

/// Provides [BackupService] for verified SQLite backups, restores and practice resets.
final backupServiceProvider = Provider<BackupService>((ref) {
  return const BackupService();
});

/// Streams the active [BusinessProfileSettings] from SQLite.
final businessProfileProvider = StreamProvider<BusinessProfileSettings>((ref) {
  return ref.watch(settingsRepositoryProvider).watchBusinessProfile();
});

/// Streams the active [SecuritySettingsState] (PIN enabled, active role).
final securityConfigProvider = StreamProvider<SecuritySettingsState>((ref) {
  return ref.watch(settingsRepositoryProvider).watchSecurityConfig();
});

/// Streams persisted backup history records ordered newest first.
final backupRecordsProvider = StreamProvider<List<BackupRecord>>((ref) {
  return ref.watch(settingsRepositoryProvider).watchBackupRecords();
});

/// Streams recent audit log entries ordered newest first.
final recentAuditLogsProvider = StreamProvider<List<AuditLog>>((ref) {
  return ref.watch(settingsRepositoryProvider).watchRecentAuditLogs();
});
