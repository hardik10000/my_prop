import 'package:flutter/material.dart';
import 'package:property_selling/models/property.dart';
import 'package:property_selling/utils/favorite_manager.dart';
import 'package:property_selling/utils/property_manager.dart';
import 'package:property_selling/utils/recently_viewed_manager.dart';
import 'package:property_selling/utils/inquiry_manager.dart';
import 'package:property_selling/screen/property/property_gallery_screen.dart';

class PropertyDetailScreen extends StatefulWidget {
  final Property property;

  const PropertyDetailScreen({
    super.key,
    required this.property,
  });

  @override
  State<PropertyDetailScreen> createState() => _PropertyDetailScreenState();
}

class _PropertyDetailScreenState extends State<PropertyDetailScreen> {
  int _currentImageIndex = 0;
  bool _isDescriptionExpanded = false;

  @override
  void initState() {
    super.initState();
    // Record recently viewed property
    WidgetsBinding.instance.addPostFrameCallback((_) {
      RecentlyViewedManager.addViewedProperty(widget.property);
    });
  }

  Property get _property {
    return PropertyManager.propertiesNotifier.value.firstWhere(
      (p) => p.id == widget.property.id,
      orElse: () => widget.property,
    );
  }

  void _showBookingDialog() {
    final property = _property;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = const Color(0xFF0F2F64);
    final accentColor = isDark ? Colors.white : primaryColor;
    final dialogBg = isDark ? const Color(0xFF1E1E2E) : Colors.white;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: dialogBg,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Confirm Booking', style: TextStyle(color: accentColor, fontWeight: FontWeight.bold)),
        content: Text(
          'Would you like to schedule a viewing and inquire about "${property.title}"?',
          style: TextStyle(color: isDark ? Colors.grey[300] : Colors.black),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Cancel', style: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey[600])),
          ),
          ElevatedButton(
            onPressed: () {
              // Add to InquiryManager
              InquiryManager.addInquiry(
                property,
                'Booking scheduled for a physical viewing and consultation.',
              );
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Booking request sent for ${property.title}! The agent will contact you soon.'),
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: Colors.green,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: isDark ? Colors.blue : primaryColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Confirm', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = const Color(0xFF0F2F64);
    final accentColor = isDark ? Colors.white : primaryColor;
    final overlayBtnBg = isDark ? const Color(0xFF1E1E2E) : Colors.white;
    final featureContainerBg = isDark ? const Color(0xFF1E1E2E) : Colors.grey[50];
    final agentContainerBg = isDark ? const Color(0xFF1E1E2E) : Colors.white;

    return ValueListenableBuilder<List<Property>>(
      valueListenable: PropertyManager.propertiesNotifier,
      builder: (context, properties, _) {
        final property = _property;
        final exists = properties.any((p) => p.id == widget.property.id);
        
        if (!exists) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        return Scaffold(
          backgroundColor: isDark ? const Color(0xFF121214) : Colors.white,
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Image Slide Section
                Stack(
                  children: [
                    SizedBox(
                      height: 350,
                      child: PageView.builder(
                        itemCount: property.galleryImages.length,
                        onPageChanged: (index) {
                          setState(() {
                            _currentImageIndex = index;
                          });
                        },
                        itemBuilder: (context, index) {
                          final img = property.galleryImages[index];
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => PropertyGalleryScreen(
                                    galleryImages: property.galleryImages,
                                    initialIndex: index,
                                  ),
                                ),
                              );
                            },
                            child: img.startsWith('assets/')
                                ? Image.asset(
                                    img,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  )
                                : Image.network(
                                    img,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) => Container(
                                      color: isDark ? const Color(0xFF1E1E2E) : Colors.grey[200],
                                      child: Icon(Icons.broken_image, color: Colors.grey[400], size: 48),
                                    ),
                                  ),
                          );
                        },
                      ),
                    ),
                    
                    // Overlay Top Buttons
                    SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Back Button
                            GestureDetector(
                              onTap: () => Navigator.of(context).pop(),
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: overlayBtnBg,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(Icons.arrow_back_ios_new_rounded, size: 20, color: accentColor),
                              ),
                            ),
                            // Actions (Favorite)
                            Row(
                              children: [
                                // Favorite Button
                                ValueListenableBuilder<List<Property>>(
                                  valueListenable: FavoriteManager.favoritesNotifier,
                                  builder: (context, favorites, _) {
                                    final isFav = FavoriteManager.isFavorite(property);
                                    return GestureDetector(
                                      onTap: () {
                                        FavoriteManager.toggleFavorite(property);
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: overlayBtnBg,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          isFav ? Icons.favorite : Icons.favorite_border,
                                          size: 20,
                                          color: isFav ? Colors.red : (isDark ? Colors.grey[400] : Colors.grey[600]),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    
                    // Indicators Overlay
                    Positioned(
                      bottom: 16,
                      right: 16,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${_currentImageIndex + 1}/${property.galleryImages.length}',
                          style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
                
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title & Rating
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              property.title,
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: accentColor,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: isDark ? Colors.blue.withValues(alpha: 0.15) : primaryColor.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.star, color: Colors.amber, size: 16),
                                const SizedBox(width: 4),
                                Text(
                                  property.rating,
                                  style: TextStyle(color: isDark ? Colors.blue[300] : primaryColor, fontWeight: FontWeight.bold, fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      
                      // Address
                      Row(
                        children: [
                          Icon(Icons.location_on_outlined, color: isDark ? Colors.grey[400] : Colors.grey[600], size: 18),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              property.address,
                              style: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey[600], fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      
                      // Price Banner
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            property.price,
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                              color: isDark ? Colors.blue[300] : primaryColor,
                            ),
                          ),
                          Text(
                            ' / month',
                            style: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey[500], fontSize: 14),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      
                      // Features Row
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: featureContainerBg,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: isDark ? Colors.grey[800]! : Colors.grey[200]!),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildFeature(context, Icons.king_bed_outlined, '${property.bedrooms} Beds'),
                            _buildFeature(context, Icons.bathtub_outlined, '${property.bathrooms} Baths'),
                            _buildFeature(context, Icons.square_foot_outlined, '${property.sqft.toInt()} sqft'),
                            _buildFeature(context, Icons.category_outlined, property.category),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      
                      // Description
                      Text(
                        'About Property',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: accentColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        property.description,
                        maxLines: _isDescriptionExpanded ? null : 3,
                        overflow: _isDescriptionExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
                        style: TextStyle(
                          color: isDark ? Colors.grey[300] : Colors.grey[700],
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _isDescriptionExpanded = !_isDescriptionExpanded;
                          });
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4.0),
                          child: Text(
                            _isDescriptionExpanded ? 'Read Less' : 'Read More',
                            style: TextStyle(color: isDark ? Colors.blue : primaryColor, fontWeight: FontWeight.bold, fontSize: 13),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      
                      // Gallery Preview Section
                      Text(
                        'Gallery',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: accentColor,
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 80,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: property.galleryImages.length,
                          itemBuilder: (context, index) {
                            final img = property.galleryImages[index];
                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => PropertyGalleryScreen(
                                      galleryImages: property.galleryImages,
                                      initialIndex: index,
                                    ),
                                  ),
                                );
                              },
                              child: Container(
                                width: 80,
                                margin: const EdgeInsets.only(right: 12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: isDark ? Colors.grey[800]! : Colors.grey[200]!),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: img.startsWith('assets/')
                                      ? Image.asset(img, fit: BoxFit.cover)
                                      : Image.network(
                                          img,
                                          fit: BoxFit.cover,
                                          errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image),
                                        ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 28),
                      
                      // Agent / Owner details
                      Text(
                        'Listed By',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: accentColor,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: agentContainerBg,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: isDark ? Colors.grey[800]! : Colors.grey[200]!),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 28,
                              backgroundColor: isDark ? Colors.blue.withValues(alpha: 0.15) : primaryColor.withValues(alpha: 0.1),
                              child: Text(
                                property.agentName.substring(0, 1),
                                style: TextStyle(color: isDark ? Colors.blue[300] : primaryColor, fontWeight: FontWeight.bold, fontSize: 20),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    property.agentName,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      color: accentColor,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Real Estate Agent',
                                    style: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey[600], fontSize: 13),
                                  ),
                                ],
                              ),
                            ),
                            
                            // Action Buttons
                            Row(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.phone_outlined),
                                  color: isDark ? Colors.blue[300] : primaryColor,
                                  onPressed: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Calling agent: ${property.agentPhone}'),
                                        behavior: SnackBarBehavior.floating,
                                      ),
                                    );
                                  },
                                ),
                                IconButton(
                                  icon: const Icon(Icons.message_outlined),
                                  color: isDark ? Colors.blue[300] : primaryColor,
                                  onPressed: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Chat messages is not implemented in this demo.'),
                                        behavior: SnackBarBehavior.floating,
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40),
                      
                      // Action Button
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: _showBookingDialog,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isDark ? Colors.blue : primaryColor,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            elevation: 2,
                          ),
                          child: const Text(
                            'Book Appointment',
                            style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildFeature(BuildContext context, IconData icon, String label) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = const Color(0xFF0F2F64);

    return Column(
      children: [
        Icon(icon, color: isDark ? Colors.blue[300] : primaryColor, size: 24),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            color: isDark ? Colors.grey[300] : Colors.grey[700],
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
