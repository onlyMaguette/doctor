import 'package:doctor_flutter/common/ink_surface.dart';
import 'package:doctor_flutter/common/common_fun.dart';
import 'package:doctor_flutter/common/custom_ui.dart';
import 'package:doctor_flutter/common/settings_filed_top_bar.dart';
import 'package:doctor_flutter/common/top_bar_area.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/doctorProfile/registration/registration.dart';
import 'package:doctor_flutter/screen/appointment_slots_screen/appointment_slots_screen_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/update_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppointmentSlotsScreen extends StatelessWidget {
  const AppointmentSlotsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AppointmentSlotsScreenController());
    return Scaffold(
      backgroundColor: ColorRes.background,
      body: Column(
        children: [
          TopBarArea(title: S.current.appointmentSlots),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SettingsFiledTopBar(
                      title1: S.current.addAppointmentSlotsByWeekDays,
                      title2: S.current.ifYouHaveAddedOnlyEtc),
                  _slotCard(controller),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _slotCard(AppointmentSlotsScreenController controller) {
    return GetBuilder(
      init: controller,
      builder: (context) {
        return controller.isLoading
            ? CustomUi.loaderWidget()
            : SafeArea(
                top: false,
                minimum: const EdgeInsets.only(bottom: 16),
                child: ListView.builder(
                  itemCount: controller.appointmentSlot.length,
                  primary: false,
                  shrinkWrap: true,
                  padding: const EdgeInsets.only(top: 4),
                  itemBuilder: (context, weekIndex) {
                    return Container(
                      decoration: SectionStyle.decoration,
                      margin: SectionStyle.margin,
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(16, 10, 10, 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(
                            height: 5,
                          ),
                          Row(
                            children: [
                              Text(
                                controller.appointmentSlot[weekIndex].name,
                                style: const TextStyle(
                                  fontFamily: FontRes.bold,
                                  fontSize: 15,
                                  color: ColorRes.ink,
                                ),
                              ),
                              const Spacer(),
                              TextButton.icon(
                                onPressed: () =>
                                    controller.addBtnTap(weekIndex + 1),
                                style: TextButton.styleFrom(
                                  visualDensity: VisualDensity.compact,
                                  backgroundColor: ColorRes.primarySoft,
                                  shape: const StadiumBorder(),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12),
                                ),
                                icon: const Icon(Icons.add_rounded, size: 18),
                                label: Text(
                                  S.current.add,
                                  style: const TextStyle(
                                    fontFamily: FontRes.bold,
                                    fontSize: 13.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: controller
                                    .appointmentSlot[weekIndex].time.isEmpty
                                ? 5
                                : 10,
                          ),
                          GetBuilder(
                            id: kAppointmentDelete,
                            init: controller,
                            builder: (controller) {
                              List<Slots?> time =
                                  controller.appointmentSlot[weekIndex].time;
                              time.sort(
                                (a, b) {
                                  return a!.time!.compareTo('${b?.time}');
                                },
                              );
                              return Wrap(
                                children: List.generate(
                                  time.length,
                                  (index) {
                                    return SizedBox(
                                      height: 64,
                                      width: 126,
                                      child: Stack(
                                        alignment: Alignment.topRight,
                                        children: [
                                          Container(
                                            width: double.infinity,
                                            margin: const EdgeInsets.all(6),
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 12),
                                            decoration: BoxDecoration(
                                              color: ColorRes.primarySoft,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  CommonFun
                                                      .convert24HoursInto12Hours(
                                                          time[index]?.time),
                                                  style: const TextStyle(
                                                    color: ColorRes.primaryDark,
                                                    fontFamily: FontRes.bold,
                                                    fontSize: 14,
                                                  ),
                                                ),
                                                const SizedBox(
                                                  height: 2,
                                                ),
                                                Text(
                                                  '${(time[index]?.bookingLimit.toString() ?? '0')} Slots',
                                                  style: const TextStyle(
                                                    color: ColorRes.smokeyGrey,
                                                    fontFamily: FontRes.medium,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          InkSurface(
                                            onTap: () => controller
                                                .deleteSlot(time[index]),
                                            width: 24,
                                            height: 24,
                                            decoration: BoxDecoration(
                                                color: ColorRes.white,
                                                border: Border.all(
                                                    color: ColorRes.border),
                                                shape: BoxShape.circle),
                                            child: const Icon(
                                              Icons.close_rounded,
                                              color: ColorRes.danger,
                                              size: 15,
                                            ),
                                          )
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    );
                  },
                ),
              );
      },
    );
  }
}
