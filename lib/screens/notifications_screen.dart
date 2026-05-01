import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock notifications for demonstration
    final List<Map<String, String>> notifications = [
      {
        'title': 'Claim Approved',
        'body': 'Your claim for "Doctor consultation" has been approved.',
        'time': '2 hours ago',
        'type': 'success',
      },
      {
        'title': 'New Document Required',
        'body': 'Please upload a clearer copy of your prescription for claim #1234.',
        'time': '1 day ago',
        'type': 'warning',
      },
      {
        'title': 'System Update',
        'body': 'SmartHealth will be undergoing maintenance tonight at 11 PM.',
        'time': '2 days ago',
        'type': 'info',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: notifications.isEmpty
          ? const Center(child: Text('No notifications yet.'))
          : ListView.separated(
              itemCount: notifications.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final notification = notifications[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: _getBgColor(notification['type']!),
                    child: Icon(_getIcon(notification['type']!), color: Colors.white),
                  ),
                  title: Text(notification['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text(notification['body']!),
                      const SizedBox(height: 4),
                      Text(notification['time']!, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                  isThreeLine: true,
                  onTap: () {
                    // Show notification details
                  },
                );
              },
            ),
    );
  }

  Color _getBgColor(String type) {
    switch (type) {
      case 'success':
        return Colors.green;
      case 'warning':
        return Colors.orange;
      case 'info':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  IconData _getIcon(String type) {
    switch (type) {
      case 'success':
        return Icons.check;
      case 'warning':
        return Icons.warning;
      case 'info':
        return Icons.info_outline;
      default:
        return Icons.notifications;
    }
  }
}
