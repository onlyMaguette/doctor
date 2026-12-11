import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/model/wallet/earning_history.dart';
import 'package:doctor_flutter/screen/earning_report_screen/earning_report_screen_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/extention.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/update_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EarningReportList extends StatelessWidget {
  final EarningReportScreenController controller;

  const EarningReportList({Key? key, required this.controller})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GetBuilder(
        init: controller,
        builder: (_) {
          return ListView.builder(
              itemCount: controller.earningData?.length ?? 0,
              padding: EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom + 16),
              itemBuilder: (context, index) {
                EarningHistoryData? data = controller.earningData?[index];
                return Container(
                  margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                  padding: const EdgeInsets.all(14),
                  decoration: SectionStyle.decoration,
                  child: Row(
                    children: [
                      const AppIconBadge(icon: Icons.trending_up_rounded, color: ColorRes.success, size: 42),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              data?.earningNumber ?? '',
                              style: const TextStyle(
                                  color: ColorRes.ink,
                                  fontSize: 13.5,
                                  fontFamily: FontRes.bold),
                            ),
                            const SizedBox(
                              height: 2,
                            ),
                            Text(
                              (data?.createdAt ?? createdDate)
                                  .dateParse(eeeDdMmmYyyyHhMmA),
                              style: const TextStyle(
                                  color: ColorRes.textMuted, fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Text(
                        "$dollar${data?.amount ?? 0}",
                        style: const TextStyle(
                            fontFamily: FontRes.extraBold,
                            fontSize: 16,
                            color: ColorRes.success),
                      )
                    ],
                  ),
                );
              },
            );
        },
      ),
    );
  }
}
