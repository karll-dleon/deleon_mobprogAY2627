import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../models/notification_item.dart';
import '../widgets/custom_info.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: kSampleNotifications.length,
      itemBuilder: (BuildContext context, int index) {
        final NotificationItem item = kSampleNotifications[index];

        return Row(
          children: [
            Expanded(
              child: CustomInformation(
                name: item.name,
                post: item.post,
                description: item.description,
                imageUrl: item.imageUrl,
                icon: const Icon(Icons.person, color: APP_PRIMARY),
              ),
            ),
            if (item.isUnread)
              Padding(
                padding: EdgeInsets.only(right: 14.w),
                child: Icon(
                  Icons.circle,
                  size: 10.sp,
                  color: APP_PRIMARY,
                ),
              ),
          ],
        );
      },
    );
  }
}