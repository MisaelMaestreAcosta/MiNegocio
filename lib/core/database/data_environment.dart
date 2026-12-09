import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Isolates production business data from practice/demo sessions (RN08 / CA11).
enum DataEnvironment {
  production('minegocio_real.db'),
  practice('minegocio_practica.db');

  final String databaseFileName;

  const DataEnvironment(this.databaseFileName);
}

/// Active data environment for the application.
final dataEnvironmentProvider = StateProvider<DataEnvironment>(
  (ref) => DataEnvironment.production,
);

/// Epoch counter incremented after restores or practice resets to reopen SQLite cleanly.
final databaseEpochProvider = StateProvider<int>((ref) => 0);
