import 'package:cogninue/features/parent/notifications/presentation/views/widgets/notification_tile.dart';
import 'package:flutter/material.dart';

class NotificationList extends StatelessWidget {
  const NotificationList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 5,
      padding: EdgeInsets.symmetric(vertical: 8),
      itemBuilder: (context, index) {
        return NotificationTile(
          badgeCount: 1,
          imageUrl: 'https://via.placeholder.com/150',
          title: 'SALE IS LIVE',
          subtitle: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
          timeAgo: '2m ago',
        );
      },
    );
  }
}
