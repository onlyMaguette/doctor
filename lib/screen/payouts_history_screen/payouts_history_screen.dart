import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/custom_ui.dart';
import 'package:doctor_flutter/common/top_bar_area.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/wallet/payout_history.dart';
import 'package:doctor_flutter/screen/payouts_history_screen/payouts_history_screen_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/extention.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/update_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PayoutHistoryScreen extends StatelessWidget {
  const PayoutHistoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PayoutsHistoryScreenController());
    return Scaffold(
      backgroundColor: ColorRes.background,
      body: Column(
        children: [
          TopBarArea(title: S.current.payoutHistory),
          Expanded(
            child: GetBuilder(
              init: controller,
              builder: (_) {
                return controller.isLoading
                    ? CustomUi.loaderWidget()
                    : controller.payoutData == null ||
                            controller.payoutData!.isEmpty
                        ? CustomUi.noData(
                            message:
                                '${S.current.no} ${S.current.payoutHistory}',
                            icon: Icons.payments_rounded)
                        : ListView.builder(
                            itemCount: controller.payoutData?.length ?? 0,
                            padding: EdgeInsets.only(
                                top: 16,
                                bottom:
                                    MediaQuery.paddingOf(context).bottom + 16),
                            itemBuilder: (context, index) {
                              PayoutHistoryData? data =
                                  controller.payoutData?[index];
                              final Color statusColor = data?.status == 0
                                  ? ColorRes.mangoOrange
                                  : data?.status == 1
                                      ? ColorRes.success
                                      : ColorRes.danger;
                              return FadeSlideIn(
                                delayMs: index.clamp(0, 8) * 40,
                                child: Container(
                                  margin:
                                      const EdgeInsets.fromLTRB(20, 0, 20, 10),
                                  padding: const EdgeInsets.all(14),
                                  decoration: SectionStyle.decoration,
                                  child: Row(
                                    children: [
                                      AppIconBadge(
                                          icon: Icons.account_balance_rounded,
                                          color: statusColor,
                                          size: 42),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              data?.requestNumber ?? '',
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                  color: ColorRes.ink,
                                                  fontFamily: FontRes.bold,
                                                  fontSize: 14),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              (data?.createdAt ?? createdDate)
                                                  .dateParse(ddMmmmYyyyHhMmA),
                                              style: const TextStyle(
                                                  fontSize: 12,
                                                  color: ColorRes.textMuted),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          Text(
                                            "$dollar${data?.amount ?? '0'}",
                                            style: const TextStyle(
                                                fontFamily: FontRes.extraBold,
                                                fontSize: 16,
                                                color: ColorRes.ink),
                                          ),
                                          const SizedBox(height: 6),
                                          AppStatusChip(
                                            color: statusColor,
                                            label: data?.status == 0
                                                ? S.current.pending
                                                : data?.status == 1
                                                    ? S.current.complete
                                                    : S.current.reject,
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
              },
            ),
          )
        ],
      ),
    );
  }
}
