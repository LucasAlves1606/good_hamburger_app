import 'dart:convert';
import 'package:good_hamburger/data/models/menu_item.dart';
import 'package:flutter/services.dart';

class MenuService {
  
  Future<List<MenuItem>> fetchMenuItems() async {
   
    await Future.delayed(const Duration(seconds: 1));

    final String response = await rootBundle.loadString('assets/data/menu.json');

    final List<dynamic> data = jsonDecode(response) as List<dynamic>;

    return data.map((json) => MenuItem.fromJson(json)).toList();
  }
}