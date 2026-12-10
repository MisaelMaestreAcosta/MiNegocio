import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/features/sales/data/sales_repository.dart';
import 'package:mi_negocio/features/sales/domain/sale_models.dart';

/// Provides the [SalesRepository] bound to the active [AppDatabase].
final salesRepositoryProvider = Provider<SalesRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return SalesRepository(db);
});

/// Selected business date (YYYY-MM-DD) shown on the Sales screen.
final selectedSalesDateProvider = StateProvider<String>(
  (ref) => formatIsoDate(DateTime.now()),
);

/// Reactive sales list for [selectedSalesDateProvider].
final salesForSelectedDateProvider = StreamProvider<List<SaleSummary>>((ref) {
  final date = ref.watch(selectedSalesDateProvider);
  return ref.watch(salesRepositoryProvider).watchSalesForDate(date);
});

/// Reactive list of the latest confirmed counter sales across dates.
final recentSalesProvider = StreamProvider<List<SaleSummary>>((ref) {
  return ref.watch(salesRepositoryProvider).watchRecentSales();
});

/// Reactive list of active store services (copies, prints, scans, custom work).
final activeServicesProvider = StreamProvider<List<ServiceDefinition>>((ref) {
  return ref.watch(salesRepositoryProvider).watchActiveServices();
});
