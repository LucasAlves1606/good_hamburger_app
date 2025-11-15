import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:good_hamburger/data/models/order.dart';
import 'package:good_hamburger/features/cart/providers/cart_provider.dart';

class OrderNotifier extends StateNotifier<List<Order>> {
  final Ref _ref;

  OrderNotifier(this._ref) : super([]);

  void submitOrder(String customerName) {
    final cartState = _ref.read(cartProvider);

    if (cartState.items.isEmpty) return;

    final newOrder = Order(
      id: DateTime.now().toIso8601String(),
      customerName: customerName,
      items: cartState.items,
      subtotal: cartState.subtotal,
      discountAmount: cartState.discountAmount,
      total: cartState.total,
      orderDate: DateTime.now(),
    );

    state = [...state, newOrder];

    _ref.read(cartProvider.notifier).clearCart();
  }
}

final orderProvider = StateNotifierProvider<OrderNotifier, List<Order>>((ref) {
  return OrderNotifier(ref);
});