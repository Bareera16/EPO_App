import 'package:flutter/foundation.dart';

class Plant {
  final String name;
  final String desc;
  final double price;

  Plant({required this.name, required this.desc, required this.price});
}

class PlantProvider with ChangeNotifier {
  // Only these plants in the list
  final List<Plant> _plants = [
    Plant(name: 'Organic Baby Spinach', desc: 'Tender, nutrient-rich leaves perfect for salads and smoothies.', price: 3.0),
    Plant(name: 'Premium Basil', desc: 'Aromatic herb, ideal for Italian dishes and pesto.', price: 2.8),
    Plant(name: 'Mixed Micro Greens', desc: 'A blend of young, flavorful greens for garnishes and salads.', price: 4.2),
    Plant(name: 'Butter Lettuce', desc: 'Soft, buttery leaves, great for wraps and salads.', price: 2.5),
    Plant(name: 'Fresh Cilantro', desc: 'Fragrant herb, essential for salsas and curries.', price: 1.9),
    Plant(name: 'Arugula Mix', desc: 'Peppery greens, perfect for salads and sandwiches.', price: 2.7),
  ];

  List<Plant> get plants => _plants;

  void addPlant(Plant plant) {
    _plants.add(plant);
    notifyListeners(); // Notify widgets listening to this provider
  }
}
