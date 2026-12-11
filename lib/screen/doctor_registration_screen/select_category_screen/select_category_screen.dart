import 'package:cached_network_image/cached_network_image.dart';
import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/custom_ui.dart';
import 'package:doctor_flutter/common/doctor_reg_button.dart';
import 'package:doctor_flutter/common/top_bar_area.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/doctor_category/doctor_category.dart';
import 'package:doctor_flutter/screen/doctor_registration_screen/select_category_screen/select_category_screen_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/const_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SelectCategoryScreen extends StatelessWidget {
  final int screenType;

  const SelectCategoryScreen({Key? key, required this.screenType})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    SelectCategoryScreenController controller =
        Get.put(SelectCategoryScreenController(screenType));
    return Scaffold(
      backgroundColor: ColorRes.background,
      body: Column(
        children: [
          TopBarArea(
              title: screenType == 1
                  ? S.of(context).myCategory
                  : S.current.doctorRegistration),
          _searchArea(controller),
          _categories(controller),
          const SizedBox(height: 6),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              text: S.current.yourCategoryIsNotEtc,
              style: const TextStyle(
                  fontSize: 14,
                  color: ColorRes.textSecondary,
                  fontFamily: FontRes.regular),
              children: [
                TextSpan(
                  text: " ${S.current.suggestUs}",
                  recognizer: TapGestureRecognizer()
                    ..onTap = controller.onSuggestUsTap,
                  style: const TextStyle(
                      fontFamily: FontRes.bold, color: ColorRes.primary),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          DoctorRegButton(
            onTap: controller.updateDoctorDetailsApiCall,
            title: S.current.continueText,
          )
        ],
      ),
    );
  }

  Widget _searchArea(SelectCategoryScreenController controller) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (screenType == 0) const AppStepIndicator(step: 1),
          if (screenType == 0) const SizedBox(height: 14),
          Text(
            S.current.selectYourCategory,
            style: const TextStyle(
                color: ColorRes.ink, fontFamily: FontRes.bold, fontSize: 17),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: controller.searchController,
            decoration: InputDecoration(
              isDense: true,
              hintText: S.current.search,
              prefixIcon:
                  const Icon(Icons.search_rounded, color: ColorRes.textMuted),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none),
              enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(color: ColorRes.border)),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide:
                      const BorderSide(color: ColorRes.primary, width: 1.4)),
            ),
            style: const TextStyle(
              color: ColorRes.textPrimary,
              fontFamily: FontRes.semiBold,
              fontSize: 15,
            ),
            onChanged: controller.onSearchCategories,
            onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
            cursorColor: ColorRes.primary,
          ),
        ],
      ),
    );
  }

  Widget _categories(SelectCategoryScreenController controller) {
    return GetBuilder<SelectCategoryScreenController>(
      init: controller,
      builder: (controller) => Expanded(
        child: controller.isLoading && controller.filterList.isEmpty
            ? CustomUi.loaderWidget()
            : controller.filterList.isEmpty
                ? CustomUi.noData(
                    message: S.current.emptyCategory,
                    icon: Icons.category_rounded)
                : GridView.builder(
                    itemCount: controller.filterList.length,
                    padding: const EdgeInsets.fromLTRB(20, 2, 20, 16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 1.35,
                    ),
                    itemBuilder: (BuildContext context, int index) {
                      DoctorCategoryData? categories =
                          controller.filterList[index];
                      bool selected = controller.selectedCategories?.title
                              ?.contains('${categories.title}') ??
                          false;
                      return GestureDetector(
                        onTap: () {
                          controller.onSelectedCategories(categories);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          curve: Curves.easeOut,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: selected ? null : ColorRes.white,
                            gradient: selected ? StyleRes.linearGradient : null,
                            border: Border.all(
                                color: selected
                                    ? Colors.transparent
                                    : ColorRes.border),
                            boxShadow: selected
                                ? StyleRes.primaryShadow
                                : StyleRes.cardShadow,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    height: 40,
                                    width: 40,
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: selected
                                          ? ColorRes.white
                                              .withValues(alpha: 0.2)
                                          : ColorRes.primarySoft,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: CachedNetworkImage(
                                      imageUrl:
                                          '${ConstRes.itemBaseURL}${categories.image}',
                                      color: selected
                                          ? ColorRes.white
                                          : ColorRes.primary,
                                      errorWidget: (context, url, error) {
                                        return Icon(
                                            Icons.medical_services_outlined,
                                            size: 20,
                                            color: selected
                                                ? ColorRes.white
                                                : ColorRes.primary);
                                      },
                                    ),
                                  ),
                                  const Spacer(),
                                  AnimatedOpacity(
                                    duration: const Duration(milliseconds: 200),
                                    opacity: selected ? 1 : 0,
                                    child: const Icon(
                                        Icons.check_circle_rounded,
                                        color: ColorRes.white,
                                        size: 22),
                                  ),
                                ],
                              ),
                              const Spacer(),
                              Text(
                                categories.title ?? S.current.unKnown,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    color: selected
                                        ? ColorRes.white
                                        : ColorRes.ink,
                                    fontFamily: FontRes.bold,
                                    height: 1.25,
                                    fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}
