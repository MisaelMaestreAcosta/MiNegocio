import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/database/data_environment.dart';
import 'package:mi_negocio/core/theme/app_theme.dart';
import 'package:mi_negocio/features/settings/application/settings_providers.dart';
import 'package:mi_negocio/features/settings/domain/settings_models.dart';
import 'package:mi_negocio/l10n/app_localizations.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Settings, local vs practice environment, owner PIN security and verified SQLite backups screen (RF-001/002/025/026/027 / CA09 / CA11).
class SettingsPage extends ConsumerStatefulWidget {
  const SettingsPage({super.key});

  @override
  ConsumerState<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<SettingsPage> {
  final _profileFormKey = GlobalKey<FormState>();
  final _businessNameCtrl = TextEditingController();
  final _primaryFolderCtrl = TextEditingController();
  final _secondaryFolderCtrl = TextEditingController();

  bool _hydratedProfile = false;
  String _selectedTheme = 'LIGHT';
  bool _busy = false;

  @override
  void dispose() {
    _businessNameCtrl.dispose();
    _primaryFolderCtrl.dispose();
    _secondaryFolderCtrl.dispose();
    super.dispose();
  }

  void _syncProfileControllers(BusinessProfileSettings profile) {
    if (_hydratedProfile) return;
    _hydratedProfile = true;
    _businessNameCtrl.text = profile.name;
    _primaryFolderCtrl.text = profile.backupFolderPath ?? '';
    _secondaryFolderCtrl.text = profile.secondaryBackupPath ?? '';
    _selectedTheme = profile.themeMode;
  }

  Future<void> _pickFolder(TextEditingController target) async {
    final path = await FilePicker.platform.getDirectoryPath(
      dialogTitle: 'Seleccionar carpeta de respaldos',
    );
    if (path != null && mounted) {
      setState(() => target.text = path);
    }
  }

  Future<void> _saveProfile() async {
    if (!_profileFormKey.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      await ref
          .read(settingsRepositoryProvider)
          .saveBusinessProfile(
            name: _businessNameCtrl.text,
            themeMode: _selectedTheme,
            backupFolderPath: _primaryFolderCtrl.text,
            secondaryBackupPath: _secondaryFolderCtrl.text,
          );

      ref.read(themeModeProvider.notifier).state = _selectedTheme == 'DARK'
          ? ThemeMode.dark
          : ThemeMode.light;

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Configuración del negocio guardada.')),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error al guardar: $error')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _createBackup() async {
    setState(() => _busy = true);
    try {
      final supportDir = await getApplicationSupportDirectory();
      final configuredPrimary = _primaryFolderCtrl.text.trim();
      final primaryDir = Directory(
        configuredPrimary.isNotEmpty
            ? configuredPrimary
            : p.join(supportDir.path, 'backups'),
      );
      final configuredSecondary = _secondaryFolderCtrl.text.trim();
      final secondaryDir = configuredSecondary.isNotEmpty
          ? Directory(configuredSecondary)
          : null;

      final db = ref.read(appDatabaseProvider);
      final environment = ref.read(dataEnvironmentProvider);
      final result = await ref
          .read(backupServiceProvider)
          .createBackup(
            db: db,
            environment: environment,
            destinationDir: primaryDir,
            secondaryDir: secondaryDir,
          );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Respaldo verificado (SHA-256: ${result.sha256Checksum.substring(0, 12)}…) guardado en ${result.filePath}',
            ),
          ),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error al respaldar: $error')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _verifyExistingRecord(BackupRecord record) async {
    setState(() => _busy = true);
    try {
      final result = await ref
          .read(backupServiceProvider)
          .verifyBackupFile(
            File(record.filePath),
            expectedSha256: record.sha256Checksum,
          );
      if (!mounted) return;

      final msg = result.isValid
          ? 'Respaldo íntegro (esquema v${result.schemaVersion}, SHA-256 verificado).'
          : 'Verificación fallida: ${result.errorMessage}';
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _restoreFromFile() async {
    final picked = await FilePicker.platform.pickFiles(
      dialogTitle: 'Seleccionar respaldo SQLite (.db)',
      type: FileType.custom,
      allowedExtensions: const ['db'],
    );
    final selectedPath = picked?.files.single.path;
    if (selectedPath == null || !mounted) return;

    setState(() => _busy = true);
    try {
      final backupFile = File(selectedPath);
      final verification = await ref
          .read(backupServiceProvider)
          .verifyBackupFile(backupFile);
      if (!mounted) return;

      if (!verification.isValid) {
        await showDialog<void>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Respaldo inválido o corrupto'),
            content: Text(
              verification.errorMessage ??
                  'El archivo no pasó la verificación de integridad.',
            ),
            actions: [
              FilledButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: const Text('Entendido'),
              ),
            ],
          ),
        );
        return;
      }

      final confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Confirmar restauración'),
          content: Text(
            'El archivo pasó la verificación SQLite (esquema v${verification.schemaVersion}, SHA-256: ${verification.sha256Checksum?.substring(0, 12)}…).\n\n'
            'Antes de reemplazar la base activa, MiNegocio guardará una copia preventiva automática del estado actual.\n\n'
            '¿Deseas restaurar desde:\n$selectedPath?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Restaurar ahora'),
            ),
          ],
        ),
      );
      if (confirmed != true || !mounted) return;

      final supportDir = await getApplicationSupportDirectory();
      final preRestoreDir = Directory(
        p.join(supportDir.path, 'backups', 'pre_restore'),
      );
      final db = ref.read(appDatabaseProvider);
      final env = ref.read(dataEnvironmentProvider);

      final result = await ref
          .read(backupServiceProvider)
          .restoreBackup(
            db: db,
            environment: env,
            backupFile: backupFile,
            expectedSha256: verification.sha256Checksum,
            preRestoreDir: preRestoreDir,
          );

      // Reopen Drift connection cleanly on the restored SQLite file.
      ref.read(databaseEpochProvider.notifier).state++;
      _hydratedProfile = false;

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Base restaurada correctamente. Respaldo preventivo en ${result.preRestoreBackupPath}',
            ),
          ),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error al restaurar: $error')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _seedPracticeData() async {
    setState(() => _busy = true);
    try {
      await ref
          .read(settingsRepositoryProvider)
          .seedPracticeDemoData(environment: ref.read(dataEnvironmentProvider));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Catálogo de ejemplo cargado exclusivamente en modo práctica.',
            ),
          ),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $error')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _resetPracticeDatabase() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reiniciar base de práctica'),
        content: const Text(
          'Se borrarán únicamente los datos de práctica (minegocio_practica.db). '
          'Tu información real en modo local permanecerá intacta.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Reiniciar práctica'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _busy = true);
    try {
      await ref
          .read(backupServiceProvider)
          .resetPracticeDatabase(
            db: ref.read(appDatabaseProvider),
            environment: ref.read(dataEnvironmentProvider),
          );
      ref.read(databaseEpochProvider.notifier).state++;
      _hydratedProfile = false;
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Base de práctica reiniciada.')),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $error')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _handleRoleSwitch(
    SecuritySettingsState security,
    AppUserRole targetRole,
  ) async {
    if (targetRole == security.activeRole) return;
    String? enteredPin;

    if (targetRole == AppUserRole.owner && security.pinEnabled) {
      enteredPin = await _promptSinglePin(
        title: 'Desbloquear modo Propietario',
        label: 'Ingresa el PIN de propietario',
      );
      if (enteredPin == null || !mounted) return;
    }

    try {
      await ref
          .read(settingsRepositoryProvider)
          .switchRole(targetRole: targetRole, ownerPin: enteredPin);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Rol activo: ${targetRole.labelEs}.')),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('$error')));
      }
    }
  }

  Future<String?> _promptSinglePin({
    required String title,
    required String label,
  }) async {
    final pinCtrl = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: pinCtrl,
          obscureText: true,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(
            labelText: label,
            border: const OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(null),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(pinCtrl.text.trim()),
            child: const Text('Confirmar'),
          ),
        ],
      ),
    );
    pinCtrl.dispose();
    return result;
  }

  Future<void> _openPinDialog(SecuritySettingsState security) async {
    final currentCtrl = TextEditingController();
    final newCtrl = TextEditingController();
    final confirmCtrl = TextEditingController();
    final formKey = GlobalKey<FormState>();

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          security.pinEnabled
              ? 'Cambiar PIN de propietario'
              : 'Configurar PIN de propietario',
        ),
        content: SizedBox(
          width: 380,
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (security.pinEnabled) ...[
                  TextFormField(
                    controller: currentCtrl,
                    obscureText: true,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: const InputDecoration(
                      labelText: 'PIN actual *',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? 'Ingresa el PIN actual.'
                        : null,
                  ),
                  const SizedBox(height: 12),
                ],
                TextFormField(
                  controller: newCtrl,
                  obscureText: true,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(
                    labelText: 'Nuevo PIN (4 a 8 dígitos) *',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) {
                    if (v == null || !RegExp(r'^\d{4,8}$').hasMatch(v.trim())) {
                      return 'Usa entre 4 y 8 dígitos numéricos.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: confirmCtrl,
                  obscureText: true,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(
                    labelText: 'Confirmar nuevo PIN *',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) => v?.trim() != newCtrl.text.trim()
                      ? 'Los PIN no coinciden.'
                      : null,
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.of(ctx).pop(true);
              }
            },
            child: const Text('Guardar PIN'),
          ),
        ],
      ),
    );

    if (saved == true && mounted) {
      try {
        await ref
            .read(settingsRepositoryProvider)
            .setOwnerPin(
              newPin: newCtrl.text.trim(),
              currentPin: security.pinEnabled ? currentCtrl.text.trim() : null,
            );
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('PIN de propietario actualizado.')),
          );
        }
      } catch (error) {
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('$error')));
        }
      }
    }

    currentCtrl.dispose();
    newCtrl.dispose();
    confirmCtrl.dispose();
  }

  Future<void> _disablePin() async {
    final pin = await _promptSinglePin(
      title: 'Desactivar PIN de propietario',
      label: 'Confirma el PIN actual',
    );
    if (pin == null || !mounted) return;
    try {
      await ref
          .read(settingsRepositoryProvider)
          .disableOwnerPin(currentPin: pin);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('PIN de propietario desactivado.')),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('$error')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final secondaryColor = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    final environment = ref.watch(dataEnvironmentProvider);
    final profileAsync = ref.watch(businessProfileProvider);
    final security =
        ref.watch(securityConfigProvider).valueOrNull ??
        SecuritySettingsState.defaults;
    final backupsAsync = ref.watch(backupRecordsProvider);
    final auditAsync = ref.watch(recentAuditLogsProvider);

    final profile = profileAsync.valueOrNull;
    if (profile != null) {
      _syncProfileControllers(profile);
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.navSettings,
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.settingsSubtitle,
            style: theme.textTheme.bodyMedium?.copyWith(color: secondaryColor),
          ),
          const SizedBox(height: 22),

          // Business profile & backup folders card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _profileFormKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.settingsBusinessSection,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: TextFormField(
                            controller: _businessNameCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Nombre de la papelería *',
                              border: OutlineInputBorder(),
                            ),
                            validator: (v) => (v == null || v.trim().isEmpty)
                                ? 'Ingresa el nombre del negocio.'
                                : null,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            initialValue: _selectedTheme,
                            decoration: const InputDecoration(
                              labelText: 'Tema de pantalla',
                              border: OutlineInputBorder(),
                            ),
                            items: const [
                              DropdownMenuItem(
                                value: 'LIGHT',
                                child: Text('Claro'),
                              ),
                              DropdownMenuItem(
                                value: 'DARK',
                                child: Text('Oscuro'),
                              ),
                            ],
                            onChanged: (v) {
                              if (v != null) setState(() => _selectedTheme = v);
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _primaryFolderCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Carpeta principal de respaldos',
                              hintText: 'Carpeta local por defecto si está vacía',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        OutlinedButton.icon(
                          onPressed: _busy
                              ? null
                              : () => _pickFolder(_primaryFolderCtrl),
                          icon: const Icon(Icons.folder_open, size: 18),
                          label: const Text('Elegir'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _secondaryFolderCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Copia adicional (USB / carpeta sincronizada)',
                              hintText: 'Opcional para doble respaldo',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        OutlinedButton.icon(
                          onPressed: _busy
                              ? null
                              : () => _pickFolder(_secondaryFolderCtrl),
                          icon: const Icon(Icons.usb_outlined, size: 18),
                          label: const Text('Elegir'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Align(
                      alignment: Alignment.centerRight,
                      child: FilledButton.icon(
                        onPressed: _busy ? null : _saveProfile,
                        icon: const Icon(Icons.save_outlined, size: 18),
                        label: Text(l10n.actionSaveProfile),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Local vs Practice mode isolation (CA11)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.settingsModeSection,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Archivo activo: ${environment.databaseFileName}. Los datos de práctica están completamente aislados de tu negocio real.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: secondaryColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 12,
                    runSpacing: 10,
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      SegmentedButton<DataEnvironment>(
                        segments: const [
                          ButtonSegment<DataEnvironment>(
                            value: DataEnvironment.production,
                            icon: Icon(Icons.verified_user_outlined, size: 18),
                            label: Text('Modo local (real)'),
                          ),
                          ButtonSegment<DataEnvironment>(
                            value: DataEnvironment.practice,
                            icon: Icon(Icons.school_outlined, size: 18),
                            label: Text('Modo práctica'),
                          ),
                        ],
                        selected: {environment},
                        onSelectionChanged: _busy
                            ? null
                            : (selection) {
                                _hydratedProfile = false;
                                ref
                                        .read(dataEnvironmentProvider.notifier)
                                        .state =
                                    selection.first;
                              },
                      ),
                      if (environment == DataEnvironment.practice)
                        Wrap(
                          spacing: 10,
                          runSpacing: 8,
                          children: [
                            OutlinedButton.icon(
                              onPressed: _busy ? null : _seedPracticeData,
                              icon: const Icon(Icons.dataset_outlined, size: 18),
                              label: Text(l10n.actionSeedPractice),
                            ),
                            OutlinedButton.icon(
                              onPressed: _busy ? null : _resetPracticeDatabase,
                              icon: const Icon(Icons.restart_alt, size: 18),
                              label: Text(l10n.actionResetPractice),
                            ),
                          ],
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Verified Backups & Safe Restore (CA09)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 12,
                    runSpacing: 10,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.settingsBackupsSection,
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Respaldos íntegros verificados con SHA-256 y respaldo preventivo antes de restaurar.',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: secondaryColor,
                            ),
                          ),
                        ],
                      ),
                      Wrap(
                        spacing: 10,
                        runSpacing: 8,
                        children: [
                          OutlinedButton.icon(
                            onPressed: _busy ? null : _restoreFromFile,
                            icon: const Icon(
                              Icons.restore_page_outlined,
                              size: 18,
                            ),
                            label: Text(l10n.actionRestoreBackup),
                          ),
                          FilledButton.icon(
                            onPressed: _busy ? null : _createBackup,
                            icon: const Icon(Icons.backup_outlined, size: 18),
                            label: Text(l10n.actionCreateBackup),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Divider(height: 1),
                  const SizedBox(height: 12),
                  backupsAsync.when(
                    loading: () => const Padding(
                      padding: EdgeInsets.all(16),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                    error: (error, _) => Text('Error: $error'),
                    data: (records) {
                      if (records.isEmpty) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          child: Text(
                            'Aún no has creado respaldos en este entorno.',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: secondaryColor,
                            ),
                          ),
                        );
                      }

                      return Column(
                        children: [
                          for (var i = 0; i < records.length; i++) ...[
                            if (i > 0) const Divider(height: 14),
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        p.basename(records[i].filePath),
                                        style: theme.textTheme.titleSmall
                                            ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                      Text(
                                        '${BackupKind.fromDb(records[i].backupKind).labelEs} · ${(records[i].fileSizeBytes / 1024).toStringAsFixed(1)} KB · SHA-256: ${records[i].sha256Checksum.substring(0, 12)}…',
                                        style: theme.textTheme.bodySmall
                                            ?.copyWith(color: secondaryColor),
                                      ),
                                    ],
                                  ),
                                ),
                                OutlinedButton(
                                  onPressed: _busy
                                      ? null
                                      : () => _verifyExistingRecord(records[i]),
                                  child: Text(l10n.actionVerifyBackup),
                                ),
                              ],
                            ),
                          ],
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Local Security & Role Isolation
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.settingsSecuritySection,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    security.pinEnabled
                        ? 'PIN de propietario activo. Se solicitará al volver de modo vendedor.'
                        : 'Sin PIN configurado. Actívalo si otra persona atiende el mostrador.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: secondaryColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 12,
                    runSpacing: 10,
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      SegmentedButton<AppUserRole>(
                        segments: const [
                          ButtonSegment<AppUserRole>(
                            value: AppUserRole.owner,
                            icon: Icon(Icons.admin_panel_settings_outlined, size: 18),
                            label: Text('Propietario'),
                          ),
                          ButtonSegment<AppUserRole>(
                            value: AppUserRole.seller,
                            icon: Icon(Icons.storefront_outlined, size: 18),
                            label: Text('Vendedor / Mostrador'),
                          ),
                        ],
                        selected: {security.activeRole},
                        onSelectionChanged: (s) =>
                            _handleRoleSwitch(security, s.first),
                      ),
                      Wrap(
                        spacing: 10,
                        children: [
                          OutlinedButton.icon(
                            onPressed: () => _openPinDialog(security),
                            icon: const Icon(Icons.pin_outlined, size: 18),
                            label: Text(
                              security.pinEnabled
                                  ? 'Cambiar PIN'
                                  : l10n.actionConfigurePin,
                            ),
                          ),
                          if (security.pinEnabled)
                            TextButton(
                              onPressed: _disablePin,
                              child: const Text('Desactivar PIN'),
                            ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Audit trail
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.settingsAuditSection,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  auditAsync.when(
                    loading: () => const Center(
                      child: Padding(
                        padding: EdgeInsets.all(12),
                        child: CircularProgressIndicator(),
                      ),
                    ),
                    error: (error, _) => Text('Error: $error'),
                    data: (logs) {
                      if (logs.isEmpty) {
                        return Text(
                          'Sin eventos de configuración o respaldo registrados todavía.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: secondaryColor,
                          ),
                        );
                      }
                      return Column(
                        children: [
                          for (final log in logs)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                children: [
                                  Expanded(child: Text(log.summary)),
                                  Text(
                                    log.createdAt.substring(0, 16),
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: secondaryColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
