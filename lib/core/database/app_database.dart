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

/// Historical unit costs recorded across opening imports, purchases, or manual edits.
class ProductCostHistories extends Table {
  TextColumn get id => text()();
  TextColumn get productId => text().references(Products, #id)();
  IntColumn get unitCostCop4 => integer()();
  IntColumn get previousUnitCostCop4 => integer().nullable()();
  TextColumn get sourceType => text()();
  TextColumn get sourceRefId => text().nullable()();
  TextColumn get effectiveDate => text()();
  TextColumn get createdAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Idempotent log of Excel inventory imports (CA04).
class InventoryImports extends Table {
  TextColumn get id => text()();
  TextColumn get operationKey => text().unique()();
  TextColumn get importType => text()();
  TextColumn get sourceFilename => text()();
  TextColumn get countDate => text()();
  IntColumn get totalRows => integer()();
  IntColumn get importedRows => integer()();
  IntColumn get skippedRows => integer()();
  TextColumn get createdAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Immutable stock movement ledger (kardex) for full inventory traceability (RN04).
class InventoryMovements extends Table {
  TextColumn get id => text()();
  TextColumn get productId => text().references(Products, #id)();
  TextColumn get movementDate => text()();
  TextColumn get movementType => text()();
  IntColumn get quantityDeltaMilli => integer()();
  IntColumn get unitCostCop4 => integer().nullable()();
  TextColumn get referenceType => text().nullable()();
  TextColumn get referenceId => text().nullable()();
  TextColumn get reason => text().nullable()();
  TextColumn get createdAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Physical inventory counts and discrepancy reconciliation records.
class PhysicalCounts extends Table {
  TextColumn get id => text()();
  TextColumn get productId => text().references(Products, #id)();
  TextColumn get countDate => text()();
  IntColumn get expectedStockMilli => integer()();
  IntColumn get countedStockMilli => integer()();
  IntColumn get differenceMilli => integer()();
  TextColumn get resolutionStatus => text()();
  TextColumn get notes => text().nullable()();
  TextColumn get adjustmentMovementId =>
      text().nullable().references(InventoryMovements, #id)();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Wholesalers and regular suppliers for the stationery store.
class Suppliers extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().unique()();
  TextColumn get productLine => text().nullable()();
  TextColumn get contactName => text().nullable()();
  TextColumn get phone => text().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Monthly or periodic merchandise purchases from suppliers (RN04 / RN05 / CA04).
class Purchases extends Table {
  TextColumn get id => text()();
  TextColumn get operationKey => text().unique()();
  TextColumn get supplierId => text().nullable().references(Suppliers, #id)();
  TextColumn get purchaseDate => text()();
  TextColumn get invoiceRef => text().nullable()();
  IntColumn get subtotalCop4 => integer()();
  IntColumn get additionalCostsCop4 => integer().withDefault(const Constant(0))();
  TextColumn get additionalCostAllocation =>
      text().withDefault(const Constant('PRORATED_TO_COST'))();
  IntColumn get totalCop4 => integer()();
  TextColumn get paymentMethod => text()();
  TextColumn get notes => text().nullable()();
  TextColumn get createdAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Line items purchased in bulk or unit presentations with computed base unit cost.
class PurchaseItems extends Table {
  TextColumn get id => text()();
  TextColumn get purchaseId => text().references(Purchases, #id)();
  TextColumn get productId => text().references(Products, #id)();
  TextColumn get presentationId =>
      text().nullable().references(ProductPresentations, #id)();
  TextColumn get presentationNameSnapshot => text().nullable()();
  IntColumn get presentationQtyMilli => integer()();
  IntColumn get unitsPerPresentationMilli => integer()();
  IntColumn get totalBaseUnitsMilli => integer()();
  IntColumn get lineCostCop4 => integer()();
  IntColumn get allocatedExtraCostCop4 =>
      integer().withDefault(const Constant(0))();
  IntColumn get computedUnitCostCop4 => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Planned restock items for shopping list and budget comparison.
class ShoppingListItems extends Table {
  TextColumn get id => text()();
  TextColumn get productId => text().nullable().references(Products, #id)();
  TextColumn get customItemName => text().nullable()();
  TextColumn get presentationId =>
      text().nullable().references(ProductPresentations, #id)();
  IntColumn get plannedQtyMilli => integer()();
  IntColumn get estimatedLineCostCop4 =>
      integer().withDefault(const Constant(0))();
  TextColumn get status => text().withDefault(const Constant('PLANNED'))();
  TextColumn get notes => text().nullable()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Immutable cash drawer and personal Nequi ledger (RN06).
class MoneyMovements extends Table {
  TextColumn get id => text()();
  TextColumn get operationKey => text().unique()();
  TextColumn get movementDate => text()();
  TextColumn get movementTimestamp => text()();
  TextColumn get account => text()();
  TextColumn get direction => text()();
  TextColumn get category => text()();
  IntColumn get amountCop4 => integer()();
  TextColumn get referenceType => text().nullable()();
  TextColumn get referenceId => text().nullable()();
  TextColumn get transferGroupId => text().nullable()();
  BoolColumn get isReconciled =>
      boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().nullable()();
  TextColumn get createdAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Configurable store services such as printing, copies, and scanning (no top-ups).
class ServiceDefinitions extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().unique()();
  IntColumn get defaultPriceCop4 => integer().nullable()();
  IntColumn get estimatedUnitCostCop4 => integer().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Confirmed counter sales with atomic payment and idempotency key (RN01 / CA10).
class Sales extends Table {
  TextColumn get id => text()();
  TextColumn get operationKey => text().unique()();
  TextColumn get receiptNumber => text().unique()();
  TextColumn get saleDate => text()();
  TextColumn get saleTimestamp => text()();
  TextColumn get status => text().withDefault(const Constant('CONFIRMED'))();
  IntColumn get grossTotalCop4 => integer()();
  IntColumn get returnedTotalCop4 => integer().withDefault(const Constant(0))();
  IntColumn get netTotalCop4 => integer()();
  TextColumn get paymentMethod => text()();
  IntColumn get cashReceivedCop4 => integer().nullable()();
  IntColumn get changeGivenCop4 => integer().withDefault(const Constant(0))();
  TextColumn get closureInclusion =>
      text().withDefault(const Constant('INCLUDED_IN_DECLARED'))();
  TextColumn get notes => text().nullable()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Sold product or service line items with frozen historical unit cost (RN01).
class SaleItems extends Table {
  TextColumn get id => text()();
  TextColumn get saleId => text().references(Sales, #id)();
  TextColumn get lineType => text()();
  TextColumn get productId => text().nullable().references(Products, #id)();
  TextColumn get serviceId =>
      text().nullable().references(ServiceDefinitions, #id)();
  TextColumn get itemNameSnapshot => text()();
  IntColumn get quantityMilli => integer()();
  IntColumn get unitPriceCop4 => integer()();
  IntColumn get lineSubtotalCop4 => integer()();
  IntColumn get unitCostSnapshotCop4 => integer().nullable()();
  TextColumn get costStatus => text()();
  TextColumn get createdAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Idempotent return and exchange headers linked to an original sale (RN03 / CA05).
class SaleReturns extends Table {
  TextColumn get id => text()();
  TextColumn get operationKey => text().unique()();
  TextColumn get originalSaleId => text().references(Sales, #id)();
  TextColumn get returnDate => text()();
  TextColumn get returnType => text()();
  TextColumn get refundMethod => text()();
  IntColumn get refundAmountCop4 => integer()();
  TextColumn get replacementSaleId =>
      text().nullable().references(Sales, #id)();
  TextColumn get reason => text()();
  TextColumn get createdAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Returned line items tracking condition (RESELLABLE vs DAMAGED) and reversed cost.
class SaleReturnItems extends Table {
  TextColumn get id => text()();
  TextColumn get saleReturnId => text().references(SaleReturns, #id)();
  TextColumn get originalSaleItemId => text().references(SaleItems, #id)();
  IntColumn get quantityReturnedMilli => integer()();
  TextColumn get itemCondition => text()();
  IntColumn get refundLineCop4 => integer()();
  IntColumn get reversedUnitCostCop4 => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Versioned daily sales closures reconciling declared totals vs itemized sales (RN02 / CA02).
class DailyClosures extends Table {
  TextColumn get id => text()();
  TextColumn get businessDate => text()();
  IntColumn get versionNumber => integer().withDefault(const Constant(1))();
  BoolColumn get isCurrent => boolean().withDefault(const Constant(true))();
  @ReferenceName('previousClosure')
  TextColumn get previousClosureId =>
      text().nullable().references(DailyClosures, #id)();
  TextColumn get reopenReason => text().nullable()();
  TextColumn get closureStatus => text()();
  TextColumn get declarationScope => text()();
  IntColumn get declaredSalesCop4 => integer().withDefault(const Constant(0))();
  IntColumn get itemizedSalesCop4 => integer().withDefault(const Constant(0))();
  IntColumn get unitemizedSalesCop4 =>
      integer().withDefault(const Constant(0))();
  IntColumn get countedCashCop4 => integer().nullable()();
  IntColumn get expectedCashCop4 => integer().nullable()();
  IntColumn get cashDifferenceCop4 => integer().nullable()();
  IntColumn get confirmedNequiSalesCop4 => integer().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get closedAt => text().nullable()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Expense categories supporting shared household/store default splits (RN05 / CA07).
class ExpenseCategories extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().unique()();
  BoolColumn get isSharedByDefault =>
      boolean().withDefault(const Constant(false))();
  IntColumn get defaultBusinessShareBps => integer().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Operating and shared expenses with explicit business percentage allocation (RN05 / CA07).
class Expenses extends Table {
  TextColumn get id => text()();
  TextColumn get operationKey => text().unique()();
  TextColumn get categoryId => text().references(ExpenseCategories, #id)();
  TextColumn get expenseDate => text()();
  TextColumn get periodLabel => text().nullable()();
  TextColumn get description => text()();
  IntColumn get totalBillCop4 => integer()();
  IntColumn get businessShareBps => integer().nullable()();
  IntColumn get businessAmountCop4 => integer().nullable()();
  TextColumn get allocationStatus => text()();
  TextColumn get allocationBasis => text().nullable()();
  TextColumn get paidFrom => text()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Offline WhatsApp custom jobs and customer product requests (RN07 / CA06).
class Orders extends Table {
  TextColumn get id => text()();
  TextColumn get operationKey => text().unique()();
  TextColumn get orderKind => text()();
  TextColumn get customerName => text().nullable()();
  TextColumn get contactRef => text().nullable()();
  TextColumn get description => text()();
  TextColumn get dueDate => text().nullable()();
  IntColumn get agreedPriceCop4 => integer().nullable()();
  TextColumn get status => text().withDefault(const Constant('PENDING'))();
  TextColumn get linkedSaleId => text().nullable().references(Sales, #id)();
  TextColumn get notes => text().nullable()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Verified database backup metadata persisted locally (RF-025 / CA09).
class BackupRecords extends Table {
  TextColumn get id => text()();
  TextColumn get environment => text()();
  TextColumn get filePath => text()();
  TextColumn get secondaryFilePath => text().nullable()();
  IntColumn get fileSizeBytes => integer()();
  TextColumn get sha256Checksum => text()();
  IntColumn get schemaVersionAtBackup => integer()();
  TextColumn get backupKind => text()();
  TextColumn get notes => text().nullable()();
  TextColumn get createdAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Local owner PIN and role access settings (RF-001 / RF-002 / RNF-005).
class AppSecurityConfigs extends Table {
  TextColumn get id => text()();
  BoolColumn get pinEnabled => boolean().withDefault(const Constant(false))();
  TextColumn get pinSalt => text().nullable()();
  TextColumn get pinHash => text().nullable()();
  TextColumn get activeRole => text().withDefault(const Constant('OWNER'))();
  BoolColumn get sellerCanViewCosts =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get sellerCanViewReports =>
      boolean().withDefault(const Constant(false))();
  TextColumn get updatedAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Immutable security, backup and configuration audit trail.
class AuditLogs extends Table {
  TextColumn get id => text()();
  TextColumn get eventType => text()();
  TextColumn get actorRole => text()();
  TextColumn get summary => text()();
  TextColumn get createdAt => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Formats a [DateTime] as a local YYYY-MM-DD business date string.
String formatIsoDate(DateTime date) {
  final y = date.year.toString().padLeft(4, '0');
  final m = date.month.toString().padLeft(2, '0');
  final d = date.day.toString().padLeft(2, '0');
  return '$y-$m-$d';
}

@DriftDatabase(
  tables: [
    BusinessProfiles,
    Categories,
    Products,
    ProductPresentations,
    ProductCostHistories,
    InventoryImports,
    InventoryMovements,
    PhysicalCounts,
    Suppliers,
    Purchases,
    PurchaseItems,
    ShoppingListItems,
    MoneyMovements,
    ServiceDefinitions,
    Sales,
    SaleItems,
    SaleReturns,
    SaleReturnItems,
    DailyClosures,
    ExpenseCategories,
    Expenses,
    Orders,
    BackupRecords,
    AppSecurityConfigs,
    AuditLogs,
  ],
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

  /// Opens an explicit SQLite file directly (used for backup verification and tests).
  factory AppDatabase.forFile(File dbFile) {
    return AppDatabase(NativeDatabase(dbFile));
  }

  @override
  int get schemaVersion => 7;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await customStatement(
        'CREATE UNIQUE INDEX IF NOT EXISTS idx_daily_closures_current_date '
        'ON daily_closures(business_date) WHERE is_current = 1;',
      );
      await customStatement(
        'CREATE UNIQUE INDEX IF NOT EXISTS idx_orders_unique_sale '
        'ON orders(linked_sale_id) WHERE linked_sale_id IS NOT NULL;',
      );
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.createTable(suppliers);
        await m.createTable(purchases);
        await m.createTable(purchaseItems);
        await m.createTable(shoppingListItems);
        await m.createTable(moneyMovements);
      }
      if (from < 3) {
        await m.createTable(serviceDefinitions);
        await m.createTable(sales);
        await m.createTable(saleItems);
        await m.createTable(saleReturns);
        await m.createTable(saleReturnItems);
      }
      if (from < 4) {
        await m.createTable(dailyClosures);
        await customStatement(
          'CREATE UNIQUE INDEX IF NOT EXISTS idx_daily_closures_current_date '
          'ON daily_closures(business_date) WHERE is_current = 1;',
        );
      }
      if (from < 5) {
        await m.createTable(expenseCategories);
        await m.createTable(expenses);
      }
      if (from < 6) {
        await m.createTable(orders);
        await customStatement(
          'CREATE UNIQUE INDEX IF NOT EXISTS idx_orders_unique_sale '
          'ON orders(linked_sale_id) WHERE linked_sale_id IS NOT NULL;',
        );
      }
      if (from < 7) {
        await m.createTable(backupRecords);
        await m.createTable(appSecurityConfigs);
        await m.createTable(auditLogs);
      }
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

/// Resolves the SQLite database file path for [environment].
Future<File> resolveDatabaseFile(
  DataEnvironment environment, {
  Directory? baseDirOverride,
}) async {
  final supportDir =
      baseDirOverride ?? await getApplicationSupportDirectory();
  final dataDir = Directory(p.join(supportDir.path, 'data'));
  if (!await dataDir.exists()) {
    await dataDir.create(recursive: true);
  }
  return File(p.join(dataDir.path, environment.databaseFileName));
}

LazyDatabase _openConnection(DataEnvironment environment) {
  return LazyDatabase(() async {
    final dbFile = await resolveDatabaseFile(environment);
    return NativeDatabase.createInBackground(dbFile);
  });
}

/// Provides the active [AppDatabase] bound to the current [DataEnvironment] and reload epoch.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final environment = ref.watch(dataEnvironmentProvider);
  ref.watch(databaseEpochProvider);
  final db = AppDatabase.forEnvironment(environment);
  ref.onDispose(db.close);
  return db;
});
