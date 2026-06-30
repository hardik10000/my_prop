import 'dart:math';

class Property {
  final String id;
  final String imageUrl;
  final List<String> galleryImages;
  final String title;
  final String address;
  final String price;
  final String rating;
  final String description;
  final int bedrooms;
  final int bathrooms;
  final double sqft;
  final String category;
  final String agentName;
  final String agentPhone;
  final bool isUserCreated; // To check if user can edit/delete this property

  Property({
    String? id,
    required this.imageUrl,
    List<String>? galleryImages,
    required this.title,
    required this.address,
    required this.price,
    required this.rating,
    String? description,
    int? bedrooms,
    int? bathrooms,
    double? sqft,
    String? category,
    String? agentName,
    String? agentPhone,
    bool? isUserCreated,
  })  : id = id ?? Random().nextInt(1000000).toString(),
        galleryImages = galleryImages ?? [imageUrl],
        description = description ?? 'Beautiful property situated in a premium neighborhood, complete with modern fittings and premium finishes.',
        bedrooms = bedrooms ?? 3,
        bathrooms = bathrooms ?? 2,
        sqft = sqft ?? 1200.0,
        category = category ?? 'House',
        agentName = agentName ?? 'Sarah Jenkins',
        agentPhone = agentPhone ?? '+1 987 654 3210',
        isUserCreated = isUserCreated ?? false;
}
