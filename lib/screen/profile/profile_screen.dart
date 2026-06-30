import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:property_selling/screen/profile/about_us_screen.dart';
import 'package:property_selling/screen/profile/contact_us_screen.dart';
import 'package:property_selling/screen/profile/privacy_policy_screen.dart';
import 'package:property_selling/screen/profile/terms_conditions_screen.dart';
import 'package:property_selling/screen/profile/edit_profile_screen.dart';
import 'package:property_selling/screen/profile/change_password_screen.dart';
import 'package:property_selling/screen/profile/rate_app_screen.dart';
import 'package:property_selling/screen/profile/recently_viewed_screen.dart';
import 'package:property_selling/screen/profile/property_inquiry_screen.dart';
import 'package:property_selling/models/user.dart';
import 'package:property_selling/utils/user_manager.dart';
import 'package:property_selling/utils/theme_manager.dart';
import 'package:property_selling/utils/language_manager.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _showLanguageSelector(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = const Color(0xFF0F2F64);
    final accentColor = isDark ? Colors.white : primaryColor;
    final bottomSheetBg = isDark ? const Color(0xFF1E1E2E) : Colors.white;

    final List<Map<String, String>> languages = [
      {'name': 'English', 'flag': '🇺🇸', 'nativeName': 'English'},
      {'name': 'Hindi', 'flag': '🇮🇳', 'nativeName': 'हिन्दी'},
      {'name': 'Arabic', 'flag': '🇦🇪', 'nativeName': 'العربية'},
      {'name': 'Spanish', 'flag': '🇪🇸', 'nativeName': 'Español'},
      {'name': 'French', 'flag': '🇫🇷', 'nativeName': 'Français'},
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: bottomSheetBg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return ValueListenableBuilder<String>(
          valueListenable: LanguageManager.currentLanguageNotifier,
          builder: (context, currentLang, _) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Select Language',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: accentColor,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: isDark ? Colors.grey[800] : Colors.grey[100],
                              shape: BoxShape.circle,
                            ),
                            child: Icon(Icons.close, size: 18, color: accentColor),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Flexible(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: languages.length,
                      itemBuilder: (context, index) {
                        final lang = languages[index];
                        final name = lang['name']!;
                        final isSelected = currentLang == name;

                        return InkWell(
                          onTap: () {
                            LanguageManager.setLanguage(name);
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Language updated to $name (${lang['nativeName']})'),
                                duration: const Duration(seconds: 1),
                                behavior: SnackBarBehavior.floating,
                                backgroundColor: isDark ? Colors.blue : const Color(0xFF0F2F64),
                              ),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                            child: Row(
                              children: [
                                Text(
                                  lang['flag']!,
                                  style: const TextStyle(fontSize: 24),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        name,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                          color: accentColor,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        lang['nativeName']!,
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: isDark ? Colors.grey[400] : Colors.grey[600],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (isSelected)
                                  Icon(
                                    Icons.check_circle_rounded,
                                    color: isDark ? Colors.blue : primaryColor,
                                    size: 24,
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showShareAppSheet(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = const Color(0xFF0F2F64);
    final accentColor = isDark ? Colors.white : primaryColor;
    final bottomSheetBg = isDark ? const Color(0xFF1E1E2E) : Colors.white;

    final List<Map<String, dynamic>> shareOptions = [
      {'name': 'WhatsApp', 'icon': Icons.chat_bubble_outline, 'color': Colors.green},
      {'name': 'Facebook', 'icon': Icons.facebook, 'color': const Color(0xFF1877F2)},
      {'name': 'Twitter / X', 'icon': Icons.alternate_email, 'color': isDark ? Colors.white : Colors.black},
      {'name': 'Email', 'icon': Icons.email_outlined, 'color': Colors.red},
      {'name': 'Copy Link', 'icon': Icons.copy_rounded, 'color': Colors.grey[600]},
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: bottomSheetBg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Share App via',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: accentColor,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: isDark ? Colors.grey[800] : Colors.grey[100],
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.close, size: 18, color: accentColor),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              SizedBox(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: shareOptions.length,
                  itemBuilder: (context, index) {
                    final option = shareOptions[index];
                    return GestureDetector(
                      onTap: () async {
                        Navigator.pop(context);
                        const appLink = 'https://myprop.page.link/download';
                        
                        if (option['name'] == 'Copy Link') {
                          await Clipboard.setData(const ClipboardData(text: appLink));
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text('App link copied to Clipboard!'),
                              behavior: SnackBarBehavior.floating,
                              backgroundColor: isDark ? Colors.blue : const Color(0xFF0F2F64),
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Sharing via ${option['name']}...'),
                              behavior: SnackBarBehavior.floating,
                              backgroundColor: isDark ? Colors.blue : const Color(0xFF0F2F64),
                            ),
                          );
                        }
                      },
                      child: Container(
                        width: 80,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: (option['color'] as Color).withValues(alpha: 0.1),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                option['icon'] as IconData,
                                color: option['color'] as Color,
                                size: 28,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              option['name'] as String,
                              style: TextStyle(
                                fontSize: 12,
                                color: isDark ? Colors.grey[300] : Colors.grey[800],
                                fontWeight: FontWeight.w500,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = const Color(0xFF0F2F64);
    final accentColor = isDark ? Colors.white : primaryColor;

    return ValueListenableBuilder<UserModel?>(
      valueListenable: UserManager.currentUserNotifier,
      builder: (context, user, _) {
        final hasUser = user != null;
        
        return Scaffold(
          backgroundColor: isDark ? const Color(0xFF121214) : Colors.grey[50],
          appBar: AppBar(
            backgroundColor: isDark ? const Color(0xFF121214) : Colors.white,
            elevation: 0,
            title: Text(
              'Profile',
              style: TextStyle(
                color: accentColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            centerTitle: true,
            automaticallyImplyLeading: false,
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                // Profile Header
                _buildProfileHeader(context, user),
                const SizedBox(height: 20),
                
                // Personal Details Section
                if (hasUser)
                  _buildSectionHeader(
                    context,
                    'Personal Details',
                    onActionTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => EditProfileScreen(user: user),
                        ),
                      );
                    },
                    actionText: 'Edit',
                  )
                else
                  _buildSectionHeader(context, 'Personal Details'),
                _buildPersonalDetails(context, user),
                const SizedBox(height: 24),

                // Property Activities
                _buildSectionHeader(context, 'Property Activities'),
                _buildOptionTile(context, Icons.history, 'Recently Viewed Properties', onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const RecentlyViewedScreen()),
                  );
                }),
                _buildOptionTile(context, Icons.question_answer_outlined, 'Property Inquiry History', onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const PropertyInquiryScreen()),
                  );
                }),
                const SizedBox(height: 24),

                // App Settings
                _buildSectionHeader(context, 'App Settings'),
                _buildOptionTile(
                  context,
                  Icons.lock_outline,
                  'Change Password',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ChangePasswordScreen()),
                    );
                  },
                ),
                ValueListenableBuilder<String>(
                  valueListenable: LanguageManager.currentLanguageNotifier,
                  builder: (context, lang, _) {
                    return _buildOptionTile(
                      context,
                      Icons.language,
                      'Language Selection',
                      subtitle: lang,
                      onTap: () => _showLanguageSelector(context),
                    );
                  },
                ),
                _buildOptionTile(context, Icons.dark_mode_outlined, 'Dark Mode', hasSwitch: true),
                const SizedBox(height: 24),

                // Support & Info
                _buildSectionHeader(context, 'Support & Info'),
                _buildOptionTile(context, Icons.contact_support_outlined, 'Contact Us', onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const ContactUsScreen()));
                }),
                _buildOptionTile(context, Icons.info_outline, 'About Us', onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const AboutUsScreen()));
                }),
                _buildOptionTile(context, Icons.privacy_tip_outlined, 'Privacy Policy', onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const PrivacyPolicyScreen()));
                }),
                _buildOptionTile(context, Icons.description_outlined, 'Terms & Conditions', onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const TermsConditionsScreen()));
                }),
                _buildOptionTile(context, Icons.share_outlined, 'Share App', onTap: () {
                  _showShareAppSheet(context);
                }),
                _buildOptionTile(context, Icons.star_outline, 'Rate App', onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const RateAppScreen()));
                }),
                const SizedBox(height: 24),      
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildProfileHeader(BuildContext context, UserModel? user) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = const Color(0xFF0F2F64);
    final accentColor = isDark ? Colors.white : primaryColor;
    final hasUser = user != null;
    
    return Center(
      child: Column(
        children: [
          GestureDetector(
            onTap: () async {
              final picker = ImagePicker();
              final scaffoldMessenger = ScaffoldMessenger.of(context);
              try {
                final XFile? image = await picker.pickImage(
                  source: ImageSource.gallery,
                  imageQuality: 80,
                );
                if (image != null) {
                  final updatedUser = UserModel(
                    name: user?.name ?? 'Guest User',
                    email: user?.email ?? 'guest@example.com',
                    phone: user?.phone ?? '',
                    address: user?.address ?? '',
                    city: user?.city ?? '',
                    state: user?.state ?? '',
                    pincode: user?.pincode ?? '',
                    profileImage: image.path,
                  );
                  UserManager.login(updatedUser);
                }
              } catch (e) {
                scaffoldMessenger.showSnackBar(
                  SnackBar(content: Text('Error picking image: $e')),
                );
              }
            },
            child: Stack(
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isDark ? const Color(0xFF1E1E2E) : Colors.grey[100],
                    border: Border.all(color: isDark ? Colors.blue : primaryColor, width: 2),
                    image: (hasUser && user.profileImage != null && user.profileImage!.isNotEmpty)
                        ? DecorationImage(
                            image: _getAvatarImageProvider(user.profileImage),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: (!hasUser || user.profileImage == null || user.profileImage!.isEmpty)
                      ? Icon(
                          Icons.person_rounded,
                          size: 50,
                          color: isDark ? Colors.grey[500] : primaryColor.withValues(alpha: 0.5),
                        )
                      : null,
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.blue : primaryColor,
                      shape: BoxShape.circle,
                      border: Border.all(color: isDark ? const Color(0xFF121214) : Colors.white, width: 2),
                    ),
                    child: const Icon(
                      Icons.camera_alt_rounded,
                      size: 14,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            hasUser ? user.name : 'Guest User',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: accentColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            hasUser ? user.phone : 'No Phone Number',
            style: TextStyle(
              fontSize: 14,
              color: isDark ? Colors.grey[400] : Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalDetails(BuildContext context, UserModel? user) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final hasUser = user != null;
    final cardBg = isDark ? const Color(0xFF1E1E2E) : Colors.white;
    final dividerColor = isDark ? Colors.grey[800]! : Colors.grey[200]!;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
        boxShadow: isDark
            ? []
            : [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
        border: isDark ? Border.all(color: Colors.grey[800]!, width: 1) : null,
      ),
      child: Column(
        children: [
          _buildDetailRow(context, 'Email', hasUser ? user.email : 'N/A'),
          Divider(height: 20, color: dividerColor),
          _buildDetailRow(context, 'Address', hasUser ? user.address : 'N/A'),
          Divider(height: 20, color: dividerColor),
          _buildDetailRow(context, 'City', hasUser ? user.city : 'N/A'),
          Divider(height: 20, color: dividerColor),
          _buildDetailRow(context, 'State', hasUser ? user.state : 'N/A'),
          Divider(height: 20, color: dividerColor),
          _buildDetailRow(context, 'Pincode', hasUser ? user.pincode : 'N/A'),
        ],
      ),
    );
  }

  Widget _buildDetailRow(BuildContext context, String label, String value) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = const Color(0xFF0F2F64);
    final accentColor = isDark ? Colors.white : primaryColor;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey[600], fontSize: 14),
        ),
        Text(
          value,
          style: TextStyle(
            color: accentColor,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title, {VoidCallback? onActionTap, String? actionText}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = const Color(0xFF0F2F64);
    final accentColor = isDark ? Colors.white : primaryColor;

    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 12, top: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: accentColor,
            ),
          ),
          if (onActionTap != null && actionText != null)
            GestureDetector(
              onTap: onActionTap,
              child: Text(
                actionText,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.blue : primaryColor,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildOptionTile(
    BuildContext context,
    IconData icon,
    String title, {
    String? subtitle,
    bool isDestructive = false,
    bool hasSwitch = false,
    VoidCallback? onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = const Color(0xFF0F2F64);
    final accentColor = isDark ? Colors.white : primaryColor;
    final cardBg = isDark ? const Color(0xFF1E1E2E) : Colors.white;
    final iconColor = isDestructive ? Colors.red : (isDark ? Colors.grey[350]! : primaryColor);
    final textColor = isDestructive ? Colors.red : accentColor;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(left: 20, right: 20, bottom: 12),
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: hasSwitch ? 6 : 16),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(16),
          boxShadow: isDark
              ? []
              : [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
          border: isDark ? Border.all(color: Colors.grey[800]!, width: 1) : null,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: iconColor,
              size: 24,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark ? Colors.grey[400] : Colors.grey[600],
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (hasSwitch)
              ValueListenableBuilder<ThemeMode>(
                valueListenable: ThemeManager.themeModeNotifier,
                builder: (context, themeMode, _) {
                  return Switch(
                    value: themeMode == ThemeMode.dark,
                    onChanged: (val) {
                      ThemeManager.toggleTheme(val);
                    },
                    activeColor: Colors.blue,
                  );
                },
              )
            else
              Icon(
                Icons.arrow_forward_ios,
                color: isDark ? Colors.grey[600] : Colors.grey[400],
                size: 16,
              ),
          ],
        ),
      ),
    );
  }

  ImageProvider _getAvatarImageProvider(String? path) {
    if (path == null || path.isEmpty) {
      return const NetworkImage(
        'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?auto=format&fit=crop&w=200&q=80',
      );
    }
    if (path.startsWith('http://') || path.startsWith('https://')) {
      return NetworkImage(path);
    }
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    }
    return FileImage(File(path));
  }
}
