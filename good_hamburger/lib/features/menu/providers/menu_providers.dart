import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:good_hamburger/data/models/menu_item.dart';
import 'package:good_hamburger/data/services/menu_service.dart';

enum MenuFilter { all, sandwich, extra }

final menuServiceProvider = Provider<MenuService>((ref) {
  return MenuService();
});

final menuItemsProvider = FutureProvider<List<MenuItem>>((ref) {
  final menuService = ref.watch(menuServiceProvider);
  return menuService.fetchMenuItems();
});

final menuFilterProvider = StateProvider<MenuFilter>((ref) {
  return MenuFilter.all;
});

final filteredMenuItemsProvider = Provider<List<MenuItem>>((ref) {
  final filter = ref.watch(menuFilterProvider);
  
  final menuItemsAsyncValue = ref.watch(menuItemsProvider);

  return menuItemsAsyncValue.when(
    data: (items) {
      switch (filter) {
        case MenuFilter.all:
          return items;
        case MenuFilter.sandwich:
          return items.where((item) => item.category == 'sandwich').toList();
        case MenuFilter.extra:
          return items.where((item) => item.category == 'extra').toList();
      }
    },
    loading: () => [],
    error: (err, stack) => [],
  );
});