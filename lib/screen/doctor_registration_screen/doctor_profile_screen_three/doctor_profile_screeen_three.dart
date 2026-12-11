import 'package:doctor_flutter/common/ink_surface.dart';
import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/doctor_profile_text_filed.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:doctor_flutter/common/doctor_reg_button.dart';
import 'package:doctor_flutter/common/top_bar_area.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/screen/doctor_registration_screen/doctor_profile_screen_three/doctor_profile_screen_three_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DoctorProfileScreenThree extends StatelessWidget {
  const DoctorProfileScreenThree({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DoctorProfileScreenThreeController());
    return Scaffold(
      backgroundColor: ColorRes.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TopBarArea(
              title: Get.arguments == null
                  ? S.current.doctorRegistration
                  : S.current.consultationType),
          Expanded(
            child: Stack(
              children: [
                SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _centerArea(controller),
                      GetBuilder(
                        init: controller,
                        builder: (context) {
                          return Visibility(
                            visible: controller.isAtClinic,
                            child: Column(
                              children: [
                                Container(
                                  width: double.infinity,
                                  margin:
                                      const EdgeInsets.fromLTRB(20, 10, 20, 0),
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: ColorRes.primarySoft,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        S.current.addClinicDetails,
                                        style: const TextStyle(
                                          fontFamily: FontRes.bold,
                                          color: ColorRes.ink,
                                          fontSize: 15,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 5,
                                      ),
                                      Text(
                                        S.current
                                            .whereYouWillBeConsultingPatients,
                                        style: const TextStyle(
                                          fontFamily: FontRes.regular,
                                          color: ColorRes.textSecondary,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                GetBuilder(
                                    init: controller,
                                    builder: (context) {
                                      return DoctorProfileTextField(
                                        title: S.current.clinicName,
                                        isExample: false,
                                        exampleTitle: "",
                                        hintTitle: S.current.enterHere,
                                        controller:
                                            controller.clinicNameController,
                                        focusNode:
                                            controller.clinicNameFocusNode,
                                      );
                                    }),
                                GetBuilder(
                                  init: controller,
                                  builder: (context) {
                                    return DoctorProfileTextField(
                                      title: S.current.clinicAddress,
                                      isExample: false,
                                      isExpand: true,
                                      exampleTitle: "",
                                      hintTitle: S.current.enterHere,
                                      textFieldHeight: 100,
                                      controller:
                                          controller.clinicAddressController,
                                      focusNode:
                                          controller.clinicAddressFocusNode,
                                      textInputType: TextInputType.multiline,
                                    );
                                  },
                                ),
                                _fetchLocation(controller)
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
          DoctorRegButton(
            onTap: () {
              controller.updateDoctorDetailsApiCall();
            },
            title: S.current.continueText,
          )
        ],
      ),
    );
  }

  Widget _centerArea(DoctorProfileScreenThreeController controller) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (Get.arguments == null) const AppStepIndicator(step: 4),
          if (Get.arguments == null) const SizedBox(height: 16),
          Text(
            S.current.chooseConsultationType,
            style: const TextStyle(
                fontFamily: FontRes.bold, fontSize: 17, color: ColorRes.ink),
          ),
          const SizedBox(height: 4),
          Text(
            S.current.youCanChangeThisLater,
            style: const TextStyle(color: ColorRes.textMuted, fontSize: 13),
          ),
          const SizedBox(height: 14),
          GetBuilder<DoctorProfileScreenThreeController>(
            init: controller,
            builder: (controller) => Row(
              children: [
                Expanded(
                  child: _typeCard(
                    icon: Icons.videocam_rounded,
                    title: S.current.online,
                    value: controller.isOnline,
                    onChange: controller.onChangeOnline,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _typeCard(
                    icon: Icons.local_hospital_rounded,
                    title: S.current.atClinic,
                    value: controller.isAtClinic,
                    onChange: controller.onChangeAtClinic,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _typeCard(
      {required IconData icon,
      required String title,
      bool? value,
      required Function(bool? value) onChange}) {
    final bool selected = value ?? false;
    return Semantics(
      checked: selected,
      button: true,
      label: title,
      child: GestureDetector(
        onTap: () => onChange(!selected),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: selected ? StyleRes.linearGradient : null,
            color: selected ? null : ColorRes.white,
            border: Border.all(
                color: selected ? Colors.transparent : ColorRes.border),
            boxShadow: selected ? StyleRes.primaryShadow : StyleRes.cardShadow,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    height: 38,
                    width: 38,
                    decoration: BoxDecoration(
                      color: selected
                          ? ColorRes.white.withValues(alpha: 0.2)
                          : ColorRes.primarySoft,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon,
                        size: 20,
                        color: selected ? ColorRes.white : ColorRes.primary),
                  ),
                  const Spacer(),
                  Icon(
                    selected
                        ? Icons.check_box_rounded
                        : Icons.check_box_outline_blank_rounded,
                    color: selected ? ColorRes.white : ColorRes.textMuted,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    fontFamily: FontRes.bold,
                    fontSize: 15,
                    color: selected ? ColorRes.white : ColorRes.ink),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _fetchLocation(DoctorProfileScreenThreeController controller) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.current.clinicLocation,
            style: const TextStyle(
              fontFamily: FontRes.semiBold,
              color: ColorRes.textPrimary,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          GetBuilder(
            init: controller,
            builder: (controller) {
              final bool fetched = controller.latitude != null;
              return Material(
                color: fetched ? ColorRes.successSoft : ColorRes.aquaHaze,
                borderRadius: BorderRadius.circular(14),
                child: InkSurface(
                  onTap: () {
                    controller.onLocationFetchTap();
                  },
                  height: 56,
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                        color: fetched
                            ? ColorRes.success.withValues(alpha: 0.35)
                            : ColorRes.border),
                  ),
                  child: Row(
                    children: [
                      Icon(
                          fetched
                              ? Icons.check_circle_rounded
                              : Icons.my_location_rounded,
                          size: 20,
                          color: fetched ? ColorRes.success : ColorRes.primary),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          fetched
                              ? S.current.locationFetched
                              : S.current.clickToFetchLocation,
                          style: TextStyle(
                              color: fetched
                                  ? ColorRes.irishGreen
                                  : ColorRes.textSecondary,
                              fontFamily: FontRes.semiBold,
                              fontSize: 14),
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded,
                          color: ColorRes.textMuted),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
