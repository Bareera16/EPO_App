import 'package:flutter/material.dart';

class AppProvider extends ChangeNotifier {
  int _currentNavIndex = 0;

  int get currentNavIndex => _currentNavIndex;

  void setNavIndex(int index) {
    _currentNavIndex = index;
    notifyListeners();
  }
}

class GrowingLayer {
  final String id;
  final String name;
  final bool isActive;
  final int progress;
  final String plant;
  final int daysToHarvest;

  GrowingLayer({
    required this.id,
    required this.name,
    required this.isActive,
    required this.progress,
    required this.plant,
    required this.daysToHarvest,
  });
}

class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double rating;
  final int reviewCount;
  final String imageUrl;
  final bool inStock;
  final bool isOrganic;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    required this.reviewCount,
    required this.imageUrl,
    required this.inStock,
    required this.isOrganic,
  });
}
