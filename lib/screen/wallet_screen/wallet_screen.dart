import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/custom_ui.dart';
import 'package:doctor_flutter/common/top_bar_area.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/wallet/wallet_statement.dart';
import 'package:doctor_flutter/screen/wallet_screen/wallet_screen_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/extention.dart';
import 'package:doctor_flutter/utils/update_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(WalletScreenController());
    return Scaffold(
      backgroundColor: ColorRes.background,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TopBarArea(title: S.current.wallet),
          GetBuilder(
            init: controller,
            builder: (context) {
              return AppBalanceCard(
                label: S.current.wallet,
                amount: Text("$dollar${controller.doctorData?.wallet ?? 0}"),
                action: AppGlassButton(
                  title: S.current.withdraw,
                  icon: Icons.arrow_outward_rounded,
                  onTap: controller.onWithdrawTap,
                ),
              );
            },
          ),
          AppSectionTitle(title: S.current.statement),
          _statements(controller)
        ],
      ),
    );
  }

  Widget _statements(WalletScreenController controller) {
    return Expanded(
      child: GetBuilder(
        init: controller,
        builder: (_) {
          return controller.isLoading
              ? CustomUi.loaderWidget()
              : controller.walletData == null || controller.walletData!.isEmpty
                  ? CustomUi.noData(icon: Icons.receipt_long_rounded, size: 120)
                  : ListView.builder(
                      itemCount: controller.walletData?.length ?? 0,
                      padding: EdgeInsets.only(
                          bottom:
                              MediaQuery.paddingOf(Get.context!).bottom + 16),
                      itemBuilder: (context, index) {
                        WalletStatementData? data =
                            controller.walletData?[index];
                        return FadeSlideIn(
                          delayMs: index.clamp(0, 8) * 40,
                          child: AppTransactionTile(
                            credit: data?.crOrDr == 1,
                            title: data?.transactionId?.toUpperCase() ?? '',
                            tag: (data?.type == 0
                                    ? S.current.earning
                                    : data?.type == 1
                                        ? S.current.commission
                                        : data?.type == 2
                                            ? S.current.withdraw
                                            : data?.type == 3
                                                ? S.current.refund
                                                : S.current.reject)
                                .toUpperCase(),
                            subtitle: (data?.createdAt ?? createdDate)
                                .dateParse(eeeDdMmmYyyyHhMmA),
                            amount: '$dollar${data?.amount ?? 0}',
                          ),
                        );
                      },
                    );
        },
      ),
    );
  }
}
