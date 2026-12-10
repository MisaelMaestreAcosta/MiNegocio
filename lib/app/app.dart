import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/app/router.dart';
import 'package:mi_negocio/core/theme/app_theme.dart';
import 'package:mi_negocio/l10n/app_localizations.dart';

/// Root Flutter widget for MiNegocio.
class MiNegocioApp extends ConsumerStatefulWidget {
  const MiNegocioApp({super.key});

  @override
  ConsumerState<MiNegocioApp> createState() => _MiNegocioAppState();
}

class _MiNegocioAppState extends ConsumerState<MiNegocioApp> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = createAppRouter();
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'MiNegocio',
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      locale: const Locale('es', 'CO'),
      supportedLocales: const [Locale('es', 'CO'), Locale('es')],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      routerConfig: _router,
    );
  }
}
