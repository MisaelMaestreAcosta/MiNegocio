import 'package:flutter_test/flutter_test.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/features/orders/data/orders_repository.dart';
import 'package:mi_negocio/features/orders/domain/order_models.dart';
import 'package:mi_negocio/features/sales/data/sales_repository.dart';
import 'package:mi_negocio/features/sales/domain/sale_models.dart';

void main() {
  late AppDatabase db;
  late SalesRepository salesRepo;
  late OrdersRepository ordersRepo;

  setUp(() {
    db = AppDatabase.inMemory();
    salesRepo = SalesRepository(db);
    ordersRepo = OrdersRepository(db, salesRepo);
  });

  tearDown(() async {
    await db.close();
  });

  test(
    'CA06: creating and cancelling WhatsApp orders does not affect sales or cash movements',
    () async {
      final orderId = await ordersRepo.saveOrder(
        orderKind: OrderKind.customJob,
        customerName: 'Laura Pérez',
        contactRef: '3001112233',
        description: '40 impresiones a color y anillado',
        dueDate: '2026-12-10',
        agreedPriceCop4: Money.fromPesos(24000).cop4,
      );

      final pendingCount = await ordersRepo.watchPendingCustomJobsCount().first;
      expect(pendingCount, 1);

      expect(await db.select(db.sales).get(), isEmpty);
      expect(await db.select(db.moneyMovements).get(), isEmpty);

      await ordersRepo.updateOrderStatus(
        orderId: orderId,
        nextStatus: OrderStatus.cancelled,
      );

      expect(await ordersRepo.watchPendingCustomJobsCount().first, 0);
      expect(await db.select(db.sales).get(), isEmpty);
      expect(await db.select(db.moneyMovements).get(), isEmpty);

      await expectLater(
        () => ordersRepo.deliverAndChargeOrder(
          orderId: orderId,
          deliveryDate: '2026-12-10',
          paymentMethod: SalePaymentMethod.cash,
        ),
        throwsStateError,
      );
    },
  );

  test(
    'CA06 / RN07: delivering an order creates one linked Nequi sale and blocks duplicate charges',
    () async {
      final orderId = await ordersRepo.saveOrder(
        orderKind: OrderKind.customJob,
        customerName: 'Carlos Gómez',
        contactRef: '3109998877',
        description: 'Trabajo plastificado + 20 copias',
        dueDate: '2026-12-09',
        agreedPriceCop4: Money.fromPesos(18000).cop4,
      );

      await ordersRepo.updateOrderStatus(
        orderId: orderId,
        nextStatus: OrderStatus.ready,
      );

      final firstDelivery = await ordersRepo.deliverAndChargeOrder(
        orderId: orderId,
        deliveryDate: '2026-12-09',
        paymentMethod: SalePaymentMethod.nequi,
        notes: 'Entregado al hermano',
      );

      expect(firstDelivery.wasAlreadyDelivered, isFalse);
      expect(firstDelivery.grossTotalCop4, Money.fromPesos(18000).cop4);

      final sales = await db.select(db.sales).get();
      expect(sales, hasLength(1));
      expect(sales.single.id, firstDelivery.saleId);
      expect(sales.single.paymentMethod, SalePaymentMethod.nequi.dbValue);

      final movements = await db.select(db.moneyMovements).get();
      expect(movements, hasLength(1));
      expect(movements.single.account, 'NEQUI_PERSONAL');
      expect(movements.single.direction, 'IN');
      expect(movements.single.amountCop4, Money.fromPesos(18000).cop4);

      final orderRow = await (db.select(
        db.orders,
      )..where((t) => t.id.equals(orderId))).getSingle();
      expect(orderRow.status, OrderStatus.delivered.dbValue);
      expect(orderRow.linkedSaleId, firstDelivery.saleId);

      // Re-invoking delivery must be idempotent and never create a second sale.
      final retryDelivery = await ordersRepo.deliverAndChargeOrder(
        orderId: orderId,
        deliveryDate: '2026-12-09',
        paymentMethod: SalePaymentMethod.cash,
      );

      expect(retryDelivery.wasAlreadyDelivered, isTrue);
      expect(retryDelivery.saleId, firstDelivery.saleId);
      expect(retryDelivery.receiptNumber, firstDelivery.receiptNumber);
      expect(await db.select(db.sales).get(), hasLength(1));
      expect(await db.select(db.moneyMovements).get(), hasLength(1));

      // Delivered orders cannot be edited or reopened.
      await expectLater(
        () => ordersRepo.saveOrder(
          existingId: orderId,
          orderKind: OrderKind.customJob,
          description: 'Intento de modificación',
        ),
        throwsStateError,
      );
      await expectLater(
        () => ordersRepo.updateOrderStatus(
          orderId: orderId,
          nextStatus: OrderStatus.pending,
        ),
        throwsStateError,
      );
    },
  );

  test(
    'RN07: product requests stay separate from custom jobs counter and support cash delivery with change',
    () async {
      await ordersRepo.saveOrder(
        orderKind: OrderKind.customJob,
        description: 'Pendón escolar',
        agreedPriceCop4: Money.fromPesos(30000).cop4,
      );
      final requestId = await ordersRepo.saveOrder(
        orderKind: OrderKind.productRequest,
        customerName: 'Doña Martha',
        description: 'Marcadores acrílicos punta fina x12',
      );

      // Pending custom jobs count ignores product requests.
      expect(await ordersRepo.watchPendingCustomJobsCount().first, 1);

      final requests = await ordersRepo
          .watchOrders(orderKind: OrderKind.productRequest)
          .first;
      expect(requests, hasLength(1));
      expect(requests.single.id, requestId);

      final result = await ordersRepo.deliverAndChargeOrder(
        orderId: requestId,
        deliveryDate: '2026-12-09',
        finalPriceCop4: Money.fromPesos(22000).cop4,
        paymentMethod: SalePaymentMethod.cash,
        cashReceivedCop4: Money.fromPesos(50000).cop4,
      );

      expect(result.wasAlreadyDelivered, isFalse);
      expect(result.changeGivenCop4, Money.fromPesos(28000).cop4);
    },
  );
}
