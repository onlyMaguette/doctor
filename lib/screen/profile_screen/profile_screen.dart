import 'package:doctor_flutter/common/brand.dart';
import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/screen/profile_screen/profile_screen_controller.dart';
import 'package:doctor_flutter/screen/profile_screen/widget/award_page.dart';
import 'package:doctor_flutter/screen/profile_screen/widget/detail_page.dart';
import 'package:doctor_flutter/screen/profile_screen/widget/education_page.dart';
import 'package:doctor_flutter/screen/profile_screen/widget/experience_page.dart';
import 'package:doctor_flutter/screen/profile_screen/widget/list_of_category.dart';
import 'package:doctor_flutter/screen/profile_screen/widget/profile_top_bar_card.dart';
import 'package:doctor_flutter/screen/profile_screen/widget/review_page.dart';
import 'package:doctor_flutter/utils/app_theme.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileScreenController());
    return Scaffold(
      backgroundColor: ColorRes.background,
      body: Stack(
        children: [
          CustomScrollView(
            controller: controller.scrollController,
            slivers: [
              GetBuilder(
                init: controller,
                builder: (controller) {
                  final rating = controller.doctorData?.rating;
                  final topInset = MediaQuery.paddingOf(context).top;
                  return SliverAppBar(
                    pinned: true,
                    stretch: true,
                    backgroundColor: ColorRes.midnight,
                    surfaceTintColor: ColorRes.midnight,
                    systemOverlayStyle: AppTheme.lightIcons,
                    expandedHeight: 310,
                    collapsedHeight: 64,
                    toolbarHeight: 64,
                    shadowColor: Colors.transparent,
                    automaticallyImplyLeading: false,
                    titleSpacing: 20,
                    clipBehavior: Clip.antiAlias,
                    shape: const RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.vertical(bottom: Radius.circular(30)),
                    ),
                    title: Row(
                      children: [
                        Expanded(
                          child: LayoutBuilder(builder: (context, _) {
                            final settings =
                                context.dependOnInheritedWidgetOfExactType<
                                    FlexibleSpaceBarSettings>();
                            double t = 1;
                            if (settings != null) {
                              final range =
                                  settings.maxExtent - settings.minExtent;
                              t = range <= 0
                                  ? 1
                                  : 1 -
                                      ((settings.currentExtent -
                                                  settings.minExtent) /
                                              range)
                                          .clamp(0.0, 1.0);
                            }
                            return Opacity(
                              opacity: ((t - 0.6) / 0.4).clamp(0.0, 1.0),
                              child: Text(
                                controller.doctorData?.name ??
                                    S.current.unKnown,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontFamily: FontRes.bold,
                                    fontSize: 18,
                                    color: ColorRes.white),
                              ),
                            );
                          }),
                        ),
                        Material(
                          color: ColorRes.white.withValues(alpha: 0.12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                            side: BorderSide(
                                color: ColorRes.white.withValues(alpha: 0.18)),
                          ),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: controller.onSettingTap,
                            child: Tooltip(
                              message: S.current.settings,
                              child: const SizedBox(
                                width: 44,
                                height: 44,
                                child: Icon(Icons.settings_rounded,
                                    color: ColorRes.white, size: 22),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    flexibleSpace: FlexibleSpaceBar(
                      collapseMode: CollapseMode.parallax,
                      stretchModes: const [StretchMode.zoomBackground],
                      background: BrandBackdrop(
                        pulse: false,
                        child: Padding(
                          padding: EdgeInsets.only(
                              top: topInset + 64,
                              left: 24,
                              right: 24,
                              bottom: 26),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              AppAvatar(
                                name: controller.doctorData?.name,
                                image: controller.doctorData?.image,
                                size: 92,
                                radius: 30,
                                ring: true,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                controller.doctorData?.name ??
                                    S.current.unKnown,
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontFamily: FontRes.extraBold,
                                    fontSize: 23,
                                    color: ColorRes.white,
                                    letterSpacing: -0.5),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  if ((controller.doctorData?.designation ?? '')
                                      .isNotEmpty)
                                    Flexible(
                                      child: _HeaderPill(
                                        icon: specialityIcon(
                                            controller.doctorData?.designation),
                                        text: controller
                                                .doctorData?.designation ??
                                            '',
                                      ),
                                    ),
                                  if (rating != null && rating != 0) ...[
                                    const SizedBox(width: 8),
                                    _HeaderPill(
                                      icon: Icons.star_rounded,
                                      iconColor: const Color(0xffFFC65C),
                                      text: rating.toStringAsFixed(1),
                                    ),
                                  ],
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
              GetBuilder(
                init: controller,
                builder: (context) {
                  return SliverToBoxAdapter(
                    child: Column(
                      children: [
                        ProfileTopBarCard(doctorData: controller.doctorData),
                        ListOfCategory(controller: controller),
                        controller.selectedCategory == 0
                            ? DetailPage(
                                controller: controller,
                              )
                            : controller.selectedCategory == 1
                                ? ExperiencePage(
                                    doctorData: controller.doctorData,
                                  )
                                : controller.selectedCategory == 2
                                    ? EducationPage(
                                        doctorData: controller.doctorData,
                                      )
                                    : controller.selectedCategory == 3
                                        ? ReviewPage(
                                            reviewScrollController: controller
                                                .reviewScrollController,
                                            doctorData: controller.doctorData,
                                            reviewData: controller.reviewData,
                                          )
                                        : AwardPage(
                                            doctorData: controller.doctorData,
                                          ),
                      ],
                    ),
                  );
                },
              )
            ],
          ),
          GetBuilder(
              init: controller,
              builder: (context) {
                return controller.doctorData?.status == 2
                    ? Container(
                        width: double.infinity,
                        height: double.infinity,
                        color: ColorRes.ink.withValues(alpha: 0.45),
                        alignment: AlignmentDirectional.topEnd,
                        child: SafeArea(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                            child: AppCircleButton(
                              icon: Icons.settings_rounded,
                              background: Colors.white.withValues(alpha: 0.2),
                              iconColor: ColorRes.white,
                              onTap: controller.onSettingTap,
                            ),
                          ),
                        ),
                      )
                    : const SizedBox();
              }),
        ],
      ),
    );
  }
}

class _HeaderPill extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color iconColor;

  const _HeaderPill(
      {required this.icon,
      required this.text,
      this.iconColor = ColorRes.white});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: ColorRes.white.withValues(alpha: 0.13),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: ColorRes.white.withValues(alpha: 0.16)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: iconColor),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                  fontFamily: FontRes.semiBold,
                  fontSize: 13,
                  color: ColorRes.white),
            ),
          ),
        ],
      ),
    );
  }
}
