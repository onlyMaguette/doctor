import 'package:doctor_flutter/common/brand.dart';
import 'package:doctor_flutter/common/common_fun.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/screen/appointment_screen/appointment_screen_controller.dart';
import 'package:doctor_flutter/screen/appointment_screen/widget/appointment_card.dart';
import 'package:doctor_flutter/screen/appointment_screen/widget/qr_scanner.dart';
import 'package:doctor_flutter/screen/appointment_screen/widget/top_bar_area_appointment.dart';
import 'package:doctor_flutter/utils/asset_res.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:doctor_flutter/utils/update_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class AppointmentScreen extends StatelessWidget {
  const AppointmentScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = AppointmentScreenController();
    return Scaffold(
      backgroundColor: ColorRes.background,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BrandBackdrop(
            pulse: false,
            borderRadius:
                const BorderRadius.vertical(bottom: Radius.circular(32)),
            child: Column(
              children: [
                TopBarAreaAppointment(controller: controller),
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 4, 14, 16),
                  child: GetBuilder(
                    id: kAppointmentDateChange,
                    init: controller,
                    builder: (context) {
                      return TableCalendar(
                        firstDay:
                            DateTime.utc(controller.year, controller.month, 1),
                        lastDay: DateTime.utc(
                            controller.year,
                            controller.month,
                            DateTime.utc(
                                    controller.year, controller.month + 1, 0)
                                .day),
                        focusedDay: DateTime.utc(
                            controller.year, controller.month, controller.day),
                        currentDay: DateTime.utc(
                            controller.year, controller.month, controller.day),
                        pageJumpingEnabled: true,
                        pageAnimationCurve: Curves.easeOutCubic,
                        pageAnimationEnabled: true,
                        pageAnimationDuration:
                            const Duration(milliseconds: 450),
                        calendarFormat: CalendarFormat.week,
                        headerVisible: false,
                        shouldFillViewport: false,
                        rowHeight: 78,
                        calendarBuilders: CalendarBuilders(
                          defaultBuilder: (context, day, focusedDay) {
                            return _dateBuilder(
                                controller: controller, day: day);
                          },
                          todayBuilder: (context, day, focusedDay) {
                            return _dateBuilder(
                                controller: controller,
                                day: day,
                                selected: true);
                          },
                          disabledBuilder: (context, day, focusedDay) {
                            return _dateBuilder(
                                controller: controller,
                                day: day,
                                disabled: true);
                          },
                        ),
                        daysOfWeekVisible: false,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
                  child: TextField(
                    controller: controller.searchController,
                    onChanged: controller.onSearchChanged,
                    textInputAction: TextInputAction.search,
                    decoration: InputDecoration(
                      hintText: S.current.search,
                      prefixIcon: const Icon(Icons.search_rounded, size: 22),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                    ),
                    style: const TextStyle(
                        fontFamily: FontRes.medium,
                        fontSize: 15,
                        color: ColorRes.textPrimary),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                  child: GetBuilder(
                    init: controller,
                    builder: (context) {
                      return Row(
                        children: [
                          Text(
                            S.current.appointments,
                            style: const TextStyle(
                                fontSize: 17,
                                fontFamily: FontRes.bold,
                                color: ColorRes.ink),
                          ),
                          const SizedBox(width: 8),
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 250),
                            child: Container(
                              key: ValueKey(
                                  controller.acceptAppointment?.length ?? 0),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 9, vertical: 3),
                              decoration: BoxDecoration(
                                  color: ColorRes.primarySoft,
                                  borderRadius: BorderRadius.circular(20)),
                              child: Text(
                                "${controller.acceptAppointment?.length ?? 0}",
                                style: const TextStyle(
                                    fontSize: 12.5,
                                    fontFamily: FontRes.bold,
                                    color: ColorRes.primary),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                GetBuilder(
                  init: controller,
                  builder: (context) {
                    return AppointmentCard(
                      controller: controller,
                    );
                  },
                )
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          gradient: StyleRes.linearGradient,
          borderRadius: BorderRadius.circular(20),
          boxShadow: StyleRes.primaryShadow,
        ),
        child: FloatingActionButton(
          onPressed: () {
            CommonFun.doctorBanned(() {
              Get.to(() => const QRViewExample());
            });
          },
          elevation: 0,
          highlightElevation: 0,
          backgroundColor: Colors.transparent,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Image.asset(
            AssetRes.scan,
            width: 24,
            color: ColorRes.white,
          ),
        ),
      ),
    );
  }

  Widget _dateBuilder({
    required AppointmentScreenController controller,
    required DateTime day,
    bool selected = false,
    bool disabled = false,
  }) {
    final Color fg = selected
        ? ColorRes.midnight
        : disabled
            ? ColorRes.white.withValues(alpha: 0.35)
            : ColorRes.white;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 4),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            controller.onSelectedDateClick(day.year, day.month, day.day);
          },
          borderRadius: BorderRadius.circular(16),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(
              color: selected
                  ? ColorRes.white
                  : ColorRes.white.withValues(alpha: disabled ? 0.03 : 0.08),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                  color: ColorRes.white.withValues(alpha: selected ? 0 : 0.10)),
              boxShadow: selected
                  ? [
                      BoxShadow(
                          color: Colors.black.withValues(alpha: 0.25),
                          blurRadius: 16,
                          offset: const Offset(0, 6))
                    ]
                  : null,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Row(),
                Text(
                  DateFormat(ee).format(day).toUpperCase(),
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: 10,
                    letterSpacing: 0.6,
                    fontFamily: FontRes.semiBold,
                    color: selected
                        ? ColorRes.primary
                        : ColorRes.white
                            .withValues(alpha: disabled ? 0.3 : 0.6),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  day.day.toString(),
                  style: TextStyle(
                      fontSize: 19, fontFamily: FontRes.bold, color: fg),
                ),
                const SizedBox(height: 4),
                Container(
                  height: 4,
                  width: 4,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: selected ? ColorRes.primary : Colors.transparent,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
