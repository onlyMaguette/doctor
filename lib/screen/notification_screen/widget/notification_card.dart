import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/model/notification/notification.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';

class NotificationCard extends StatelessWidget {
  final NotificationData? data;

  const NotificationCard({Key? key, this.data}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: StyleRes.card(radius: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppIconBadge(
              icon: Icons.notifications_active_rounded, size: 42),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data?.title ?? '',
                  style: const TextStyle(
                      fontFamily: FontRes.bold,
                      fontSize: 14.5,
                      color: ColorRes.ink,
                      height: 1.3),
                ),
                const SizedBox(height: 5),
                Text(
                  data?.description ?? '',
                  style: const TextStyle(
                      fontFamily: FontRes.regular,
                      fontSize: 13,
                      color: ColorRes.textSecondary,
                      height: 1.45),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
