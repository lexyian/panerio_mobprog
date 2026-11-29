
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constant.dart';
import '../widgets/notification.dart';

class NotificationData extends ChangeNotifier {
  final List<Map<String, dynamic>> _notifications = [
    {
      'name': 'Atari Bluu',
      'message': 'liked your recent post.',
      'date': '2 minutes ago',
      'image': 'assets/images/kari_icon.jpg',
      'read': false,
    },
    {
      'name': 'River Niccolo Silvestri',
      'message': 'commented on your photo.',
      'date': '15 minutes ago',
      'image': 'assets/images/win_icon.jpg',
      'read': false,
    },
    {
      'name': 'Erika Santos',
      'message': 'started following you.',
      'date': '1 hour ago',
      'image': null,
      'read': true,
    },
    {
      'name': 'Alex Rivera',
      'message': 'mentioned you in a comment.',
      'date': '3 hours ago',
      'image': null,
      'read': false,
    },
    {
      'name': 'Jamie Cruz',
      'message': 'shared a new post.',
      'date': 'Yesterday',
      'image': 'assets/images/icon.jpg',
      'read': true,
    },
    {
      'name': 'Morgan Lee',
      'message': 'sent you a friend request.',
      'date': 'Yesterday',
      'image': null,
      'read': false,
    },
    {
      'name': 'Taylor Smith',
      'message': 'liked your comment.',
      'date': 'November 26',
      'image': null,
      'read': true,
    },
  ];

  List<Map<String, dynamic>> get notifications => _notifications;

  int get unreadCount =>
      _notifications.where((item) => item['read'] == false).length;

  void markAllAsRead() {
    for (final notification in _notifications) {
      notification['read'] = true;
    }
    notifyListeners();
  }
}

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => NotificationData(),
      child: const NotificationList(),
    );
  }
}

class NotificationList extends StatelessWidget {
  const NotificationList({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<NotificationData>(
      builder: (context, data, child) {
        return Scaffold(
          backgroundColor: appBackground,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Recent Notifications',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: appTextColor,
                      ),
                    ),
                    TextButton(
                      onPressed: data.markAllAsRead,
                      child: const Text(
                        'Mark all as read',
                        style: TextStyle(color: fbPrimary),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  '${data.unreadCount} unread notifications',
                  style: const TextStyle(
                    color: appMutedColor,
                    fontSize: 13,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: ListView.separated(
                  itemCount: data.notifications.length,
                  separatorBuilder: (context, index) =>
                      const Divider(height: 1, color: Color(0xFFEAE6F2)),
                  itemBuilder: (context, index) {
                    final item = data.notifications[index];

                    return AppNotification(
                      name: item['name'],
                      message: item['message'],
                      date: item['date'],
                      profileImage: item['image'],
                      isRead: item['read'],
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
}
