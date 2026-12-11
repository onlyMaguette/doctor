import 'package:doctor_flutter/common/brand.dart';
import 'package:doctor_flutter/common/common_fun.dart';
import 'package:doctor_flutter/common/doctor_reg_button.dart';
import 'package:doctor_flutter/common/top_bar_area.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/appointment/appointment_request.dart';
import 'package:doctor_flutter/model/medical_prescription.dart';
import 'package:doctor_flutter/screen/medical_prescription_screen/medical_prescription_screen_controller.dart';
import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MedicalPrescriptionScreen extends StatelessWidget {
  const MedicalPrescriptionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MedicalPrescriptionScreenController());
    return Scaffold(
      backgroundColor: ColorRes.background,
      body: Column(
        children: [
          TopBarArea(title: S.current.medicalPrescription),
          Expanded(
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _simpleText(
                      title: S.current.createPrescriptionFor,
                      fontFamily: FontRes.semiBold),
                  Container(
                    margin: const EdgeInsets.fromLTRB(20, 0, 20, 6),
                    padding: const EdgeInsets.all(12),
                    decoration: SectionStyle.decoration,
                    child: GetBuilder(
                        init: controller,
                        builder: (_) {
                          return Row(
                            children: [
                              AppAvatar(
                                  name: controller.appointmentData?.patientId ==
                                          null
                                      ? controller
                                          .appointmentData?.user?.fullname
                                      : controller
                                          .appointmentData?.patient?.fullname,
                                  image:
                                      controller.appointmentData?.patientId ==
                                              null
                                          ? controller.appointmentData?.user
                                              ?.profileImage
                                          : controller
                                              .appointmentData?.patient?.image,
                                  size: 60,
                                  radius: 19),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      (controller.appointmentData?.patientId ==
                                                  null
                                              ? controller.appointmentData?.user
                                                  ?.fullname
                                              : controller.appointmentData
                                                  ?.patient?.fullname) ??
                                          S.current.unKnown,
                                      style: const TextStyle(
                                        color: ColorRes.ink,
                                        fontFamily: FontRes.extraBold,
                                        fontSize: 17,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 6),
                                    Row(
                                      children: [
                                        const Icon(Icons.person_outline_rounded,
                                            size: 15,
                                            color: ColorRes.textMuted),
                                        const SizedBox(width: 4),
                                        Expanded(
                                          child: Text(
                                            ageAndGenderFormat(
                                                controller.appointmentData),
                                            style: const TextStyle(
                                              color: ColorRes.textSecondary,
                                              fontFamily: FontRes.medium,
                                              fontSize: 13.5,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                              const AppIconBadge(
                                  icon: Icons.medication_rounded),
                            ],
                          );
                        }),
                  ),
                  _simpleText(
                      title: S.current.medicalPrescription,
                      fontFamily: FontRes.semiBold),
                  GetBuilder(
                    init: controller,
                    builder: (_) {
                      return controller.medicines.isEmpty
                          ? const SizedBox()
                          : ListView.builder(
                              itemCount: controller.medicines.length,
                              primary: false,
                              shrinkWrap: true,
                              padding: EdgeInsets.zero,
                              itemBuilder: (context, index) {
                                AddMedicine addMedicine =
                                    controller.medicines[index];
                                return Container(
                                  margin:
                                      const EdgeInsets.fromLTRB(20, 0, 20, 10),
                                  padding: const EdgeInsetsDirectional.fromSTEB(
                                      14, 12, 4, 12),
                                  decoration: SectionStyle.decoration,
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        height: 42,
                                        width: 42,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          gradient: StyleRes.linearGradient,
                                          borderRadius:
                                              BorderRadius.circular(13),
                                        ),
                                        child: Text(
                                          '${addMedicine.quantity ?? ''}',
                                          style: const TextStyle(
                                              fontFamily: FontRes.extraBold,
                                              color: ColorRes.white,
                                              fontSize: 17),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              addMedicine.title ?? '',
                                              style: const TextStyle(
                                                  fontFamily: FontRes.bold,
                                                  color: ColorRes.ink,
                                                  fontSize: 15),
                                            ),
                                            const SizedBox(height: 6),
                                            Wrap(
                                              spacing: 6,
                                              runSpacing: 6,
                                              children: [
                                                _chip(
                                                    Icons.restaurant_rounded,
                                                    addMedicine.mealTime == 0
                                                        ? S.current.afterMeal
                                                        : S.current.beforeMeal),
                                                if ((addMedicine.dosage ?? '')
                                                    .isNotEmpty)
                                                  _chip(Icons.schedule_rounded,
                                                      addMedicine.dosage ?? ''),
                                              ],
                                            ),
                                            Visibility(
                                              visible:
                                                  addMedicine.notes!.isEmpty
                                                      ? false
                                                      : true,
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 8),
                                                child: Text(
                                                  '${S.current.notes} : ${addMedicine.notes ?? ''}',
                                                  style: const TextStyle(
                                                      color: ColorRes
                                                          .textSecondary,
                                                      height: 1.4,
                                                      fontSize: 13),
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                      PopupMenuButton(
                                        initialValue: controller.initialValue,
                                        icon: const Icon(
                                            Icons.more_vert_rounded,
                                            color: ColorRes.textMuted),
                                        onSelected: (value) {
                                          if (value == 0) {
                                            controller.onMedicineEdit(
                                                addMedicine, controller);
                                          } else {
                                            controller.onDeleteTap(addMedicine);
                                          }
                                        },
                                        itemBuilder: (BuildContext context) =>
                                            <PopupMenuEntry>[
                                          PopupMenuItem(
                                            value: 0,
                                            child: Row(children: [
                                              const Icon(Icons.edit_rounded,
                                                  size: 18,
                                                  color: ColorRes.primary),
                                              const SizedBox(width: 10),
                                              Text(S.current.edit),
                                            ]),
                                          ),
                                          PopupMenuItem(
                                            value: 1,
                                            child: Row(children: [
                                              const Icon(
                                                  Icons.delete_outline_rounded,
                                                  size: 18,
                                                  color: ColorRes.danger),
                                              const SizedBox(width: 10),
                                              Text(S.current.delete,
                                                  style: const TextStyle(
                                                      color: ColorRes.danger)),
                                            ]),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 6),
                    child: DottedAddButton(
                      title: S.current.addMedicine,
                      onTap: () => controller.addMedicineTap(controller),
                    ),
                  ),
                  _simpleText(
                      title: S.current.notes, fontFamily: FontRes.semiBold),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: SizedBox(
                      height: 130,
                      child: TextField(
                        controller: controller.extraNoteController,
                        textAlignVertical: TextAlignVertical.top,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.all(14),
                          fillColor: ColorRes.white,
                          hintText: S.current.writeHere,
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide:
                                const BorderSide(color: ColorRes.border),
                          ),
                        ),
                        style: const TextStyle(
                            fontSize: 15,
                            height: 1.45,
                            color: ColorRes.textPrimary,
                            fontFamily: FontRes.medium),
                        expands: true,
                        minLines: null,
                        maxLines: null,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          DoctorRegButton(
              onTap: () => controller.onContinueTap(
                  controller.appointmentData?.prescription == null ? 0 : 1),
              title: controller.appointmentData?.prescription == null
                  ? S.current.continueText
                  : S.current.edit)
        ],
      ),
    );
  }

  Widget _chip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
          color: ColorRes.primarySoft, borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: ColorRes.primary),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                  fontSize: 12,
                  fontFamily: FontRes.semiBold,
                  color: ColorRes.primaryDark),
            ),
          ),
        ],
      ),
    );
  }

  String ageAndGenderFormat(AppointmentData? data) {
    if (data?.patient == null) {
      return "${data?.user?.dob == null ? '0' : CommonFun.calculateAge(data?.user?.dob)} ${S.current.years} : ${data?.user?.gender == 1 ? S.current.male : S.current.feMale}";
    } else {
      return "${data?.patient?.age ?? '0'} ${S.current.years} : ${data?.patient?.gender == 1 ? S.current.male : S.current.feMale}";
    }
  }

  Widget _simpleText(
      {required String title,
      required String fontFamily,
      Color color = ColorRes.ink}) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(22, 18, 20, 10),
      child: Text(
        title,
        style: TextStyle(fontSize: 15, color: color, fontFamily: FontRes.bold),
      ),
    );
  }
}

/// Bouton d'ajout en pointillés (ajout d'un médicament).
class DottedAddButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const DottedAddButton({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      borderType: BorderType.RRect,
      radius: const Radius.circular(16),
      dashPattern: const [6, 4],
      strokeWidth: 1.3,
      color: ColorRes.primary.withValues(alpha: 0.55),
      padding: EdgeInsets.zero,
      child: Material(
        color: ColorRes.primarySoft.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: SizedBox(
            height: 54,
            width: double.infinity,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.add_circle_outline_rounded,
                    color: ColorRes.primary, size: 20),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                      color: ColorRes.primary,
                      fontSize: 14.5,
                      fontFamily: FontRes.bold),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
