import 'package:flutter/material.dart';
import 'package:property_selling/models/property.dart';

class RecentlyViewedManager {
  static final ValueNotifier<List<Property>> viewedPropertiesNotifier = ValueNotifier<List<Property>>([]);

  static List<Property> get viewedProperties => viewedPropertiesNotifier.value;

  static void addViewedProperty(Property property) {
    final currentList = List<Property>.from(viewedPropertiesNotifier.value);
    
    // Remove if already exists to move it to the top (newest first)
    currentList.removeWhere((p) => p.id == property.id);
    currentList.insert(0, property);

    // Keep only last 10 viewed properties
    if (currentList.length > 10) {
      currentList.removeRange(10, currentList.length);
    }

    viewedPropertiesNotifier.value = currentList;
  }

  static void clearHistory() {
    viewedPropertiesNotifier.value = [];
  }
}
