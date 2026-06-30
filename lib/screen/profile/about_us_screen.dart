import 'package:flutter/material.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = const Color(0xFF0F2F64);
    final accentColor = isDark ? Colors.white : primaryColor;
    final iconWrapperBg = isDark ? Colors.blue.withValues(alpha: 0.15) : Colors.blue[50];
    final iconColor = isDark ? Colors.blue[300] : primaryColor;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121214) : Colors.white,
      appBar: AppBar(
        backgroundColor: isDark ? const Color(0xFF121214) : Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: accentColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'About Us',
          style: TextStyle(
            color: accentColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: iconWrapperBg,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.home_work,
                size: 60,
                color: iconColor,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Property Selling App',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: accentColor,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Version 1.0.0',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 32),
            _buildSectionTitle(context, 'Our Mission'),
            _buildSectionText(context, 'Our mission is to simplify the real estate experience by providing an intuitive, transparent, and seamless platform for buying, selling, and renting properties. We aim to connect people with their dream homes and ideal workspaces effortlessly.'),
            const SizedBox(height: 24),
            _buildSectionTitle(context, 'Why Choose Us?'),
            _buildSectionText(context, '• Wide range of verified properties\n• Easy and secure transactions\n• Dedicated customer support\n• Transparent pricing without hidden fees\n• Advanced search and filtering tools'),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = const Color(0xFF0F2F64);
    final accentColor = isDark ? Colors.white : primaryColor;

    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: accentColor,
        ),
      ),
    );
  }

  Widget _buildSectionText(BuildContext context, String text) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(top: 8.0),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 15,
            color: isDark ? Colors.grey[300] : Colors.grey[700],
            height: 1.5,
          ),
        ),
      ),
    );
  }
}
