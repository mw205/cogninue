import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/features/parent/notifications/presentation/views/widgets/notification_list.dart';
import 'package:flutter/material.dart';

class NotificationsTabs extends StatelessWidget {
  const NotificationsTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          TabBar(
            indicatorColor: Colors.black,
            tabs: [
              Tab(
                child: Text(
                  "General",
                  style: AppTextStyles.kBlack15FontW600,
                ),
              ),
              Tab(
                child: Text(
                  "Recommended",
                  style: AppTextStyles.kBlack15FontW600,
                ),
              ),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                NotificationList(),
                NotificationList(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
