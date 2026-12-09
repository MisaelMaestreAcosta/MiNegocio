import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/features/reports/data/profit_loss_repository.dart';
import 'package:mi_negocio/features/reports/domain/report_models.dart';

/// Provides the repository calculating P&L, cash flow separation and commercial rankings.
final profitLossRepositoryProvider = Provider<ProfitLossRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return ProfitLossRepository(db);
});

/// Active date range selected on the Profit & Loss and Commercial Reports screen.
final selectedReportRangeProvider = StateProvider<ReportDateRange>(
  (ref) => ReportDateRange.forPreset(ProfitLossPeriodPreset.currentMonth),
);

/// Reactive P&L and commercial performance report for [selectedReportRangeProvider].
final profitLossReportProvider = StreamProvider<ProfitLossReport>((ref) {
  final range = ref.watch(selectedReportRangeProvider);
  return ref.watch(profitLossRepositoryProvider).watchReport(range);
});
