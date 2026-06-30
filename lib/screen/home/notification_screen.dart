import 'package:flutter/material.dart';

class NotificationModel {
  final String id;
  final String title;
  final String body;
  final String time;
  final IconData icon;
  final Color iconColor;
  bool isRead;

  NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    required this.time,
    required this.icon,
    required this.iconColor,
    this.isRead = false,
  });
}

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<NotificationModel> _notifications = [
    NotificationModel(
      id: '1',
      title: 'Price Drop Alert! 📉',
      body: 'The price of "Oceanview Villa" has dropped by \$15,000! View updated listing details.',
      time: '2 mins ago',
      icon: Icons.trending_down_rounded,
      iconColor: Colors.red,
    ),
    NotificationModel(
      id: '2',
      title: 'Viewing Scheduled 📅',
      body: 'Your appointment to view "Modern Family Home" is confirmed for tomorrow at 10:30 AM.',
      time: '1 hour ago',
      icon: Icons.calendar_today_rounded,
      iconColor: Colors.blue,
    ),
    NotificationModel(
      id: '3',
      title: 'New Message from Agent 💬',
      body: 'Agent John Doe sent a reply to your inquiry regarding security features.',
      time: '3 hours ago',
      icon: Icons.chat_bubble_outline_rounded,
      iconColor: Colors.green,
    ),
    NotificationModel(
      id: '4',
      title: 'New Properties Listed! ✨',
      body: '5 new villas matching your search tags were just listed in your preferred neighborhood.',
      time: 'Yesterday',
      icon: Icons.home_work_outlined,
      iconColor: Colors.amber,
    ),
    NotificationModel(
      id: '5',
      title: 'Profile Updated Successfully 👤',
      body: 'Your contact details and verification status have been synced.',
      time: '2 days ago',
      icon: Icons.person_outline_rounded,
      iconColor: Colors.purple,
      isRead: true,
    ),
  ];

  void _markAllAsRead() {
    setState(() {
      for (var notification in _notifications) {
        notification.isRead = true;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('All notifications marked as read'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _clearAll() {
    setState(() {
      _notifications.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('All notifications cleared'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = const Color(0xFF0F2F64);
    final accentColor = isDark ? Colors.white : primaryColor;
    final cardBg = isDark ? const Color(0xFF1E1E2E) : Colors.white;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121214) : Colors.grey[50],
      appBar: AppBar(
        backgroundColor: isDark ? const Color(0xFF121214) : Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: accentColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Notifications',
          style: TextStyle(
            color: accentColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: _notifications.isNotEmpty
            ? [
                PopupMenuButton<String>(
                  icon: Icon(Icons.more_vert, color: accentColor),
                  onSelected: (value) {
                    if (value == 'read') {
                      _markAllAsRead();
                    } else if (value == 'clear') {
                      _clearAll();
                    }
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'read',
                      child: Row(
                        children: [
                          Icon(Icons.done_all, size: 20, color: isDark ? Colors.white70 : Colors.black87),
                          const SizedBox(width: 10),
                          const Text('Mark all as read'),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: 'clear',
                      child: Row(
                        children: [
                          const Icon(Icons.delete_outline, size: 20, color: Colors.red),
                          const SizedBox(width: 10),
                          const Text('Clear all', style: TextStyle(color: Colors.red)),
                        ],
                      ),
                    ),
                  ],
                ),
              ]
            : null,
      ),
      body: _notifications.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.notifications_off_outlined,
                    size: 100,
                    color: isDark ? Colors.grey[800] : Colors.grey[300],
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'No Notifications yet!',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: accentColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'We will notify you when something important arrives.',
                    style: TextStyle(
                      fontSize: 14,
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 12),
              itemCount: _notifications.length,
              itemBuilder: (context, index) {
                final notification = _notifications[index];
                final tileBg = notification.isRead
                    ? cardBg
                    : (isDark ? const Color(0xFF242436) : const Color(0xFFEAF2FF));

                return Dismissible(
                  key: Key(notification.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 24.0),
                    child: const Icon(Icons.delete_outline, color: Colors.white, size: 28),
                  ),
                  onDismissed: (direction) {
                    setState(() {
                      _notifications.removeAt(index);
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Notification removed'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        notification.isRead = true;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: tileBg,
                        borderRadius: BorderRadius.circular(20),
                        border: isDark ? Border.all(color: Colors.grey[800]!, width: 1) : null,
                        boxShadow: isDark
                            ? []
                            : [
                                BoxShadow(
                                  color: Colors.grey.withValues(alpha: 0.04),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: notification.iconColor.withValues(alpha: 0.12),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              notification.icon,
                              color: notification.iconColor,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        notification.title,
                                        style: TextStyle(
                                          fontWeight: notification.isRead ? FontWeight.w600 : FontWeight.bold,
                                          fontSize: 15,
                                          color: accentColor,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      notification.time,
                                      style: TextStyle(
                                        color: isDark ? Colors.grey[400] : Colors.grey[500],
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  notification.body,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: isDark ? Colors.grey[300] : Colors.grey[700],
                                    height: 1.4,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
