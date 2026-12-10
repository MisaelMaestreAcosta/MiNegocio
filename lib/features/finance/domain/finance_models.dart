import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/money/money.dart';

/// Allocation status for business and shared household/store expenses (RN05 / CA07).
enum ExpenseAllocationStatus {
  allocated('ALLOCATED'),
  pendingAllocation('PENDING_ALLOCATION'),
  absorbedInProductCost('ABSORBED_IN_PRODUCT_COST');

  final String dbValue;

  const ExpenseAllocationStatus(this.dbValue);

  static ExpenseAllocationStatus fromDb(String raw) {
    return ExpenseAllocationStatus.values.firstWhere(
      (v) => v.dbValue == raw,
      orElse: () => ExpenseAllocationStatus.allocated,
    );
  }
}

/// Funding source used to pay an expense (CA07).
enum ExpensePaymentSource {
  cashDrawer('CASH_DRAWER'),
  nequiBusiness('NEQUI_BUSINESS'),
  personalHome('PERSONAL_HOME');

  final String dbValue;

  const ExpensePaymentSource(this.dbValue);

  static ExpensePaymentSource fromDb(String raw) {
    return ExpensePaymentSource.values.firstWhere(
      (v) => v.dbValue == raw,
      orElse: () => ExpensePaymentSource.cashDrawer,
    );
  }
}

/// Monetary account tracked in the cash and Nequi ledger (RN06).
enum MoneyAccount {
  cashDrawer('CASH_DRAWER'),
  nequiPersonal('NEQUI_PERSONAL');

  final String dbValue;

  const MoneyAccount(this.dbValue);

  static MoneyAccount fromDb(String raw) {
    return MoneyAccount.values.firstWhere(
      (v) => v.dbValue == raw,
      orElse: () => MoneyAccount.cashDrawer,
    );
  }
}

/// Direction of a monetary movement.
enum MoneyDirection {
  inflow('IN'),
  outflow('OUT');

  final String dbValue;

  const MoneyDirection(this.dbValue);

  static MoneyDirection fromDb(String raw) {
    return MoneyDirection.values.firstWhere(
      (v) => v.dbValue == raw,
      orElse: () => MoneyDirection.inflow,
    );
  }
}

/// Classification of every cash drawer and Nequi movement (RN06 / CA07 / CA08).
enum MoneyMovementCategory {
  salePayment('SALE_PAYMENT'),
  saleRefund('SALE_REFUND'),
  purchasePayment('PURCHASE_PAYMENT'),
  businessExpense('BUSINESS_EXPENSE'),
  openingFloat('OPENING_FLOAT'),
  ownerContribution('OWNER_CONTRIBUTION'),
  ownerWithdrawal('OWNER_WITHDRAWAL'),
  transferIn('TRANSFER_IN'),
  transferOut('TRANSFER_OUT'),
  personalNonBusiness('PERSONAL_NON_BUSINESS'),
  pendingClassification('PENDING_CLASSIFICATION');

  final String dbValue;

  const MoneyMovementCategory(this.dbValue);

  static MoneyMovementCategory fromDb(String raw) {
    return MoneyMovementCategory.values.firstWhere(
      (v) => v.dbValue == raw,
      orElse: () => MoneyMovementCategory.pendingClassification,
    );
  }
}

/// Enriched read model for an expense row and its category configuration.
class ExpenseSummary {
  final Expense expense;
  final String categoryName;
  final bool isSharedCategory;

  const ExpenseSummary({
    required this.expense,
    required this.categoryName,
    required this.isSharedCategory,
  });

  Money get totalBill => Money.fromCop4(expense.totalBillCop4);

  Money? get businessAmount => expense.businessAmountCop4 == null
      ? null
      : Money.fromCop4(expense.businessAmountCop4!);

  ExpenseAllocationStatus get allocationStatus =>
      ExpenseAllocationStatus.fromDb(expense.allocationStatus);

  ExpensePaymentSource get paidFrom =>
      ExpensePaymentSource.fromDb(expense.paidFrom);

  double? get businessSharePercent => expense.businessShareBps == null
      ? null
      : expense.businessShareBps! / 100.0;
}

/// Daily cash drawer summary separating opening float, sales cash and outflows.
class CashDrawerSummary {
  final String date;
  final int expectedCashCop4;
  final int openingFloatCop4;
  final int salesCashInCop4;
  final int otherCashInCop4;
  final int cashOutCop4;
  final List<MoneyMovement> movements;

  const CashDrawerSummary({
    required this.date,
    required this.expectedCashCop4,
    required this.openingFloatCop4,
    required this.salesCashInCop4,
    required this.otherCashInCop4,
    required this.cashOutCop4,
    required this.movements,
  });

  Money get expectedCash => Money.fromCop4(expectedCashCop4);
  Money get openingFloat => Money.fromCop4(openingFloatCop4);
  Money get salesCashIn => Money.fromCop4(salesCashInCop4);
  Money get otherCashIn => Money.fromCop4(otherCashInCop4);
  Money get totalCashIn =>
      Money.fromCop4(openingFloatCop4 + salesCashInCop4 + otherCashInCop4);
  Money get cashOut => Money.fromCop4(cashOutCop4);
}

/// Daily Nequi ledger summary separating commercial sales from personal/pending transfers (CA08).
class NequiLedgerSummary {
  final String date;
  final int businessSalesInCop4;
  final int businessOutflowsCop4;
  final int ownerFundsNetCop4;
  final int pendingClassificationCount;
  final int personalExcludedCount;
  final List<MoneyMovement> movements;

  const NequiLedgerSummary({
    required this.date,
    required this.businessSalesInCop4,
    required this.businessOutflowsCop4,
    required this.ownerFundsNetCop4,
    required this.pendingClassificationCount,
    required this.personalExcludedCount,
    required this.movements,
  });

  Money get businessSalesIn => Money.fromCop4(businessSalesInCop4);
  Money get businessOutflows => Money.fromCop4(businessOutflowsCop4);
  Money get ownerFundsNet => Money.fromCop4(ownerFundsNetCop4);
}
