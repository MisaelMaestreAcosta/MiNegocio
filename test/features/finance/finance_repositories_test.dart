import 'package:flutter_test/flutter_test.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';
import 'package:mi_negocio/features/daily_closure/data/daily_closure_repository.dart';
import 'package:mi_negocio/features/finance/data/cash_repository.dart';
import 'package:mi_negocio/features/finance/data/expenses_repository.dart';
import 'package:mi_negocio/features/finance/domain/finance_models.dart';
import 'package:mi_negocio/features/inventory/data/inventory_repository.dart';
import 'package:mi_negocio/features/sales/data/sales_repository.dart';
import 'package:mi_negocio/features/sales/domain/sale_models.dart';

void main() {
  late AppDatabase db;
  late InventoryRepository inventoryRepo;
  late SalesRepository salesRepo;
  late DailyClosureRepository closureRepo;
  late ExpensesRepository expensesRepo;
  late CashRepository cashRepo;

  setUp(() {
    db = AppDatabase.inMemory();
    inventoryRepo = InventoryRepository(db);
    salesRepo = SalesRepository(db);
    closureRepo = DailyClosureRepository(db);
    expensesRepo = ExpensesRepository(db);
    cashRepo = CashRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  group('Shared expenses & owner contribution isolation (CA07 / RN05)', () {
    test(
      'allocates 30% of 100k shared bill (30k), resolves pending splits, avoids ink double-counting, and isolates owner contributions',
      () async {
        const businessDate = '2026-12-08';

        final electricityCatId = await expensesRepo.saveCategory(
          name: 'Energía eléctrica',
          isSharedByDefault: true,
          defaultBusinessShareBps: 3000,
        );
        final inkCatId = await expensesRepo.saveCategory(
          name: 'Tinta impresora',
        );

        // 100,000 COP bill at 30% store share paid from household funds -> 30,000 imputed, 0 cash drawer outflow.
        await expensesRepo.recordExpense(
          operationKey: 'exp-ca07-1',
          categoryId: electricityCatId,
          expenseDate: businessDate,
          description: 'Recibo de luz noviembre',
          totalBillCop4: const Money.fromPesos(100000).cop4,
          businessShareBps: 3000,
          allocationBasis: 'Acuerdo 30% papelería',
          paidFrom: ExpensePaymentSource.personalHome,
        );

        // Ink already included in print service cost -> ABSORBED_IN_PRODUCT_COST (0 operating expense).
        await expensesRepo.recordExpense(
          operationKey: 'exp-rn05-ink',
          categoryId: inkCatId,
          expenseDate: businessDate,
          description: 'Tinta negra Epson',
          totalBillCop4: const Money.fromPesos(25000).cop4,
          absorbedInProductCost: true,
          paidFrom: ExpensePaymentSource.personalHome,
        );

        // Internet with unknown % -> PENDING_ALLOCATION, then resolved later.
        final internetExpId = await expensesRepo.recordExpense(
          operationKey: 'exp-pending-1',
          categoryId: electricityCatId,
          expenseDate: businessDate,
          description: 'Internet fibra',
          totalBillCop4: const Money.fromPesos(80000).cop4,
          businessShareBps: null,
          paidFrom: ExpensePaymentSource.personalHome,
        );

        var monthExpenses = await expensesRepo
            .watchExpensesForMonth('2026-12')
            .first;
        expect(monthExpenses, hasLength(3));
        final lightExp = monthExpenses.firstWhere(
          (e) => e.expense.description == 'Recibo de luz noviembre',
        );
        expect(lightExp.businessAmount, const Money.fromPesos(30000));
        expect(lightExp.allocationStatus, ExpenseAllocationStatus.allocated);

        final inkExp = monthExpenses.firstWhere(
          (e) => e.expense.description == 'Tinta negra Epson',
        );
        expect(
          inkExp.allocationStatus,
          ExpenseAllocationStatus.absorbedInProductCost,
        );
        expect(inkExp.businessAmount, Money.zero);

        await expensesRepo.updateExpenseAllocation(
          expenseId: internetExpId,
          businessShareBps: 5000,
          absorbedInProductCost: false,
          allocationBasis: 'Mitad hogar / mitad papelería',
        );

        monthExpenses = await expensesRepo
            .watchExpensesForMonth('2026-12')
            .first;
        final resolvedInternet = monthExpenses.firstWhere(
          (e) => e.expense.id == internetExpId,
        );
        expect(resolvedInternet.businessAmount, const Money.fromPesos(40000));
        expect(
          resolvedInternet.allocationStatus,
          ExpenseAllocationStatus.allocated,
        );

        // Owner personal contribution of 20,000 increases cash drawer but NOT sales or profit (CA07).
        await cashRepo.recordMoneyMovement(
          operationKey: 'contrib-ca07-1',
          movementDate: businessDate,
          account: MoneyAccount.cashDrawer,
          direction: MoneyDirection.inflow,
          category: MoneyMovementCategory.ownerContribution,
          amountCop4: const Money.fromPesos(20000).cop4,
          notes: 'Aporte para dar cambio',
        );

        final drawer = await cashRepo.watchCashDrawerSummary(businessDate).first;
        expect(drawer.expectedCash, const Money.fromPesos(20000));

        final dayReconciliation =
            await closureRepo.watchDailyReconciliation(businessDate).first;
        expect(dayReconciliation.totalItemizedSales, Money.zero);
        expect(dayReconciliation.supportedGrossProfit, Money.zero);
      },
    );
  });

  group('Commercial vs personal Nequi reconciliation (CA08)', () {
    test(
      'keeps commercial sale inflow once on reconcile and excludes personal/pending transfers',
      () async {
        const businessDate = '2026-12-08';

        final prodId = await inventoryRepo.saveProduct(
          name: 'Resma papel carta',
          salePrice: const Money.fromPesos(15000),
          unitCost: const Money.fromPesos(10000),
          initialStockMilli: Quantity.fromUnits(5).milli,
        );

        // Commercial Nequi sale of 15,000 COP.
        await salesRepo.recordSale(
          operationKey: 'sale-nequi-ca08',
          saleDate: businessDate,
          lines: [
            SaleLineDraft(
              lineType: SaleLineType.product,
              productId: prodId,
              itemName: 'Resma papel carta',
              quantityMilli: Quantity.fromUnits(1).milli,
              unitPriceCop4: const Money.fromPesos(15000).cop4,
            ),
          ],
          paymentMethod: SalePaymentMethod.nequi,
        );

        // Personal non-business transfer of 50,000 COP & pending transfer of 10,000 COP.
        await cashRepo.recordMoneyMovement(
          operationKey: 'nequi-personal-1',
          movementDate: businessDate,
          account: MoneyAccount.nequiPersonal,
          direction: MoneyDirection.inflow,
          category: MoneyMovementCategory.personalNonBusiness,
          amountCop4: const Money.fromPesos(50000).cop4,
          notes: 'Transferencia familiar',
        );
        final pendingId = await cashRepo.recordMoneyMovement(
          operationKey: 'nequi-pending-1',
          movementDate: businessDate,
          account: MoneyAccount.nequiPersonal,
          direction: MoneyDirection.inflow,
          category: MoneyMovementCategory.pendingClassification,
          amountCop4: const Money.fromPesos(10000).cop4,
          notes: 'Abono por verificar',
        );

        var nequi = await cashRepo.watchNequiSummary(businessDate).first;
        expect(nequi.businessSalesIn, const Money.fromPesos(15000));
        expect(nequi.pendingClassificationCount, 1);
        expect(nequi.personalExcludedCount, 1);

        // Reconciling the commercial sale movement must not duplicate sales or totals (CA08).
        final commercialMov = nequi.movements.firstWhere(
          (m) => m.category == MoneyMovementCategory.salePayment.dbValue,
        );
        await cashRepo.reconcileMovement(movementId: commercialMov.id);

        nequi = await cashRepo.watchNequiSummary(businessDate).first;
        expect(nequi.businessSalesIn, const Money.fromPesos(15000));
        expect(
          nequi.movements.firstWhere((m) => m.id == commercialMov.id).isReconciled,
          isTrue,
        );

        // Reclassify pending movement as personal -> pending count drops to 0.
        await cashRepo.reclassifyPendingMovement(
          movementId: pendingId,
          newCategory: MoneyMovementCategory.personalNonBusiness,
        );
        nequi = await cashRepo.watchNequiSummary(businessDate).first;
        expect(nequi.pendingClassificationCount, 0);
        expect(nequi.personalExcludedCount, 2);
      },
    );
  });

  group('Cash drawer float, withdrawal & account transfers (RN06)', () {
    test(
      'tracks opening float, withdrawal and atomic Nequi <-> Cash transfer with shared transferGroupId',
      () async {
        const businessDate = '2026-12-08';

        await cashRepo.recordMoneyMovement(
          operationKey: 'float-1',
          movementDate: businessDate,
          account: MoneyAccount.cashDrawer,
          direction: MoneyDirection.inflow,
          category: MoneyMovementCategory.openingFloat,
          amountCop4: const Money.fromPesos(100000).cop4,
        );
        await cashRepo.recordMoneyMovement(
          operationKey: 'withdraw-1',
          movementDate: businessDate,
          account: MoneyAccount.cashDrawer,
          direction: MoneyDirection.outflow,
          category: MoneyMovementCategory.ownerWithdrawal,
          amountCop4: const Money.fromPesos(10000).cop4,
        );
        final groupId = await cashRepo.recordTransfer(
          operationKey: 'transfer-1',
          movementDate: businessDate,
          fromAccount: MoneyAccount.nequiPersonal,
          toAccount: MoneyAccount.cashDrawer,
          amountCop4: const Money.fromPesos(30000).cop4,
        );

        final drawer = await cashRepo.watchCashDrawerSummary(businessDate).first;
        expect(drawer.openingFloat, const Money.fromPesos(100000));
        expect(drawer.expectedCash, const Money.fromPesos(120000));

        final nequi = await cashRepo.watchNequiSummary(businessDate).first;
        expect(nequi.ownerFundsNet, const Money.fromPesos(-30000));
        expect(
          nequi.movements.single.transferGroupId,
          groupId,
        );
      },
    );
  });
}
