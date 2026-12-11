import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/top_bar_area.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/screen/earning_report_screen/widget/chart_box.dart';
import 'package:doctor_flutter/screen/earning_report_screen/widget/earning_report_list.dart';
import 'package:doctor_flutter/screen/earning_report_screen/earning_report_screen_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/extention.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/update_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EarningReportScreen extends StatelessWidget {
  const EarningReportScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EarningReportScreenController());
    return Scaffold(
      backgroundColor: ColorRes.background,
      body: Column(
        children: [
          TopBarArea(title: S.current.earningReport),
          GetBuilder(
            init: controller,
            builder: (context) {
              return Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Row(
                  children: [
                    _earningTopCard(
                        icon: Icons.payments_rounded,
                        color: ColorRes.success,
                        title1:
                            '$dollar${controller.doctorData?.lifetimeEarnings ?? 0}',
                        category: S.current.totalEarnings),
                    const SizedBox(width: 12),
                    _earningTopCard(
                        icon: Icons.receipt_long_rounded,
                        color: ColorRes.primary,
                        title1:
                            controller.doctorData?.totalPatientsCured?.number ??
                                '0',
                        category: S.current.totalOrders),
                  ],
                ),
              );
            },
          ),
          ChartBox(controller: controller),
          EarningReportList(controller: controller)
        ],
      ),
    );
  }

  Widget _earningTopCard(
      {required String title1,
      required String category,
      required IconData icon,
      required Color color}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: SectionStyle.decoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppIconBadge(icon: icon, color: color, size: 38),
            const SizedBox(height: 12),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                title1,
                style: const TextStyle(
                    color: ColorRes.ink,
                    fontFamily: FontRes.extraBold,
                    fontSize: 21),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              category,
              maxLines: 1,
              style: const TextStyle(
                  fontSize: 12.5,
                  color: ColorRes.textSecondary,
                  fontFamily: FontRes.medium,
                  overflow: TextOverflow.ellipsis),
            )
          ],
        ),
      ),
    );
  }
}
