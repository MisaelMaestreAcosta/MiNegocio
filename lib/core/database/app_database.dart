import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'data_environment.dart';

part 'app_database.g.dart';

/// Business configuration and backup preferences.
class BusinessProfiles extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get currencyCode => text().withDefault(const Constant('COP'))();
  TextColumn get costingMethod =>
      text().withDefault(const Constant('WEIGHTED_AVERAGE'))();
  TextColumn get themeMode => text().withDefault(const Constant('LIGHT'))();
  TextColumn get backupFolderPath => text().nullable()();
  TextColumn get secondaryBackupPath => text().nullable()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Configurable product categories.
class Categories extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().unique()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Products, variants and supplies with scaled-integer COP4 pricing/costing.
class Products extends Table {
  TextColumn get id => text()();
  TextColumn get categoryId => text().nullable().references(Categories, #id)();
  TextColumn get name => text()();
  TextColumn get variantLabel => text().nullable()();
  TextColumn get itemKind => text().withDefault(const Constant('PRODUCT'))();
  TextColumn get baseUnit => text().withDefault(const Constant('unidad'))();
  IntColumn get salePriceCop4 => integer()();
  IntColumn get currentUnitCostCop4 => integer().nullable()();
  TextColumn get costUpdatedAt => text().nullable()();
  TextColumn get costSource => text().nullable()();
  IntColumn get minStockMilli => integer().withDefault(const Constant(0))();
  IntColumn get currentStockMilli => integer().withDefault(const Constant(0))();
  BoolColumn get isStockTheoretical =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Bulk purchase presentations mapped to base sale units (e.g. box of 12).
class ProductPresentations extends Table {
  TextColumn get id => text()();
  TextColumn get productId => text().references(Products, #id)();
  TextColumn get presentationName => text()();
  IntColumn get unitsPerPresentationMilli => integer()();
  BoolColumn get isVerified => boolean().withDefault(const Constant(true))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {productId, presentationName},
  ];
}

@DriftDatabase(
  tables: [BusinessProfiles, Categories, Products, ProductPresentations],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  /// Opens a local SQLite database file for the selected [DataEnvironment].
  factory AppDatabase.forEnvironment(DataEnvironment environment) {
    return AppDatabase(_openConnection(environment));
  }

  /// Opens an isolated in-memory SQLite database for automated tests.
  factory AppDatabase.inMemory() {
    return AppDatabase(NativeDatabase.memory());
  }

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    beforeOpen: (details) async {
      // Enforce power-loss resilience and referential integrity (RN08 / CA10).
      await customStatement('PRAGMA journal_mode = WAL;');
      await customStatement('PRAGMA synchronous = FULL;');
      await customStatement('PRAGMA foreign_keys = ON;');
      await customStatement('PRAGMA busy_timeout = 5000;');
    },
  );
}

LazyDatabase _openConnection(DataEnvironment environment) {
  return LazyDatabase(() async {
    final supportDir = await getApplicationSupportDirectory();
    final dataDir = Directory(p.join(supportDir.path, 'data'));
    if (!await dataDir.exists()) {
      await dataDir.create(recursive: true);
    }
    final dbFile = File(p.join(dataDir.path, environment.databaseFileName));
    return NativeDatabase.createInBackground(dbFile);
  });
}

/// Provides the active [AppDatabase] bound to the current [DataEnvironment].
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final environment = ref.watch(dataEnvironmentProvider);
  final db = AppDatabase.forEnvironment(environment);
  ref.onDispose(db.close);
  return db;
});
