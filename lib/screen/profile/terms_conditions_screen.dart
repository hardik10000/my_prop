import 'package:flutter/material.dart';

class TermsConditionsScreen extends StatelessWidget {
  const TermsConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = const Color(0xFF0F2F64);
    final accentColor = isDark ? Colors.white : primaryColor;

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
          'Terms & Conditions',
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Last updated: June 2026',
              style: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 24),
            _buildSectionTitle(context, '1. Acceptance of Terms'),
            _buildSectionText(context, 'By accessing and using this application, you accept and agree to be bound by the terms and provision of this agreement. In addition, when using this application\'s particular services, you shall be subject to any posted guidelines or rules applicable to such services.'),
            const SizedBox(height: 16),
            _buildSectionTitle(context, '2. User Registration'),
            _buildSectionText(context, 'You may be required to register with the site. You agree to keep your password confidential and will be responsible for all use of your account and password. We reserve the right to remove, reclaim, or change a username you select if we determine, in our sole discretion, that such username is inappropriate.'),
            const SizedBox(height: 16),
            _buildSectionTitle(context, '3. Property Listings'),
            _buildSectionText(context, 'All property listings and information provided are for general informational purposes only. We do not guarantee the accuracy, completeness, or usefulness of this information. Any reliance you place on such information is strictly at your own risk.'),
            const SizedBox(height: 16),
            _buildSectionTitle(context, '4. Prohibited Activities'),
            _buildSectionText(context, 'You may not access or use the application for any purpose other than that for which we make the application available. The application may not be used in connection with any commercial endeavors except those that are specifically endorsed or approved by us.'),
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

    return Text(
      title,
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: accentColor,
      ),
    );
  }

  Widget _buildSectionText(BuildContext context, String text) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 15,
          color: isDark ? Colors.grey[300] : Colors.grey[700],
          height: 1.5,
        ),
      ),
    );
  }
}
