import 'item_type.dart';

class MenuItem {
  final String id;
  final String name;
  final double price;
  final String category;
  final ItemType type;
  final String imagePath; 

  MenuItem({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.type,
    required this.imagePath, 
  });

  static ItemType _typeFromString(String type) {
    switch (type) {
      case 'sandwich':
        return ItemType.sandwich;
      case 'fries':
        return ItemType.fries;
      case 'soft_drink':
        return ItemType.softDrink;
      default:
        throw ArgumentError('Invalid item type: $type');
    }
  }

  factory MenuItem.fromJson(Map<String, dynamic> json) {
    return MenuItem(
      id: json['id'] as String,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      category: json['category'] as String,
      type: _typeFromString(json['type'] as String),
      imagePath: json['imagePath'] as String, 
    );
  }
}