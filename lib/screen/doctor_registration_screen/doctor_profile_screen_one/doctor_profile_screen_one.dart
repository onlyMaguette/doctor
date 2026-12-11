import 'package:cached_network_image/cached_network_image.dart';
import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/doctor_profile_text_filed.dart';
import 'package:doctor_flutter/common/doctor_reg_button.dart';
import 'package:doctor_flutter/common/top_bar_area.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/screen/doctor_registration_screen/doctor_profile_screen_one/doctor_profile_screen_one_controller.dart';
import 'package:doctor_flutter/utils/asset_res.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/const_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DoctorProfileScreenOne extends StatelessWidget {
  const DoctorProfileScreenOne({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DoctorProfileScreenOneController());
    return Scaffold(
      backgroundColor: ColorRes.white,
      body: GestureDetector(
        onTap: controller.unFocusFiled,
        child: Column(
          children: [
            TopBarArea(title: S.current.doctorRegistration),
            Expanded(
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                      child: Column(
                        children: [
                          const AppStepIndicator(step: 2),
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: ColorRes.primarySoft,
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(color: ColorRes.iceberg),
                            ),
                            child: Row(
                              children: [
                                SizedBox(
                                  height: 104,
                                  width: 104,
                                  child: DottedBorder(
                                    borderType: BorderType.RRect,
                                    radius: const Radius.circular(26),
                                    dashPattern: const [6, 3],
                                    strokeWidth: 1.4,
                                    color:
                                        ColorRes.primary.withValues(alpha: 0.6),
                                    child: InkWell(
                                      onTap: controller.pickImage,
                                      child: GetBuilder(
                                        init: controller,
                                        builder: (context) {
                                          return ClipRRect(
                                            borderRadius:
                                                const BorderRadius.all(
                                              Radius.circular(26),
                                            ),
                                            child: Stack(
                                              children: [
                                                controller.profileImage != null
                                                    ? Image(
                                                        image: FileImage(
                                                            controller
                                                                .profileImage!),
                                                        width: double.infinity,
                                                        height: double.infinity,
                                                        fit: BoxFit.cover,
                                                      )
                                                    : controller.netWorkProfileImage !=
                                                            null
                                                        ? CachedNetworkImage(
                                                            imageUrl:
                                                                '${ConstRes.itemBaseURL}${controller.netWorkProfileImage}',
                                                            cacheKey:
                                                                '${ConstRes.itemBaseURL}${controller.netWorkProfileImage}',
                                                            width:
                                                                double.infinity,
                                                            height:
                                                                double.infinity,
                                                            fit: BoxFit.cover,
                                                            errorWidget:
                                                                (context, url,
                                                                    error) {
                                                              return Container(
                                                                color: ColorRes
                                                                    .white,
                                                              );
                                                            },
                                                          )
                                                        : Container(
                                                            color:
                                                                ColorRes.white,
                                                          ),
                                                Center(
                                                  child: Container(
                                                    height: 38,
                                                    width: 38,
                                                    decoration: BoxDecoration(
                                                      color: ColorRes.ink
                                                          .withValues(
                                                              alpha: 0.35),
                                                      shape: BoxShape.circle,
                                                      border: Border.all(
                                                          color: ColorRes.white,
                                                          width: 1.5),
                                                    ),
                                                    child: const Icon(
                                                      Icons.add_a_photo_rounded,
                                                      color: ColorRes.white,
                                                      size: 18,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  width: 14,
                                ),
                                GetBuilder(
                                  init: controller,
                                  builder: (_) {
                                    return Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            controller.userData?.name ??
                                                S.current.unKnown,
                                            style: const TextStyle(
                                              fontFamily: FontRes.extraBold,
                                              color: ColorRes.ink,
                                              fontSize: 18,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          const SizedBox(
                                            height: 8,
                                          ),
                                          Row(
                                            children: [
                                              Image.asset(
                                                AssetRes.stethoscope,
                                                width: 20,
                                              ),
                                              const SizedBox(
                                                width: 5,
                                              ),
                                              Expanded(
                                                child: Text(
                                                  controller
                                                          .designationController
                                                          .text
                                                          .isNotEmpty
                                                      ? controller
                                                          .designationController
                                                          .text
                                                      : controller.userData
                                                              ?.designation ??
                                                          S.current
                                                              .addYourDesignation,
                                                  style: const TextStyle(
                                                    color: ColorRes.primaryDark,
                                                    fontFamily:
                                                        FontRes.semiBold,
                                                    fontSize: 14,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(
                                            height: 8,
                                          ),
                                          Text(
                                            controller.degreeController.text
                                                    .isNotEmpty
                                                ? controller
                                                    .degreeController.text
                                                : controller
                                                        .userData?.degrees ??
                                                    S.current.addYourDegreesEtc,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                                fontSize: 13,
                                                color: ColorRes.textSecondary),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    GetBuilder(
                      init: controller,
                      builder: (context) {
                        return DoctorProfileTextField(
                          isExample: false,
                          isExpand: false,
                          controller: controller.designationController,
                          title: S.current.designationEtc,
                          exampleTitle: "",
                          hintTitle: S.current.enterDesignation,
                          onChange: controller.onDesignationChange,
                          focusNode: controller.designationFocusNode,
                        );
                      },
                    ),
                    GetBuilder(
                      init: controller,
                      builder: (_) {
                        return DoctorProfileTextField(
                          isExpand: true,
                          controller: controller.degreeController,
                          title: S.current.enterYourDegreesEtc,
                          exampleTitle: S.current.exampleMsEtc,
                          hintTitle: S.current.enterDegrees,
                          textFieldHeight: 100,
                          onChange: controller.onDegreeChange,
                          focusNode: controller.degreeFocusNode,
                        );
                      },
                    ),
                    GetBuilder(
                      init: controller,
                      builder: (context) {
                        return DoctorProfileTextField(
                          controller: controller.languageController,
                          title: S.current.languagesYouSpeakEtc,
                          exampleTitle: S.current.exampleLanguage,
                          hintTitle: S.current.enterLanguages,
                          focusNode: controller.languageFocusNode,
                        );
                      },
                    ),
                    GetBuilder(
                      init: controller,
                      builder: (context) {
                        return DoctorProfileTextField(
                          isExample: false,
                          controller: controller.experienceController,
                          title: S.current.yearsOfExperience,
                          exampleTitle: "",
                          hintTitle: S.current.numberOfYears,
                          textInputType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          focusNode: controller.experienceFocusNode,
                        );
                      },
                    ),
                    GetBuilder(
                      init: controller,
                      builder: (context) {
                        return DoctorProfileTextField(
                          isDollar: true,
                          controller: controller.feesController,
                          title: S.current.consultationFee,
                          exampleTitle: S.current.youCanChangeThisEtc,
                          hintTitle: "00",
                          textInputType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          focusNode: controller.feesFocusNode,
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            DoctorRegButton(
              onTap: controller.updateDoctor,
              title: S.current.continueText,
            )
          ],
        ),
      ),
    );
  }
}
