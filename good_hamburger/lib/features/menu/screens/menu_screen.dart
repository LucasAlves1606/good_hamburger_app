import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:good_hamburger/features/cart/providers/cart_provider.dart';
import 'package:good_hamburger/features/cart/screens/cart_screen.dart';
import 'package:good_hamburger/features/menu/providers/menu_providers.dart';
import 'package:good_hamburger/features/menu/widgets/filter_button.dart';
import 'package:good_hamburger/features/menu/widgets/menu_item_card.dart';
import 'package:good_hamburger/features/orders/providers/order_provider.dart';
import 'package:good_hamburger/features/orders/screens/submitted_orders_screen.dart';
import 'package:good_hamburger/shared/utils/snackbar_helper.dart';

class MenuScreen extends ConsumerWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItems = ref.watch(cartProvider).items;
    final submittedOrders = ref.watch(orderProvider);
    final menuItemsAsync = ref.watch(menuItemsProvider);
    final filteredList = ref.watch(filteredMenuItemsProvider);
    final currentFilter = ref.watch(menuFilterProvider);

    return Scaffold(
      appBar: AppBar(
        leading: Badge(
          isLabelVisible: submittedOrders.isNotEmpty,
          child: IconButton(
            icon: const Icon(Icons.receipt_long_outlined),
            tooltip: 'My Orders',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SubmittedOrdersScreen(),
                ),
              );
            },
          ),
        ),

        title: const Text('Good Hamburger Menu'),

        actions: [
          Badge(
            label: Text(cartItems.length.toString()),
            isLabelVisible: cartItems.isNotEmpty,
            child: IconButton(
              icon: const Icon(Icons.shopping_cart_outlined),
              tooltip: 'My Cart',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CartScreen()),
                );
              },
            ),
          ),
        ],
      ),
      body: menuItemsAsync.when(
        loading: () => const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 16),
              Text('Loading...'),
            ],
          ),
        ),
        error: (error, stackTrace) => Center(
          child: Text('Failed to load menu: $error'),
        ),
        data: (_) {
          return Column(
            children: [
              _buildFilterBar(context, ref, currentFilter),
              Expanded(
                child: ListView.builder(
                  itemCount: filteredList.length,
                  itemBuilder: (context, index) {
                    final item = filteredList[index];
                    return MenuItemCard(
                      item: item,
                      onAddToCart: () {
                        final errorMessage =
                            ref.read(cartProvider.notifier).addItem(item);

                        if (errorMessage != null) {
                          showAppSnackBar(
                            context,
                            errorMessage,
                            type: SnackBarType.error,
                          );
                        } else {
                          showAppSnackBar(
                            context,
                            '${item.name} added to cart!',
                            type: SnackBarType.success,
                          );
                        }
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildFilterBar(
    BuildContext context,
    WidgetRef ref,
    MenuFilter currentFilter,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      color: Theme.of(context).colorScheme.surface,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FilterButton(
            text: 'All',
            onPressed: () =>
                ref.read(menuFilterProvider.notifier).state = MenuFilter.all,
            isSelected: currentFilter == MenuFilter.all,
          ),
          FilterButton(
            text: 'Sandwiches',
            onPressed: () =>
                ref.read(menuFilterProvider.notifier).state =
                    MenuFilter.sandwich,
            isSelected: currentFilter == MenuFilter.sandwich,
          ),
          FilterButton(
            text: 'Extras',
            onPressed: () =>
                ref.read(menuFilterProvider.notifier).state = MenuFilter.extra,
            isSelected: currentFilter == MenuFilter.extra,
          ),
        ],
      ),
    );
  }
}