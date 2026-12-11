import 'package:doctor_flutter/common/brand.dart';
import 'package:doctor_flutter/common/common_fun.dart';
import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/custom_ui.dart';
import 'package:doctor_flutter/common/top_bar_area.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/appointment/appointment_request.dart';
import 'package:doctor_flutter/screen/appointment_history_screen/appointment_history_screen_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/extention.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppointmentHistoryScreen extends StatelessWidget {
  const AppointmentHistoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AppointmentHistoryScreenController());
    return Scaffold(
      backgroundColor: ColorRes.background,
      body: Column(
        children: [
          TopBarArea(title: S.current.appointmentHistory),
          Expanded(
            child: GetBuilder(
              init: controller,
              builder: (_) {
                return controller.isLoading
                    ? CustomUi.loaderWidget()
                    : controller.appointmentData == null ||
                            controller.appointmentData!.isEmpty
                        ? CustomUi.noData(
                            message:
                                '${S.current.no} ${S.current.appointmentHistory}',
                            icon: Icons.history_rounded)
                        : ListView.builder(
                            controller: controller.scrollController,
                            itemCount: controller.appointmentData?.length ?? 0,
                            padding: EdgeInsets.only(
                                top: 16,
                                bottom:
                                    MediaQuery.paddingOf(context).bottom + 16),
                            itemBuilder: (context, index) {
                              AppointmentData? appointmentData =
                                  controller.appointmentData?[index];
                              final int? status = appointmentData?.status;
                              final Color statusColor = status == 0
                                  ? ColorRes.primary
                                  : status == 1
                                      ? ColorRes.mangoOrange
                                      : status == 2
                                          ? ColorRes.success
                                          : status == 3
                                              ? ColorRes.textSecondary
                                              : ColorRes.danger;
                              final String statusLabel = status == 0
                                  ? S.current.waitingForConfirmation
                                  : status == 1
                                      ? S.current.accepted
                                      : status == 2
                                          ? S.current.completed
                                          : status == 3
                                              ? S.current.declined
                                              : S.current.cancelled;
                              return FadeSlideIn(
                                delayMs: index.clamp(0, 8) * 40,
                                child: Container(
                                  margin:
                                      const EdgeInsets.fromLTRB(20, 0, 20, 12),
                                  decoration: StyleRes.card(radius: 20),
                                  clipBehavior: Clip.antiAlias,
                                  child: Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      onTap: () =>
                                          controller.onAppointmentCardTap(
                                              appointmentData),
                                      child: Padding(
                                        padding: const EdgeInsets.all(12),
                                        child: Row(
                                          children: [
                                            AppAvatar(
                                                name: appointmentData
                                                    ?.user?.fullname,
                                                image: appointmentData
                                                    ?.user?.profileImage,
                                                size: 60,
                                                radius: 19),
                                            const SizedBox(width: 14),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    appointmentData
                                                            ?.user?.fullname ??
                                                        S.current.unKnown,
                                                    maxLines: 1,
                                                    style: const TextStyle(
                                                        color: ColorRes.ink,
                                                        fontFamily:
                                                            FontRes.bold,
                                                        fontSize: 15.5,
                                                        overflow: TextOverflow
                                                            .ellipsis),
                                                  ),
                                                  const SizedBox(height: 3),
                                                  Text(
                                                    "${appointmentData?.user?.dob == null ? '0' : CommonFun.calculateAge(appointmentData?.user?.dob ?? '')} ${S.current.years} · ${appointmentData?.user?.gender == 1 ? S.current.male : S.current.feMale}",
                                                    maxLines: 1,
                                                    style: const TextStyle(
                                                        fontFamily:
                                                            FontRes.medium,
                                                        color: ColorRes
                                                            .textSecondary,
                                                        fontSize: 12.5,
                                                        overflow: TextOverflow
                                                            .ellipsis),
                                                  ),
                                                  const SizedBox(height: 2),
                                                  Text(
                                                    '${(appointmentData?.date ?? '').appointmentDate} ${(appointmentData?.time ?? '').appointmentTime}',
                                                    maxLines: 1,
                                                    style: const TextStyle(
                                                        fontFamily:
                                                            FontRes.medium,
                                                        color: ColorRes
                                                            .textSecondary,
                                                        fontSize: 12.5,
                                                        overflow: TextOverflow
                                                            .ellipsis),
                                                  ),
                                                  const SizedBox(height: 8),
                                                  AppStatusChip(
                                                      label: statusLabel,
                                                      color: statusColor),
                                                ],
                                              ),
                                            ),
                                            Icon(
                                              Directionality.of(context) ==
                                                      TextDirection.rtl
                                                  ? Icons.chevron_left_rounded
                                                  : Icons.chevron_right_rounded,
                                              color: ColorRes.textMuted,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
              },
            ),
          )
        ],
      ),
    );
  }
}
