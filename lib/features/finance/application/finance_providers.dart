import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/features/finance/data/cash_repository.dart';
import 'package:mi_negocio/features/finance/data/expenses_repository.dart';
import 'package:mi_negocio/features/finance/domain/finance_models.dart';

/// Provides [ExpensesRepository] bound to the active [AppDatabase].
final expensesRepositoryProvider = Provider<ExpensesRepository>((ref) {
  return ExpensesRepository(ref.watch(appDatabaseProvider));
});

/// Provides [CashRepository] bound to the active [AppDatabase].
final cashRepositoryProvider = Provider<CashRepository>((ref) {
  return CashRepository(ref.watch(appDatabaseProvider));
});

/// Selected YYYY-MM month shown on the Expenses screen.
final selectedExpenseMonthProvider = StateProvider<String>((ref) {
  final now = DateTime.now();
  return '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}';
});

/// Reactive list of expenses for [selectedExpenseMonthProvider].
final expensesForSelectedMonthProvider = StreamProvider<List<ExpenseSummary>>((
  ref,
) {
  final month = ref.watch(selectedExpenseMonthProvider);
  return ref.watch(expensesRepositoryProvider).watchExpensesForMonth(month);
});

/// Reactive list of active expense categories.
final expenseCategoriesProvider = StreamProvider<List<ExpenseCategory>>((ref) {
  return ref.watch(expensesRepositoryProvider).watchActiveCategories();
});

/// Selected YYYY-MM-DD business date shown on the Cash & Nequi screen.
final selectedCashDateProvider = StateProvider<String>(
  (ref) => formatIsoDate(DateTime.now()),
);

/// Selected tab on the Cash screen (0: Cash drawer, 1: Nequi personal & business).
final cashTabProvider = StateProvider<int>((ref) => 0);

/// Reactive daily summary for the cash drawer.
final cashDrawerSummaryProvider = StreamProvider<CashDrawerSummary>((ref) {
  final date = ref.watch(selectedCashDateProvider);
  return ref.watch(cashRepositoryProvider).watchCashDrawerSummary(date);
});

/// Reactive daily summary for the personal/business Nequi ledger.
final nequiLedgerSummaryProvider = StreamProvider<NequiLedgerSummary>((ref) {
  final date = ref.watch(selectedCashDateProvider);
  return ref.watch(cashRepositoryProvider).watchNequiSummary(date);
});
