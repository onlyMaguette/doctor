import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/custom_ui.dart';
import 'package:doctor_flutter/common/top_bar_tab.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/appointment/appointment_request.dart';
import 'package:doctor_flutter/screen/request_screen/request_screen_controller.dart';
import 'package:doctor_flutter/screen/request_screen/widget/request_card.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RequestScreen extends StatelessWidget {
  const RequestScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = RequestScreenController();
    return ColoredBox(
      color: ColorRes.white,
      child: Column(
        children: [
          TopBarTab(title: S.current.requests),
          Expanded(
            child: GetBuilder(
              init: controller,
              builder: (context) {
                return controller.isLoading
                    ? CustomUi.loaderWidget()
                    : controller.appointment.isEmpty
                        ? CustomUi.noDataImage(
                            message: S.current.noRequestData,
                            icon: Icons.mark_email_unread_rounded)
                        : ListView.builder(
                            controller: controller.requestController,
                            itemCount: controller.appointment.length,
                            padding: const EdgeInsets.only(top: 4, bottom: 24),
                            itemBuilder: (context, index) {
                              AppointmentData? data =
                                  controller.appointment[index];
                              return GestureDetector(
                                onTap: () {
                                  controller.onViewTap(data);
                                },
                                child: FadeSlideIn(
                                  delayMs: index.clamp(0, 6) * 50,
                                  child: UserCard(
                                    isViewVisible: true,
                                    appointmentData: data,
                                    onViewTap: () => controller.onViewTap(data),
                                  ),
                                ),
                              );
                            },
                          );
              },
            ),
          ),
        ],
      ),
    );
  }
}
