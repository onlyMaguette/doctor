import 'package:doctor_flutter/utils/style_res.dart';
import 'package:doctor_flutter/common/safe_area_res.dart';
import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/doctor_profile_text_filed.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/screen/medical_prescription_screen/medical_prescription_screen_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdMedicalSheet extends StatelessWidget {
  final MedicalPrescriptionScreenController controller;
  final int type;

  const AdMedicalSheet({Key? key, required this.controller, required this.type})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SheetSafeArea(
      padding: EdgeInsets.zero,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: AppSheetHeader(
                title: S.current.addMedicine, onClose: () => Get.back()),
          ),
          Flexible(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GetBuilder(
                    init: controller,
                    builder: (context) {
                      return DoctorProfileTextField(
                        isExample: false,
                        title: S.current.medicalName,
                        exampleTitle: "",
                        hintTitle: S.current.medicine,
                        controller: controller.medicineController,
                        hintTextColor: controller.isTitleError == true
                            ? ColorRes.bittersweet
                            : ColorRes.silverChalice,
                        errorColor: controller.isTitleError == true
                            ? ColorRes.bittersweet.withValues(alpha: 0.2)
                            : ColorRes.whiteSmoke,
                      );
                    },
                  ),
                  GetBuilder(
                      init: controller,
                      builder: (context) {
                        return DoctorProfileTextField(
                            isExample: false,
                            title: S.current.quantityEtc,
                            exampleTitle: "",
                            hintTitle: S.current.totalUnits,
                            textInputType: TextInputType.number,
                            hintTextColor: controller.isQuantityError == true
                                ? ColorRes.bittersweet
                                : ColorRes.silverChalice,
                            errorColor: controller.isQuantityError == true
                                ? ColorRes.bittersweet.withValues(alpha: 0.2)
                                : ColorRes.whiteSmoke,
                            controller: controller.quantityController);
                      }),
                  GetBuilder(
                      init: controller,
                      builder: (context) {
                        return DoctorProfileTextField(
                            isExpand: true,
                            textFieldHeight: 100,
                            title: S.current.dosageDetailsEtc,
                            exampleTitle: S.current.timingUnitEtc,
                            hintTitle: S.current.writeHere,
                            hintTextColor: controller.isDosageError == true
                                ? ColorRes.bittersweet
                                : ColorRes.silverChalice,
                            errorColor: controller.isDosageError == true
                                ? ColorRes.bittersweet.withValues(alpha: 0.2)
                                : ColorRes.whiteSmoke,
                            controller: controller.doseController);
                      }),
                  const SizedBox(
                    height: 5,
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                    child: GetBuilder(
                      init: controller,
                      builder: (controller) {
                        return Wrap(
                          children: List.generate(
                            controller.mealList.length,
                            (index) {
                              return InkWell(
                                onTap: () => controller.onMealTap(index),
                                child: FittedBox(
                                  child: Container(
                                    height: 40,
                                    margin: const EdgeInsetsDirectional.only(
                                        end: 8, bottom: 8),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 18),
                                    decoration: BoxDecoration(
                                      gradient: index == controller.selectedMeal
                                          ? StyleRes.linearGradient
                                          : null,
                                      color: index == controller.selectedMeal
                                          ? null
                                          : ColorRes.whiteSmoke,
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      controller.mealList[index],
                                      style: TextStyle(
                                        color: index == controller.selectedMeal
                                            ? ColorRes.white
                                            : ColorRes.textSecondary,
                                        fontFamily: FontRes.semiBold,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  GetBuilder(
                      init: controller,
                      builder: (context) {
                        return Container(
                          height: 110,
                          margin: const EdgeInsets.symmetric(horizontal: 20),
                          clipBehavior: Clip.antiAlias,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: controller.isExtraNotesError
                                ? ColorRes.dangerSoft
                                : ColorRes.aquaHaze,
                            border: Border.all(
                                color: controller.isExtraNotesError
                                    ? ColorRes.danger.withValues(alpha: 0.6)
                                    : Colors.transparent),
                          ),
                          child: TextField(
                            controller: controller.noteController,
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              filled: false,
                              isDense: true,
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 14),
                              hintText: S.current.extraNotes,
                              hintStyle: TextStyle(
                                fontFamily: FontRes.medium,
                                color: controller.isExtraNotesError
                                    ? ColorRes.bittersweet
                                    : ColorRes.silverChalice,
                              ),
                            ),
                            style: const TextStyle(
                                fontFamily: FontRes.semiBold,
                                color: ColorRes.charcoalGrey,
                                fontSize: 15),
                            expands: true,
                            maxLines: null,
                            minLines: null,
                          ),
                        );
                      })
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            child: AppPrimaryButton(
                onTap: () => controller.onSubmitClick(type),
                title: S.current.submit),
          ),
        ],
      ),
    );
  }
}
