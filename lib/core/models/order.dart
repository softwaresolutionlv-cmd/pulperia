enum OrderStatus { pending, preparing, onTheWay, delivered, cancelled }

extension OrderStatusX on OrderStatus {
  String get label {
    switch (this) {
      case OrderStatus.pending:
        return 'Pendiente';
      case OrderStatus.preparing:
        return 'En preparacion';
      case OrderStatus.onTheWay:
        return 'En camino';
      case OrderStatus.delivered:
        return 'Entregado';
      case OrderStatus.cancelled:
        return 'Cancelado';
    }
  }
}

class OrderItem {
  const OrderItem({
    required this.productName,
    required this.quantity,
    required this.unitPrice,
  });

  final String productName;
  final int quantity;
  final double unitPrice;

  double get total => quantity * unitPrice;
}

class OrderSummary {
  const OrderSummary({
    required this.orderNumber,
    required this.merchantName,
    required this.createdAt,
    required this.status,
    required this.items,
  });

  final String orderNumber;
  final String merchantName;
  final DateTime createdAt;
  final OrderStatus status;
  final List<OrderItem> items;

  double get total => items.fold<double>(0, (sum, item) => sum + item.total);
}
