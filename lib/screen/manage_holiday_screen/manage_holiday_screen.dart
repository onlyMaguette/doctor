import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/common_fun.dart';
import 'package:doctor_flutter/common/custom_ui.dart';
import 'package:doctor_flutter/common/settings_filed_top_bar.dart';
import 'package:doctor_flutter/common/top_bar_area.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/doctorProfile/registration/registration.dart';
import 'package:doctor_flutter/screen/manage_holiday_screen/manage_holiday_screen_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/update_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class ManageHolidayScreen extends StatelessWidget {
  const ManageHolidayScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ManageHolidayScreenController());
    return Scaffold(
      backgroundColor: ColorRes.background,
      body: Column(
        children: [
          TopBarArea(title: S.current.manageHolidays),
          SettingsFiledTopBar(
              title1: S.current.addYourHolidaysHere,
              title2: S.current.onThoseDaysPatientsEtc),
          GetBuilder(
            init: controller,
            builder: (context) {
              return Expanded(
                child: controller.isLoading
                    ? CustomUi.loaderWidget()
                    : _manageHolidays(controller),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: controller.onDatePickerOpen,
        backgroundColor: ColorRes.havelockBlue,
        child: const Icon(
          Icons.add_rounded,
          color: ColorRes.white,
          size: 30,
        ),
      ),
    );
  }

  Widget _manageHolidays(ManageHolidayScreenController controller) {
    return controller.holidays == null || controller.holidays!.isEmpty
        ? CustomUi.noData(
            message: S.current.noHolidayData, icon: Icons.beach_access_rounded)
        : ListView.builder(
            itemCount: controller.holidays?.length,
            padding: EdgeInsets.only(
                bottom: MediaQuery.paddingOf(Get.context!).bottom + 96),
            itemBuilder: (context, index) {
              Holidays? holidays = controller.holidays?[index];
              controller.holidays?.sort(
                (a, b) {
                  DateTime date1 =
                      DateFormat(yyyyMmDd, 'en').parse(a.date ?? '');
                  DateTime date2 =
                      DateFormat(yyyyMmDd, 'en').parse(b.date ?? '');
                  return date1.compareTo(date2);
                },
              );
              return Container(
                padding: const EdgeInsets.fromLTRB(14, 10, 8, 10),
                margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                decoration: SectionStyle.decoration,
                child: Row(
                  children: [
                    const AppIconBadge(
                        icon: Icons.beach_access_rounded,
                        color: ColorRes.warning,
                        size: 40),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        CommonFun.dateFormat(holidays?.date ?? '2023-02-01', 1),
                        style: const TextStyle(
                            color: ColorRes.ink,
                            fontFamily: FontRes.semiBold,
                            fontSize: 14.5),
                      ),
                    ),
                    IconButton(
                      onPressed: () => controller.onHolidayDeleteTap(holidays),
                      icon: const Icon(
                        Icons.delete_outline_rounded,
                        size: 22,
                        color: ColorRes.danger,
                      ),
                    )
                  ],
                ),
              );
            },
          );
  }
}
