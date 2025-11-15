import 'package:flutter_test/flutter_test.dart';
import 'package:good_hamburger/data/models/item_type.dart';
import 'package:good_hamburger/data/models/menu_item.dart';
import 'package:good_hamburger/features/cart/providers/cart_provider.dart';

final burger = MenuItem(
  id: 'burger',
  name: 'Burger',
  price: 5.00,
  category: 'sandwich',
  type: ItemType.sandwich,
  imagePath: 'assets/images/mock_burger.jpg',
);

final fries = MenuItem(
  id: 'fries',
  name: 'Fries',
  price: 2.00,
  category: 'extra',
  type: ItemType.fries,
  imagePath: 'assets/images/mock_fries.jpg',
);

final softDrink = MenuItem(
  id: 'soft_drink',
  name: 'Soft Drink',
  price: 2.50,
  category: 'extra',
  type: ItemType.softDrink,
  imagePath: 'assets/images/mock_drink.jpg',
);

void main() {
  late CartNotifier cartNotifier;

  setUp(() {
    cartNotifier = CartNotifier();
  });

  group('Cart Discount Logic', () {
    test(
        'should apply 20% discount for sandwich, fries, and soft drink combo',
        () {
      
      cartNotifier.addItem(burger);
      cartNotifier.addItem(fries);
      cartNotifier.addItem(softDrink);

    
      final state = cartNotifier.state;
      final subtotal = 5.00 + 2.00 + 2.50; 

      
      expect(state.subtotal, subtotal);
      expect(state.hasSandwich, true);
      expect(state.hasFries, true);
      expect(state.hasSoftDrink, true);
      expect(state.discountPercent, 0.20);
      expect(state.discountAmount, subtotal * 0.20);
      
     
      expect(state.total, closeTo(subtotal * (1 - 0.20), 0.001));
    });

    
    test('should apply 0% discount for no combo (e.g., only sandwich)',
        () {
      
      cartNotifier.addItem(burger);

      
      final state = cartNotifier.state;
      final subtotal = 5.00;

      
      expect(state.subtotal, subtotal);
      expect(state.hasSandwich, true);
      expect(state.hasFries, false);
      expect(state.hasSoftDrink, false);
      expect(state.discountPercent, 0.0);
      expect(state.discountAmount, 0.0);
      expect(state.total, subtotal);
    });

   
    test('should apply 15% discount for sandwich and soft drink combo',
        () {
     
      cartNotifier.addItem(burger);
      cartNotifier.addItem(softDrink);

      final state = cartNotifier.state;
      final subtotal = 5.00 + 2.50; 

   
      expect(state.discountPercent, 0.15);
     
      expect(state.total, closeTo(subtotal * (1 - 0.15), 0.001));
    });

    test('should apply 10% discount for sandwich and fries combo', () {
      
      cartNotifier.addItem(burger);
      cartNotifier.addItem(fries);

      final state = cartNotifier.state;
      final subtotal = 5.00 + 2.00;

      expect(state.discountPercent, 0.10);
      
      expect(state.total, closeTo(subtotal * (1 - 0.10), 0.001));
    });

    test('should return error message when adding a duplicate sandwich',
        () {
   
      final firstAddResult = cartNotifier.addItem(burger);

      final secondAddResult = cartNotifier.addItem(burger);
      final state = cartNotifier.state;

      expect(firstAddResult, isNull);
      expect(secondAddResult, isNotNull);
      expect(secondAddResult, 'Only one sandwich allowed per order.');
      expect(state.items.length, 1);
    });
  });
}