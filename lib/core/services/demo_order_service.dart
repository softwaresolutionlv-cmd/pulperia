import 'package:delivery_platform/core/models/order.dart';

class DemoOrderService {
  DemoOrderService._();

  static final List<OrderSummary> _orders = <OrderSummary>[
    OrderSummary(
      orderNumber: 'PR-1024',
      merchantName: 'Las Flores Cafe',
      createdAt: DateTime(2026, 6, 18, 8, 45),
      status: OrderStatus.delivered,
      items: <OrderItem>[
        OrderItem(productName: 'Cafe Latte', quantity: 2, unitPrice: 3.5),
        OrderItem(
          productName: 'Cheesecake de frutos rojos',
          quantity: 1,
          unitPrice: 4.25,
        ),
      ],
    ),
    OrderSummary(
      orderNumber: 'PR-1025',
      merchantName: 'Pulperia Centro',
      createdAt: DateTime(2026, 6, 19, 12, 10),
      status: OrderStatus.onTheWay,
      items: <OrderItem>[
        OrderItem(productName: 'Arroz 5 lb', quantity: 1, unitPrice: 4.1),
        OrderItem(productName: 'Paquete de huevos', quantity: 2, unitPrice: 2.85),
      ],
    ),
    OrderSummary(
      orderNumber: 'PR-1026',
      merchantName: 'Don Paco Grill',
      createdAt: DateTime(2026, 6, 19, 14, 30),
      status: OrderStatus.preparing,
      items: <OrderItem>[
        OrderItem(productName: 'Hamburguesa doble', quantity: 2, unitPrice: 6.95),
        OrderItem(productName: 'Tacos de res', quantity: 1, unitPrice: 5.5),
      ],
    ),
  ];

  static List<OrderSummary> orders() => List<OrderSummary>.unmodifiable(_orders);
}
