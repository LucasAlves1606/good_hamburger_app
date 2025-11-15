// lib/features/cart/providers/cart_provider.dart
import 'package:flutter_riverpod/legacy.dart';
import 'package:good_hamburger/data/models/item_type.dart';
import 'package:good_hamburger/data/models/menu_item.dart';

class CartState {
  final List<MenuItem> items;

  CartState(this.items);

  double get subtotal =>
      items.fold(0.0, (total, item) => total + item.price);

  bool get hasSandwich => items.any((item) => item.type == ItemType.sandwich);
  bool get hasFries => items.any((item) => item.type == ItemType.fries);
  bool get hasSoftDrink => items.any((item) => item.type == ItemType.softDrink);

  double get discountPercent {
    if (hasSandwich && hasFries && hasSoftDrink) {
      return 0.20; 
    }
    if (hasSandwich && hasSoftDrink) {
      return 0.15;
    }
    if (hasSandwich && hasFries) {
      return 0.10; 
    }
    return 0.0;
  }

  double get discountAmount => subtotal * discountPercent;

  double get total => subtotal - discountAmount;
}

class CartNotifier extends StateNotifier<CartState> {
  CartNotifier() : super(CartState([]));

  String? _findDuplicateType(MenuItem item) {
    if (item.type == ItemType.sandwich && state.hasSandwich) {
      return 'Only one sandwich allowed per order.';
    }
    if (item.type == ItemType.fries && state.hasFries) {
      return 'Only one fries allowed per order.';
    }
    if (item.type == ItemType.softDrink && state.hasSoftDrink) {
      return 'Only one soft drink allowed per order.';
    }
    return null;
  }

  String? addItem(MenuItem item) {
    final duplicateError = _findDuplicateType(item);
    if (duplicateError != null) {
      return duplicateError;
    }

    final newItems = [...state.items, item];
    state = CartState(newItems);
    return null;
  }

  void removeItem(MenuItem item) {
    final newItems = state.items.where((i) => i.id != item.id).toList();
    state = CartState(newItems);
  }

  void clearCart() {
    state = CartState([]);
  }
}

final cartProvider = StateNotifierProvider<CartNotifier, CartState>((ref) {
  return CartNotifier();
});