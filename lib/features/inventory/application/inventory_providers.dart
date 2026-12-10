import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/features/inventory/data/inventory_repository.dart';
import 'package:mi_negocio/features/inventory/domain/inventory_models.dart';

/// Provides the [InventoryRepository] bound to the active [AppDatabase].
final inventoryRepositoryProvider = Provider<InventoryRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return InventoryRepository(db);
});

/// Search query entered on the Inventory catalog screen.
final inventorySearchQueryProvider = StateProvider<String>((ref) => '');

/// Active filter chip selected on the Inventory catalog screen.
final inventoryFilterProvider = StateProvider<InventoryFilter>(
  (ref) => InventoryFilter.all,
);

/// Reactive list of products filtered by search query and active filter chip.
final productSummariesProvider = StreamProvider<List<ProductSummary>>((ref) {
  final repository = ref.watch(inventoryRepositoryProvider);
  final query = ref.watch(inventorySearchQueryProvider);
  final filter = ref.watch(inventoryFilterProvider);
  return repository.watchProductSummaries(searchQuery: query, filter: filter);
});

/// Search query for the instant counter profitability lookup card on Home.
final homeQuickSearchQueryProvider = StateProvider<String>((ref) => '');

/// Top matching products for quick margin/profitability lookup on Home (CA01).
final homeQuickLookupProductsProvider = StreamProvider<List<ProductSummary>>((
  ref,
) {
  final repository = ref.watch(inventoryRepositoryProvider);
  final query = ref.watch(homeQuickSearchQueryProvider).trim();
  return repository
      .watchProductSummaries(searchQuery: query)
      .map((items) => items.take(5).toList());
});

/// Reactive count of products at or below their minimum stock alert.
final lowStockCountProvider = StreamProvider<int>((ref) {
  final repository = ref.watch(inventoryRepositoryProvider);
  return repository.watchLowStockCount();
});

/// Reactive list of active product categories.
final categoriesProvider = StreamProvider<List<Category>>((ref) {
  final repository = ref.watch(inventoryRepositoryProvider);
  return repository.watchCategories();
});
