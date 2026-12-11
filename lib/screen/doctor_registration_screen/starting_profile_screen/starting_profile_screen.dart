import 'package:doctor_flutter/common/ink_surface.dart';
import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/doctor_reg_button.dart';
import 'package:doctor_flutter/common/mobile_number_box.dart';
import 'package:doctor_flutter/common/top_bar_area.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/doctorProfile/registration/registration.dart';
import 'package:doctor_flutter/screen/doctor_registration_screen/starting_profile_screen/starting_profile_screen_controller.dart';
import 'package:doctor_flutter/screen/doctor_registration_screen/starting_profile_screen/widget/drop_down_menu.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/update_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:intl_phone_number_input_v2/intl_phone_number_input.dart';

class StartingProfileScreen extends StatelessWidget {
  final DoctorData? doctorData;

  const StartingProfileScreen({Key? key, required this.doctorData})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(StartingProfileScreenController(doctorData));
    return Scaffold(
      backgroundColor: ColorRes.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TopBarArea(title: S.current.doctorRegistration),
          GetBuilder(
              init: controller,
              builder: (_) {
                return _yourName(controller);
              }),
          DoctorRegButton(
              onTap: controller.updateDoctor, title: S.current.continueText),
        ],
      ),
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 2, bottom: 8, top: 18),
      child: Text(
        text,
        style: const TextStyle(
            fontFamily: FontRes.semiBold,
            fontSize: 14,
            color: ColorRes.textPrimary),
      ),
    );
  }

  Widget _yourName(StartingProfileScreenController controller) {
    return Expanded(
      child: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            const AppStepIndicator(step: 0),
            _label(S.current.mobileNumber),
            Container(
              height: 54,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: ColorRes.aquaHaze,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: ColorRes.border),
              ),
              child: TextField(
                controller: controller.phoneController,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  filled: false,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                  prefixIcon: MobileNumberBox(
                    onSelectedCountry: controller.onSelectedCountry,
                    selectedCountry: controller.selectCountry,
                  ),
                ),
                textAlignVertical: TextAlignVertical.center,
                cursorColor: ColorRes.primary,
                keyboardType: TextInputType.number,
                onTapOutside: (event) {
                  return FocusManager.instance.primaryFocus?.unfocus();
                },
                style: const TextStyle(
                    fontFamily: FontRes.bold,
                    fontSize: 15,
                    color: ColorRes.textPrimary),
              ),
            ),
            _label(S.current.selectCountry),
            Material(
              color: ColorRes.aquaHaze,
              borderRadius: BorderRadius.circular(14),
              child: InkSurface(
                onTap: () => controller.countryBottomSheet(controller),
                height: 54,
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: ColorRes.border),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.public_rounded,
                        size: 20, color: ColorRes.primary),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        controller.selectCountry?.countryName ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontFamily: FontRes.bold,
                            fontSize: 15,
                            color: ColorRes.textPrimary),
                      ),
                    ),
                    const Icon(Icons.keyboard_arrow_down_rounded,
                        color: ColorRes.textMuted, size: 26)
                  ],
                ),
              ),
            ),
            _label(S.current.selectGender),
            GetBuilder<StartingProfileScreenController>(
              id: kSelectGender,
              init: controller,
              builder: (controller) => DropDownMenu(
                  items: controller.genders,
                  initialValue: controller.selectGender,
                  onChange: controller.onGenderChange),
            ),
          ],
        ),
      ),
    );
  }
}
