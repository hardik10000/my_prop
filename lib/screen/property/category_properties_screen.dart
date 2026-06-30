import 'package:flutter/material.dart';
import 'package:property_selling/models/property.dart';
import 'package:property_selling/utils/property_manager.dart';
import 'package:property_selling/utils/favorite_manager.dart';
import 'package:property_selling/screen/property/property_detail_screen.dart';

class CategoryPropertiesScreen extends StatefulWidget {
  final String category;

  const CategoryPropertiesScreen({
    super.key,
    required this.category,
  });

  @override
  State<CategoryPropertiesScreen> createState() => _CategoryPropertiesScreenState();
}

class _CategoryPropertiesScreenState extends State<CategoryPropertiesScreen> {
  late String _selectedCategory;
  final List<String> _categories = ['All', 'House', 'Apartment', 'Villa', 'Office'];

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.category;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = const Color(0xFF0F2F64);
    final accentColor = isDark ? Colors.white : primaryColor;
    final backgroundColor = isDark ? const Color(0xFF121214) : const Color(0xFFF8F9FC);

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1E1E2E) : Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: isDark ? Colors.grey[800]! : Colors.grey[200]!),
            ),
            child: IconButton(
              icon: Icon(Icons.arrow_back_ios_new_rounded, size: 16, color: accentColor),
              padding: EdgeInsets.zero,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ),
        title: Text(
          _selectedCategory == 'All' ? 'All Properties' : '${_selectedCategory}s',
          style: TextStyle(color: accentColor, fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          // Categories horizontal scroll
          SizedBox(
            height: 48,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemBuilder: (context, index) {
                final cat = _categories[index];
                final isSelected = cat.toLowerCase() == _selectedCategory.toLowerCase();
                final activeBg = isDark ? Colors.blue : primaryColor;
                final inactiveBg = isDark ? const Color(0xFF1E1E2E) : Colors.white;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedCategory = cat;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      color: isSelected ? activeBg : inactiveBg,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected
                            ? Colors.transparent
                            : (isDark ? Colors.grey[800]! : Colors.grey[200]!),
                      ),
                      boxShadow: (isSelected && !isDark)
                          ? [
                              BoxShadow(
                                color: primaryColor.withValues(alpha: 0.2),
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              )
                            ]
                          : null,
                    ),
                    child: Center(
                      child: Text(
                        cat,
                        style: TextStyle(
                          color: isSelected ? Colors.white : (isDark ? Colors.grey[300] : Colors.grey[700]),
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),

          // Main list or grid
          Expanded(
            child: ValueListenableBuilder<List<Property>>(
              valueListenable: PropertyManager.propertiesNotifier,
              builder: (context, properties, _) {
                final filtered = properties.where((p) {
                  return _selectedCategory == 'All' ||
                      p.category.toLowerCase() == _selectedCategory.toLowerCase();
                }).toList();

                if (filtered.isEmpty) {
                  return _buildEmptyState(isDark, accentColor);
                }

                return GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.70,
                  ),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final prop = filtered[index];
                    return _buildGridCard(prop, isDark, primaryColor, accentColor);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(bool isDark, Color accentColor) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E1E2E) : Colors.white,
                shape: BoxShape.circle,
                boxShadow: isDark
                    ? []
                    : [
                        BoxShadow(
                          color: Colors.grey.withValues(alpha: 0.05),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
              ),
              child: Icon(
                Icons.home_work_outlined,
                size: 72,
                color: isDark ? Colors.blue : const Color(0xFF0F2F64),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'No Properties Available',
              style: TextStyle(color: accentColor, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'We couldn\'t find any properties listed under the $_selectedCategory category at this time.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isDark ? Colors.grey[400] : Colors.grey[600],
                fontSize: 14,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: isDark ? Colors.blue : const Color(0xFF0F2F64),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
              child: const Text('Go Back'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGridCard(Property property, bool isDark, Color primaryColor, Color accentColor) {
    final cardBg = isDark ? const Color(0xFF1E1E2E) : Colors.white;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => PropertyDetailScreen(property: property)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isDark ? Colors.grey[800]! : Colors.grey[200]!),
          boxShadow: isDark
              ? []
              : [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Stack
            Expanded(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                    child: property.imageUrl.startsWith('assets/')
                        ? Image.asset(
                            property.imageUrl,
                            height: double.infinity,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          )
                        : Image.network(
                            property.imageUrl,
                            height: double.infinity,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Container(
                              color: isDark ? const Color(0xFF121214) : Colors.grey[100],
                              child: const Icon(Icons.broken_image),
                            ),
                          ),
                  ),
                  // Rating tag
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.65),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 12),
                          const SizedBox(width: 2),
                          Text(
                            property.rating,
                            style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Favorite overlay button
                  Positioned(
                    top: 10,
                    right: 10,
                    child: ValueListenableBuilder<List<Property>>(
                      valueListenable: FavoriteManager.favoritesNotifier,
                      builder: (context, favorites, _) {
                        final isFav = FavoriteManager.isFavorite(property);
                        return GestureDetector(
                          onTap: () {
                            FavoriteManager.toggleFavorite(property);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(FavoriteManager.isFavorite(property) 
                                    ? 'Added to Favorites' 
                                    : 'Removed from Favorites'),
                                duration: const Duration(seconds: 1),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              isFav ? Icons.favorite : Icons.favorite_border,
                              size: 16,
                              color: isFav ? Colors.red : Colors.grey,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            // Text Details
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    property.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: accentColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    property.address,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey[500], fontSize: 11),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${property.price}/mo',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.blue[300] : primaryColor,
                    ),
                  ),
                  const SizedBox(height: 6),
                  // Specifications
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.bed, size: 12, color: isDark ? Colors.grey[400] : Colors.grey[500]),
                          const SizedBox(width: 2),
                          Text('${property.bedrooms}', style: TextStyle(fontSize: 9, color: isDark ? Colors.grey[300] : Colors.grey[600])),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(Icons.bathtub, size: 12, color: isDark ? Colors.grey[400] : Colors.grey[500]),
                          const SizedBox(width: 2),
                          Text('${property.bathrooms}', style: TextStyle(fontSize: 9, color: isDark ? Colors.grey[300] : Colors.grey[600])),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(Icons.square_foot, size: 12, color: isDark ? Colors.grey[400] : Colors.grey[500]),
                          const SizedBox(width: 2),
                          Text('${property.sqft.toInt()} sqft', style: TextStyle(fontSize: 9, color: isDark ? Colors.grey[300] : Colors.grey[600])),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
