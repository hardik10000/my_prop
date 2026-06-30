import 'package:flutter/material.dart';
import 'package:property_selling/models/property.dart';
import 'package:property_selling/utils/property_manager.dart';
import 'package:property_selling/utils/favorite_manager.dart';
import 'package:property_selling/screen/property/property_detail_screen.dart';

class LocationSearchScreen extends StatefulWidget {
  final String initialLocation;

  const LocationSearchScreen({
    super.key,
    this.initialLocation = 'All',
  });

  @override
  State<LocationSearchScreen> createState() => _LocationSearchScreenState();
}

class _LocationSearchScreenState extends State<LocationSearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final List<Map<String, String>> _locations = [
    {
      'name': 'Dubai',
      'subtitle': '1200+ Properties',
      'image': 'assets/location1.jpg',
    },
    {
      'name': 'UK',
      'subtitle': '850+ Properties',
      'image': 'assets/location2.jpg',
    },
    {
      'name': 'USA',
      'subtitle': '650+ Properties',
      'image': 'assets/location3.jpg',
    },
    {
      'name': 'India',
      'subtitle': '450+ Properties',
      'image': 'assets/banner2.jpg',
    },
  ];

  @override
  void initState() {
    super.initState();
    if (widget.initialLocation != 'All') {
      _searchQuery = widget.initialLocation.toLowerCase();
      _searchController.text = widget.initialLocation;
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = const Color(0xFF0F2F64);
    final accentColor = isDark ? Colors.white : primaryColor;
    final backgroundColor = isDark ? const Color(0xFF121214) : const Color(0xFFF8F9FC);
    final cardBg = isDark ? const Color(0xFF1E1E2E) : Colors.white;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              color: cardBg,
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
          'Search by Location',
          style: TextStyle(color: accentColor, fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Search Bar at the top
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: isDark ? Colors.grey[800]! : Colors.grey[200]!),
                boxShadow: isDark
                    ? []
                    : [
                        BoxShadow(
                          color: Colors.grey.withValues(alpha: 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
              ),
              child: Row(
                children: [
                  Icon(Icons.location_on, color: isDark ? Colors.blue : primaryColor),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      style: TextStyle(color: isDark ? Colors.white : primaryColor),
                      decoration: InputDecoration(
                        hintText: 'Search city or country (e.g. India, USA)...',
                        hintStyle: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey[400], fontSize: 14),
                        border: InputBorder.none,
                      ),
                      onChanged: (val) {
                        setState(() {
                          _searchQuery = val.trim().toLowerCase();
                        });
                      },
                    ),
                  ),
                  if (_searchQuery.isNotEmpty)
                    IconButton(
                      icon: Icon(Icons.clear, size: 18, color: isDark ? Colors.grey[400] : Colors.black),
                      onPressed: () {
                        setState(() {
                          _searchController.clear();
                          _searchQuery = '';
                        });
                      },
                    ),
                ],
              ),
            ),
          ),

          // 2. Middle Section: Popular Location cards (Dubai, UK, USA, India)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Text(
              'Popular Locations',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: accentColor),
            ),
          ),
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _locations.length,
              itemBuilder: (context, index) {
                final loc = _locations[index];
                final name = loc['name']!;
                final subtitle = loc['subtitle']!;
                final image = loc['image']!;
                final isSelected = _searchQuery == name.toLowerCase();

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      if (isSelected) {
                        _searchController.clear();
                        _searchQuery = '';
                      } else {
                        _searchController.text = name;
                        _searchQuery = name.toLowerCase();
                      }
                    });
                  },
                  child: Container(
                    width: 140,
                    margin: const EdgeInsets.symmetric(horizontal: 6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: isSelected
                          ? Border.all(color: isDark ? Colors.blue : primaryColor, width: 3)
                          : null,
                      image: DecorationImage(
                        image: AssetImage(image),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(13),
                            gradient: LinearGradient(
                              colors: [
                                Colors.black.withValues(alpha: 0.75),
                                Colors.transparent
                              ],
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name,
                                style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                subtitle,
                                style: const TextStyle(color: Colors.white70, fontSize: 10),
                              ),
                            ],
                          ),
                        ),
                        if (isSelected)
                          Positioned(
                            top: 8,
                            right: 8,
                            child: Container(
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                color: isDark ? Colors.blue : primaryColor,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.check, color: Colors.white, size: 14),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),

          // 3. Bottom/Main Section: Filtered properties list
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
            child: ValueListenableBuilder<List<Property>>(
              valueListenable: PropertyManager.propertiesNotifier,
              builder: (context, properties, _) {
                final filtered = _getFilteredList(properties);
                return Text(
                  _searchQuery.isEmpty 
                      ? 'All Properties (${filtered.length})' 
                      : 'Properties in "${_searchController.text}" (${filtered.length})',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.grey[400] : Colors.grey[700],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),

          Expanded(
            child: ValueListenableBuilder<List<Property>>(
              valueListenable: PropertyManager.propertiesNotifier,
              builder: (context, properties, _) {
                final filtered = _getFilteredList(properties);

                if (filtered.isEmpty) {
                  return _buildEmptyState(isDark, accentColor);
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final prop = filtered[index];
                    return _buildPropertyListItem(prop, isDark, primaryColor, accentColor);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  List<Property> _getFilteredList(List<Property> properties) {
    if (_searchQuery.isEmpty) {
      return properties;
    }
    // Filter strictly by country/location/address name
    return properties.where((p) {
      return p.address.toLowerCase().contains(_searchQuery);
    }).toList();
  }

  Widget _buildEmptyState(bool isDark, Color accentColor) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.location_off_outlined,
              size: 72,
              color: isDark ? Colors.grey[700] : Colors.grey[300],
            ),
            const SizedBox(height: 16),
            Text(
              'No Properties Found',
              style: TextStyle(color: accentColor, fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              'We couldn\'t find any properties matching location "${_searchController.text}".',
              textAlign: TextAlign.center,
              style: TextStyle(color: isDark ? Colors.grey[500] : Colors.grey[400], fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPropertyListItem(Property property, bool isDark, Color primaryColor, Color accentColor) {
    final cardBg = isDark ? const Color(0xFF1E1E2E) : Colors.white;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => PropertyDetailScreen(property: property)),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isDark ? Colors.grey[800]! : Colors.grey[200]!),
          boxShadow: isDark
              ? []
              : [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
        ),
        child: Row(
          children: [
            // Left Image Block
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(left: Radius.circular(20)),
              child: property.imageUrl.startsWith('assets/')
                  ? Image.asset(
                      property.imageUrl,
                      width: 120,
                      height: 120,
                      fit: BoxFit.cover,
                    )
                  : Image.network(
                      property.imageUrl,
                      width: 120,
                      height: 120,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        width: 120,
                        height: 120,
                        color: isDark ? const Color(0xFF121214) : Colors.grey[100],
                        child: const Icon(Icons.broken_image),
                      ),
                    ),
            ),
            
            // Right Text Info Block
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: isDark ? Colors.blue.withValues(alpha: 0.15) : primaryColor.withValues(alpha: 0.07),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            property.category,
                            style: TextStyle(color: isDark ? Colors.blue[300] : primaryColor, fontSize: 10, fontWeight: FontWeight.bold),
                          ),
                        ),
                        // Favorite Icon
                        ValueListenableBuilder<List<Property>>(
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
                              child: Icon(
                                isFav ? Icons.favorite : Icons.favorite_border,
                                size: 18,
                                color: isFav ? Colors.red : Colors.grey[400],
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      property.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: accentColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      property.address,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey[500], fontSize: 12),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${property.price}/mo',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.blue[300] : primaryColor,
                          ),
                        ),
                        Row(
                          children: [
                            const Icon(Icons.star, color: Colors.amber, size: 12),
                            const SizedBox(width: 2),
                            Text(
                              property.rating,
                              style: TextStyle(color: accentColor, fontSize: 11, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
