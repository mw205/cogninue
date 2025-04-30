import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationTile extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String subtitle;
  final String timeAgo;
  final int badgeCount;

  const NotificationTile({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    required this.timeAgo,
    required this.badgeCount,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: ListTile(
        leading: badges.Badge(
          showBadge: badgeCount > 0,
          badgeContent: Text(
            '$badgeCount',
            style: AppTextStyles.kWhite10FontW700, // AppT
          ),
          position: badges.BadgePosition.topEnd(top: -5, end: -5),
          badgeStyle: badges.BadgeStyle(
            badgeColor: ColorName.error,
          ),
          child: CircleAvatar(
            radius: 26.r,
            backgroundColor: ColorName.black,
            child: CircleAvatar(
              backgroundImage: NetworkImage(imageUrl),
              radius: 23.r,
            ),
          ),
        ),
        title: Text(
          title,
          style: AppTextStyles.kBlack14FontW600,
        ),
        subtitle: Text(subtitle, style: AppTextStyles.kBlack10FontW200),
        trailing: Text(timeAgo, style: AppTextStyles.kDarkGrey12FontW500),
      ),
    );
  }
}
