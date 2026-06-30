import 'package:flutter/material.dart';
import 'package:property_selling/models/property.dart';

class PropertyManager {
  static final List<Property> _initialProperties = [
    Property(
      id: 'prop_1',
      imageUrl: 'assets/property1.jpg',
      galleryImages: [
        'assets/property1.jpg',
        'assets/banner1.jpg',
        'assets/banner2.jpg',
        'assets/banner3.jpg',
      ],
      title: 'Modern Family House',
      address: '123 Main Street, New York',
      price: '\$2,450',
      rating: '4.5',
      description: 'A stunning modern family home featuring a spacious layout, floor-to-ceiling windows, and premium smart home integrations. Located in a tranquil, tree-lined suburban neighborhood with easy access to schools and parks.',
      bedrooms: 3,
      bathrooms: 2,
      sqft: 1500.0,
      category: 'House',
      agentName: 'Sarah Jenkins',
      agentPhone: '+1 (555) 019-2834',
      isUserCreated: false,
    ),
    Property(
      id: 'prop_2',
      imageUrl: 'assets/property2.jpg',
      galleryImages: [
        'assets/property2.jpg',
        'assets/banner4.jpg',
        'assets/banner2.jpg',
      ],
      title: 'Luxury Apartment',
      address: '456 Park Avenue, New York',
      price: '\$1,850',
      rating: '4.3',
      description: 'Immaculate high-rise luxury apartment offering panoramic city views. Features custom Italian cabinetry, state-of-the-art kitchen appliances, a secure lobby concierge, and access to a private wellness rooftop pool.',
      bedrooms: 2,
      bathrooms: 2,
      sqft: 1100.0,
      category: 'Apartment',
      agentName: 'Marcus Sterling',
      agentPhone: '+1 (555) 014-9382',
      isUserCreated: false,
    ),
    Property(
      id: 'prop_3',
      imageUrl: 'assets/banner1.jpg',
      galleryImages: [
        'assets/banner1.jpg',
        'assets/property1.jpg',
        'assets/property2.jpg',
      ],
      title: 'Marina Heights Penthouse',
      address: 'Dubai Marina, Dubai',
      price: '\$5,200',
      rating: '4.8',
      description: 'A spectacular penthouse apartment located in the prestigious Dubai Marina. Features state-of-the-art automation, Italian marble flooring, a huge outdoor terrace, and a private temperature-controlled plunge pool.',
      bedrooms: 4,
      bathrooms: 4,
      sqft: 3400.0,
      category: 'Apartment',
      agentName: 'Aisha Al-Mansoori',
      agentPhone: '+971 50 123 4567',
      isUserCreated: false,
    ),
    Property(
      id: 'prop_4',
      imageUrl: 'assets/banner2.jpg',
      galleryImages: [
        'assets/banner2.jpg',
        'assets/property1.jpg',
        'assets/property2.jpg',
      ],
      title: 'Heritage Palace Villa',
      address: 'Jaipur, Rajasthan, India',
      price: '\$3,150',
      rating: '4.7',
      description: 'A luxurious villa built with classic Rajasthani heritage architecture. Boasts handcrafted archways, private courtyards, a lush manicured lawn, modern premium fittings, and a peaceful green neighborhood.',
      bedrooms: 5,
      bathrooms: 5,
      sqft: 4200.0,
      category: 'Villa',
      agentName: 'Rajesh Sharma',
      agentPhone: '+91 98765 43210',
      isUserCreated: false,
    ),
    Property(
      id: 'prop_5',
      imageUrl: 'assets/banner3.jpg',
      galleryImages: [
        'assets/banner3.jpg',
        'assets/property1.jpg',
        'assets/property2.jpg',
      ],
      title: 'Classic London Townhouse',
      address: 'Kensington High Street, London, UK',
      price: '\$4,800',
      rating: '4.6',
      description: 'A beautifully preserved Victorian townhouse in Kensington. Spans three floors, featuring high ceilings, original fireplaces, a private landscaped back garden, and high-end luxury interiors throughout.',
      bedrooms: 3,
      bathrooms: 3,
      sqft: 2200.0,
      category: 'House',
      agentName: 'James Sinclair',
      agentPhone: '+44 20 7946 0958',
      isUserCreated: false,
    ),
  ];

  static final ValueNotifier<List<Property>> propertiesNotifier = ValueNotifier<List<Property>>(_initialProperties);

  static List<Property> get allProperties => propertiesNotifier.value;

  static void addProperty(Property property) {
    final currentList = List<Property>.from(propertiesNotifier.value);
    currentList.insert(0, property); // Insert new listings at the top
    propertiesNotifier.value = currentList;
  }

  static void updateProperty(Property updatedProperty) {
    final currentList = List<Property>.from(propertiesNotifier.value);
    final index = currentList.indexWhere((p) => p.id == updatedProperty.id);
    if (index >= 0) {
      currentList[index] = updatedProperty;
      propertiesNotifier.value = currentList;
    }
  }

  static void deleteProperty(String id) {
    final currentList = List<Property>.from(propertiesNotifier.value);
    currentList.removeWhere((p) => p.id == id);
    propertiesNotifier.value = currentList;
  }
}
