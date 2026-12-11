import 'package:doctor_flutter/common/custom_ui.dart';
import 'package:doctor_flutter/common/top_bar_area.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/appointment/appointment_request.dart';
import 'package:doctor_flutter/screen/accept_reject_screen/accept_reject_screen.dart';
import 'package:doctor_flutter/screen/request_screen/widget/request_card.dart';
import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/extention.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/update_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PreviousAppointmentScreen extends StatelessWidget {
  final AppointmentData? appointmentData;

  const PreviousAppointmentScreen({Key? key, this.appointmentData})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorRes.background,
      body: Column(
        children: [
          TopBarArea(
            title: S.current.previousAppointments,
          ),
          UserCard(onViewTap: () {}, appointmentData: appointmentData),
          const SizedBox(
            height: 5,
          ),
          Expanded(
            child: appointmentData?.previousAppointments == null ||
                    appointmentData!.previousAppointments!.isEmpty
                ? CustomUi.noData(
                    message: S.current.noPreviousAppointment,
                    icon: Icons.history_rounded)
                : ListView.builder(
                    padding: EdgeInsets.only(
                        top: 4,
                        bottom: MediaQuery.paddingOf(context).bottom + 16),
                    itemCount:
                        appointmentData?.previousAppointments?.length ?? 0,
                    itemBuilder: (context, index) {
                      AppointmentData? data =
                          appointmentData?.previousAppointments?[index];
                      return Container(
                        margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                        decoration: SectionStyle.decoration,
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(20),
                            onTap: () {
                              Get.to(
                                () => const AcceptRejectScreen(),
                                arguments: data,
                              );
                            },
                            child: Padding(
                              padding:
                                  const EdgeInsets.fromLTRB(14, 12, 10, 12),
                              child: Row(
                                children: [
                                  const AppIconBadge(
                                      icon: Icons.event_note_rounded),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          data?.appointmentNumber ?? '',
                                          style: const TextStyle(
                                            fontFamily: FontRes.bold,
                                            fontSize: 15,
                                            color: ColorRes.ink,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          (data?.createdAt ?? createdDate)
                                              .dateParse(ddMmmYyyyEeeHhMmA),
                                          style: const TextStyle(
                                            fontSize: 13,
                                            color: ColorRes.textSecondary,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Icon(Icons.chevron_right_rounded,
                                      color: ColorRes.textMuted),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          )
        ],
      ),
    );
  }
}
