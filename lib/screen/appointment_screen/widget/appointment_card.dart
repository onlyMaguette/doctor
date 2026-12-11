import 'package:doctor_flutter/common/brand.dart';
import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/common_fun.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/appointment/appointment_request.dart';
import 'package:doctor_flutter/screen/accept_reject_screen/accept_reject_screen.dart';
import 'package:doctor_flutter/screen/appointment_screen/appointment_screen_controller.dart';
import 'package:doctor_flutter/screen/appointment_screen/widget/appointment_shimmer.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class AppointmentCard extends StatelessWidget {
  final AppointmentScreenController controller;

  const AppointmentCard({Key? key, required this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: controller.isLoading
            ? const AppointmentShimmer()
            : controller.filterAppointment == null ||
                    controller.filterAppointment!.isEmpty
                ? SingleChildScrollView(
                    child: AppEmptyState(
                      message: S.current.noData,
                      icon: Icons.event_available_rounded,
                    ),
                  )
                : ListView.builder(
                    itemCount: controller.filterAppointment?.length ?? 0,
                    padding: const EdgeInsets.only(top: 2, bottom: 96),
                    itemBuilder: (context, index) {
                      AppointmentData? appointmentData =
                          controller.filterAppointment?[index];
                      return FadeSlideIn(
                        delayMs: (index.clamp(0, 6)) * 50,
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          decoration: StyleRes.card(radius: 20),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(20),
                              onTap: () {
                                CommonFun.doctorBanned(() {
                                  Get.to(() => const AcceptRejectScreen(),
                                      arguments: appointmentData);
                                });
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Row(
                                  children: [
                                    AppAvatar(
                                        name: appointmentData?.user?.fullname,
                                        image:
                                            appointmentData?.user?.profileImage,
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
                                            appointmentData?.user?.fullname ??
                                                S.current.unKnown,
                                            style: const TextStyle(
                                                color: ColorRes.ink,
                                                fontFamily: FontRes.bold,
                                                fontSize: 16,
                                                overflow:
                                                    TextOverflow.ellipsis),
                                            maxLines: 1,
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            "${appointmentData?.user?.dob == null ? '0' : CommonFun.calculateAge(appointmentData?.user?.dob ?? '2001-01-02')} ${S.current.years} · ${appointmentData?.user?.gender == 1 ? S.current.male : S.current.feMale}",
                                            maxLines: 1,
                                            style: const TextStyle(
                                                fontFamily: FontRes.medium,
                                                color: ColorRes.textSecondary,
                                                fontSize: 13,
                                                overflow:
                                                    TextOverflow.ellipsis),
                                          ),
                                          const SizedBox(height: 8),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 9, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: ColorRes.primarySoft,
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                const Icon(
                                                    Icons.schedule_rounded,
                                                    size: 13,
                                                    color: ColorRes.primary),
                                                const SizedBox(width: 5),
                                                Text(
                                                  CommonFun
                                                      .convert24HoursInto12Hours(
                                                          appointmentData
                                                              ?.time),
                                                  maxLines: 1,
                                                  style: const TextStyle(
                                                      color: ColorRes.primary,
                                                      fontFamily: FontRes.bold,
                                                      fontSize: 12),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Tooltip(
                                      message: S.current.callNow,
                                      child: Material(
                                        color: ColorRes.successSoft,
                                        shape: const CircleBorder(),
                                        child: InkWell(
                                          customBorder: const CircleBorder(),
                                          onTap: () {
                                            CommonFun.doctorBanned(() {
                                              launchUrl(Uri.parse(
                                                  'tel:${appointmentData?.user?.identity}'));
                                            });
                                          },
                                          child: const SizedBox(
                                            height: 44,
                                            width: 44,
                                            child: Icon(Icons.call_rounded,
                                                color: ColorRes.success,
                                                size: 21),
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}
