import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/custom_ui.dart';
import 'package:doctor_flutter/common/safe_area_res.dart';
import 'package:doctor_flutter/common/text_button_custom.dart';
import 'package:doctor_flutter/common/top_bar_area.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/appointment/appointment_request.dart';
import 'package:doctor_flutter/screen/accept_reject_screen/accept_reject_screen_controller.dart';
import 'package:doctor_flutter/screen/accept_reject_screen/widget/appointment_detail_card.dart';
import 'package:doctor_flutter/screen/accept_reject_screen/widget/attachment_card.dart';
import 'package:doctor_flutter/screen/accept_reject_screen/widget/previous_appointment.dart';
import 'package:doctor_flutter/screen/accept_reject_screen/widget/problem_card.dart';
import 'package:doctor_flutter/screen/request_screen/widget/request_card.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

class AcceptRejectScreen extends StatelessWidget {
  const AcceptRejectScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = AcceptRejectScreenController();
    return Scaffold(
      backgroundColor: ColorRes.background,
      body: GetBuilder(
        init: controller,
        tag: (Get.arguments ?? controller.appointmentData)?.appointmentNumber ??
            '',
        builder: (_) {
          AppointmentData? aData = Get.arguments ?? controller.appointmentData;
          return Column(
            children: [
              TopBarArea(title: aData?.appointmentNumber ?? ''),
              Expanded(
                child: controller.isLoading
                    ? CustomUi.loaderWidget()
                    : controller.appointmentData == null
                        ? AppEmptyState(message: S.current.noData)
                        : SingleChildScrollView(
                            padding: EdgeInsets.only(
                                top: 8,
                                bottom: controller.appointmentData?.status == 0
                                    ? 16
                                    : MediaQuery.paddingOf(context).bottom +
                                        16),
                            child: FadeSlideIn(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  UserCard(
                                      appointmentData: aData, onViewTap: () {}),
                                  const SizedBox(height: 6),
                                  AppointmentDetailCard(
                                    data: aData,
                                    isExpand: controller.isExpanded,
                                    onExpandTap: controller.onExpandTap,
                                  ),
                                  PreviousAppointment(
                                      onTap:
                                          controller.onPreviousAppointmentTap,
                                      title: S.current.previousAppointments,
                                      description:
                                          S.current.clickToSeePreviousEtc,
                                      isDescription: true),
                                  ProblemCard(
                                      title: S.current.problem,
                                      description: aData?.problem ?? ''),
                                  AttachmentCard(doc: aData?.documents),
                                  _bottomButton(controller),
                                  Visibility(
                                    visible: aData?.status == 2,
                                    child: ProblemCard(
                                        title: S.current.diagnosedWith,
                                        description: controller.appointmentData
                                                ?.diagnosedWith ??
                                            ''),
                                  ),
                                  Visibility(
                                    visible: aData?.status == 2,
                                    child: PreviousAppointment(
                                      onTap:
                                          controller.onMedicalPrescriptionTap,
                                      title: S.current.medicalPrescription,
                                      description: '',
                                    ),
                                  ),
                                  _ratingBarWidget(controller)
                                ],
                              ),
                            ),
                          ),
              ),
              if (!controller.isLoading && controller.appointmentData != null)
                _acceptRejectButton(controller),
            ],
          );
        },
      ),
    );
  }

  /// Actions Accepter / Refuser, fixées en bas d'écran (zone de sécurité gérée).
  Widget _acceptRejectButton(AcceptRejectScreenController controller) {
    return Visibility(
      visible: controller.appointmentData?.status == 0,
      child: SafeBottomArea(
        color: ColorRes.white,
        showShadow: true,
        child: Row(
          children: [
            Expanded(
              child: TextButtonCustom(
                  onPressed: () {
                    controller.onDeclineBtnTap(controller.appointmentData);
                  },
                  icon: Icons.close_rounded,
                  title: S.current.decline,
                  titleColor: ColorRes.danger,
                  backgroundColor: ColorRes.dangerSoft),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AppPrimaryButton(
                icon: Icons.check_rounded,
                title: S.current.accept,
                gradient: const LinearGradient(
                  colors: [ColorRes.mediumGreen, ColorRes.irishGreen],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                onTap: () =>
                    controller.onAcceptBtnTap(controller.appointmentData),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bottomButton(AcceptRejectScreenController controller) {
    return Visibility(
      visible: controller.appointmentData?.status == 1,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
        child: Column(
          children: [
            AppPrimaryButton(
              icon: Icons.chat_bubble_rounded,
              title: S.current.messages,
              onTap: controller.onMessageBtnTap,
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextButtonCustom(
                      onPressed: controller.onMedicalPrescriptionTap,
                      icon: Icons.medication_rounded,
                      title: S.current.medicalPrescription,
                      titleColor: ColorRes.primary,
                      backgroundColor: ColorRes.primarySoft),
                ),
              ],
            ),
            const SizedBox(height: 10),
            TextButtonCustom(
              onPressed: () => controller.onMarkCompleteTap(controller),
              icon: Icons.task_alt_rounded,
              title: S.current.markCompleted,
              titleColor: ColorRes.success,
              backgroundColor: ColorRes.successSoft,
            ),
          ],
        ),
      ),
    );
  }

  Widget _ratingBarWidget(AcceptRejectScreenController controller) {
    return Visibility(
      visible: controller.appointmentData?.isRated == 1,
      child: Container(
        width: double.infinity,
        decoration: SectionStyle.decoration,
        margin: SectionStyle.margin,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              controller.appointmentData?.user?.fullname ?? S.current.unKnown,
              style: const TextStyle(
                  color: ColorRes.ink, fontSize: 15, fontFamily: FontRes.bold),
            ),
            const SizedBox(
              height: 5,
            ),
            RatingBarIndicator(
              itemCount: 5,
              itemSize: 21,
              rating:
                  controller.appointmentData?.rating?.rating?.toDouble() ?? 0,
              itemBuilder: (context, index) {
                return const Icon(
                  Icons.star_rate_rounded,
                  color: ColorRes.mangoOrange,
                  size: 21,
                );
              },
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              controller.appointmentData?.rating?.comment ?? '',
              style: const TextStyle(
                fontSize: 14,
                height: 1.5,
                color: ColorRes.textSecondary,
                fontFamily: FontRes.regular,
              ),
            )
          ],
        ),
      ),
    );
  }
}
