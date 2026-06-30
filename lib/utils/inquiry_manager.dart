import 'package:flutter/material.dart';
import 'package:property_selling/models/property.dart';

class Inquiry {
  final String id;
  final Property property;
  final String date;
  final String status; // 'Pending', 'Confirmed', 'Completed'
  final String message;

  Inquiry({
    required this.id,
    required this.property,
    required this.date,
    required this.status,
    required this.message,
  });
}

class InquiryManager {
  static final ValueNotifier<List<Inquiry>> inquiriesNotifier = ValueNotifier<List<Inquiry>>([
    Inquiry(
      id: 'inq_1',
      property: Property(
        id: 'prop_1',
        title: 'Modern Family Home',
        imageUrl: 'assets/property1.jpg',
        price: '\$2,500',
        address: 'Suburb Heights, New York',
        bedrooms: 3,
        bathrooms: 2,
        sqft: 1800,
        rating: '4.8',
        category: 'House',
        description: 'A stunning modern family home featuring a spacious layout, floor-to-ceiling windows, and premium smart home integrations.',
        agentName: 'John Doe',
        agentPhone: '+91 9876543210',
        galleryImages: ['assets/property1.jpg', 'assets/banner1.jpg'],
      ),
      date: 'June 18, 2026',
      status: 'Confirmed',
      message: 'Inquired about scheduling a viewing for this weekend.',
    ),
    Inquiry(
      id: 'inq_2',
      property: Property(
        id: 'prop_2',
        title: 'Luxury Downtown Apartment',
        imageUrl: 'assets/property2.jpg',
        price: '\$3,800',
        address: 'Downtown Fifth Ave, New York',
        bedrooms: 2,
        bathrooms: 2,
        sqft: 1200,
        rating: '4.9',
        category: 'Apartment',
        description: 'Experience luxury living in this premium downtown apartment with panoramic skyline views, high-end amenities, and private balcony.',
        agentName: 'Sarah Smith',
        agentPhone: '+91 9876543211',
        galleryImages: ['assets/property2.jpg', 'assets/banner2.jpg'],
      ),
      date: 'June 15, 2026',
      status: 'Completed',
      message: 'Interested in a 1-year lease agreement.',
    ),
  ]);

  static List<Inquiry> get inquiries => inquiriesNotifier.value;

  static void addInquiry(Property property, String message) {
    final currentList = List<Inquiry>.from(inquiriesNotifier.value);
    
    // Formatting date
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    final now = DateTime.now();
    final dateString = '${months[now.month - 1]} ${now.day}, ${now.year}';

    final newInquiry = Inquiry(
      id: 'inq_${DateTime.now().millisecondsSinceEpoch}',
      property: property,
      date: dateString,
      status: 'Pending',
      message: message,
    );

    currentList.insert(0, newInquiry);
    inquiriesNotifier.value = currentList;
  }
}
