import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/custom_ui.dart';
import 'package:doctor_flutter/common/top_bar_tab.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/screen/notification_screen/notification_screen_controller.dart';
import 'package:doctor_flutter/screen/notification_screen/widget/notification_card.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NotificationScreenController());
    return ColoredBox(
      color: ColorRes.white,
      child: Column(
        children: [
          TopBarTab(title: S.current.notifications),
          Expanded(
            child: GetBuilder(
              init: controller,
              builder: (context) {
                return controller.isLoading
                    ? CustomUi.loaderWidget()
                    : controller.notifications == null ||
                            controller.notifications!.isEmpty
                        ? CustomUi.noDataImage(
                            message: S.current.noData,
                            icon: Icons.notifications_rounded)
                        : ListView.builder(
                            controller: controller.notificationController,
                            itemCount: controller.notifications?.length,
                            padding: const EdgeInsets.only(top: 4, bottom: 24),
                            itemBuilder: (context, index) => FadeSlideIn(
                                delayMs: index.clamp(0, 8) * 40,
                                child: NotificationCard(
                                    data: controller.notifications?[index])),
                          );
              },
            ),
          )
        ],
      ),
    );
  }
}
