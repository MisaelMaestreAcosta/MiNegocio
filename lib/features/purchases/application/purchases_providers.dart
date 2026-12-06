import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/features/purchases/data/purchases_repository.dart';
import 'package:mi_negocio/features/purchases/domain/purchase_models.dart';

/// Provides the [PurchasesRepository] bound to the active [AppDatabase].
final purchasesRepositoryProvider = Provider<PurchasesRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return PurchasesRepository(db);
});

/// Selected sub-tab inside Purchases & Suppliers (0: Purchases, 1: Suppliers, 2: Shopping List).
final purchasesTabProvider = StateProvider<int>((ref) => 0);

/// Optional planned monthly purchase budget in COP4 for comparison against the shopping list.
final shoppingBudgetCop4Provider = StateProvider<int?>((ref) => null);

/// Reactive list of recorded purchases.
final purchaseSummariesProvider = StreamProvider<List<PurchaseSummary>>((ref) {
  return ref.watch(purchasesRepositoryProvider).watchPurchaseSummaries();
});

/// Reactive list of active suppliers with last purchase metadata.
final supplierSummariesProvider = StreamProvider<List<SupplierSummary>>((ref) {
  return ref.watch(purchasesRepositoryProvider).watchSupplierSummaries();
});

/// Reactive list of planned shopping list entries.
final plannedShoppingListProvider = StreamProvider<List<ShoppingListEntry>>((
  ref,
) {
  return ref.watch(purchasesRepositoryProvider).watchPlannedShoppingList();
});
