import 'package:flutter/material.dart';
import '../models/property.dart';

class FavoriteManager {
  static final ValueNotifier<List<Property>> favoritesNotifier = ValueNotifier([]);

  static void toggleFavorite(Property property) {
    final currentList = List<Property>.from(favoritesNotifier.value);
    final index = currentList.indexWhere((p) => p.title == property.title);
    
    if (index >= 0) {
      currentList.removeAt(index);
    } else {
      currentList.add(property);
    }
    
    favoritesNotifier.value = currentList;
  }

  static bool isFavorite(Property property) {
    return favoritesNotifier.value.any((p) => p.title == property.title);
  }
}
