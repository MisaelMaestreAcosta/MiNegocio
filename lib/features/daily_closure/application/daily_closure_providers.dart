import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/features/daily_closure/data/daily_closure_repository.dart';
import 'package:mi_negocio/features/daily_closure/domain/daily_closure_models.dart';

/// Provides the [DailyClosureRepository] bound to the active [AppDatabase].
final dailyClosureRepositoryProvider = Provider<DailyClosureRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return DailyClosureRepository(db);
});

/// Streams the live reconciliation snapshot for a given business date (YYYY-MM-DD).
final dailyReconciliationProvider =
    StreamProvider.family<DailyClosureReconciliation, String>((
      ref,
      businessDate,
    ) {
      return ref
          .watch(dailyClosureRepositoryProvider)
          .watchDailyReconciliation(businessDate);
    });

/// Streams the live reconciliation snapshot for today's business date.
final todayReconciliationProvider = StreamProvider<DailyClosureReconciliation>((
  ref,
) {
  final today = formatIsoDate(DateTime.now());
  return ref
      .watch(dailyClosureRepositoryProvider)
      .watchDailyReconciliation(today);
});
