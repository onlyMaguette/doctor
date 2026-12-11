import 'dart:convert';

import 'package:doctor_flutter/common/animate_expansion.dart';
import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/common_fun.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/appointment/appointment_request.dart';
import 'package:doctor_flutter/model/custom/order_summary.dart';
import 'package:doctor_flutter/model/global/taxes.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/update_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AppointmentDetailCard extends StatelessWidget {
  final AppointmentData? data;
  final bool? isExpand;
  final Function(bool value) onExpandTap;

  const AppointmentDetailCard({
    Key? key,
    this.data,
    this.isExpand,
    required this.onExpandTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    OrderSummary? summary =
        OrderSummary.fromJson(jsonDecode(data?.orderSummary ?? ''));
    return Container(
      margin: SectionStyle.margin,
      clipBehavior: Clip.antiAlias,
      decoration: SectionStyle.decoration,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 14, 10, 14),
            child: Row(
              children: [
                Expanded(
                    child: AppointmentCardFiled(
                        icon: Icons.event_rounded,
                        title: S.current.date,
                        desc: CommonFun.dateFormat(data?.date, 2))),
                Expanded(
                    child: AppointmentCardFiled(
                        icon: Icons.schedule_rounded,
                        title: S.current.time,
                        desc: CommonFun.convert24HoursInto12Hours(data?.time))),
                Expanded(
                    child: AppointmentCardFiled(
                        icon: data?.type == 0
                            ? Icons.videocam_rounded
                            : Icons.local_hospital_rounded,
                        title: S.current.type,
                        desc: data?.type == 0
                            ? S.current.online
                            : S.current.atClinic)),
              ],
            ),
          ),
          const Divider(height: 1),
          AnimatedExpansion(
            expand: data?.status == 2 ? (isExpand ?? false) : true,
            child: Column(
              children: [
                const SizedBox(height: 6),

                /// Service change amount
                _paymentFiled(
                    title: S.current.consultationCharge,
                    amount: summary.serviceAmount ?? 0),
                const SizedBox(
                  height: 3,
                ),

                /// Coupon Discount Amount
                Visibility(
                  visible: summary.couponApply == 1,
                  child: _paymentFiled(
                      title: S.current.couponDiscount,
                      amount: summary.discountAmount ?? 0,
                      isCouponCodeVisible: true,
                      couponCode: summary.coupon?.coupon,
                      isCloseBtnVisible: true),
                ),
                const SizedBox(
                  height: 3,
                ),

                /// Taxable Amount
                _paymentFiled(
                    title: S.current.subTotal, amount: summary.subtotal ?? 0),
                const SizedBox(
                  height: 3,
                ),

                /// All taxes separate amount
                Visibility(
                  visible: summary.taxes != null,
                  child: ListView.builder(
                    primary: false,
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    itemCount: summary.taxes?.length,
                    itemBuilder: (context, index) {
                      Taxes? tax = summary.taxes?[index];
                      return Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                RichText(
                                  text: TextSpan(
                                    text: '${tax?.taxTitle} ',
                                    style: const TextStyle(
                                        fontFamily: FontRes.medium,
                                        color: ColorRes.textSecondary,
                                        fontSize: 14),
                                    children: <TextSpan>[
                                      TextSpan(
                                          text: tax?.type == 0
                                              ? '(${tax?.value ?? ''}$percentage)'
                                              : '',
                                          style: const TextStyle(
                                              fontFamily: FontRes.bold,
                                              color: ColorRes.primary,
                                              fontSize: 12)),
                                    ],
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  '$dollar${NumberFormat(numberFormat).format(tax?.taxAmount ?? 0)}',
                                  style: const TextStyle(
                                      fontFamily: FontRes.semiBold,
                                      fontSize: 14.5,
                                      color: ColorRes.textPrimary),
                                )
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                /// payable amount
                Container(
                  margin: const EdgeInsets.fromLTRB(12, 6, 12, 12),
                  decoration: BoxDecoration(
                    color: ColorRes.primarySoft,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: _paymentFiled(
                      title: S.current.payableAmount,
                      amount: summary.payableAmount ?? 0,
                      total: true),
                ),
              ],
            ),
          ),
          Visibility(
            visible: data?.status == 2,
            child: Theme(
              data: Theme.of(context).copyWith(
                dividerColor: Colors.transparent,
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(15),
                ),
                child: ListTileTheme(
                  dense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 0,
                    horizontal: 0,
                  ),
                  child: ExpansionTile(
                    trailing: const SizedBox(width: 30),
                    expandedAlignment: Alignment.center,
                    maintainState: false,
                    onExpansionChanged: onExpandTap,
                    title: Center(
                      child: AnimatedRotation(
                        turns: (isExpand ?? false) ? 0.5 : 0,
                        duration: const Duration(milliseconds: 250),
                        child: const Icon(Icons.keyboard_arrow_down_rounded,
                            color: ColorRes.primary, size: 26),
                      ),
                    ),
                    tilePadding: EdgeInsets.zero,
                    collapsedBackgroundColor: ColorRes.snowDrift,
                    backgroundColor: ColorRes.snowDrift,
                    iconColor: ColorRes.davyGrey,
                    childrenPadding: EdgeInsets.zero,
                    leading: const SizedBox(),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _paymentFiled(
      {required String title,
      required num amount,
      String? couponCode,
      bool isCouponCodeVisible = false,
      bool isCloseBtnVisible = false,
      bool total = false}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: total ? 14 : 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontFamily: total ? FontRes.bold : FontRes.medium,
                    fontSize: total ? 15 : 14,
                    color: total ? ColorRes.ink : ColorRes.textSecondary,
                  ),
                ),
              ),
              Text(
                '${isCouponCodeVisible == true ? '-' : ''}$dollar${NumberFormat(numberFormat).format(amount)}',
                style: TextStyle(
                    fontFamily: total ? FontRes.extraBold : FontRes.semiBold,
                    fontSize: total ? 18 : 14.5,
                    color: total
                        ? ColorRes.primary
                        : (isCouponCodeVisible
                            ? ColorRes.success
                            : ColorRes.textPrimary)),
              )
            ],
          ),
          Visibility(
            visible: isCouponCodeVisible,
            child: const SizedBox(
              height: 10,
            ),
          ),
          Visibility(
            visible: isCouponCodeVisible,
            child: FittedBox(
              child: Container(
                decoration: BoxDecoration(
                    color: ColorRes.successSoft,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                        color: ColorRes.success.withValues(alpha: 0.3))),
                child: Row(
                  children: [
                    Container(
                      height: 30,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      alignment: Alignment.center,
                      child: Text(
                        '$couponCode'.toUpperCase(),
                        style: const TextStyle(
                            color: ColorRes.success,
                            fontFamily: FontRes.bold,
                            fontSize: 12.5,
                            letterSpacing: 0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AppointmentCardFiled extends StatelessWidget {
  final String title;
  final String desc;
  final IconData? icon;

  const AppointmentCardFiled(
      {Key? key, required this.title, required this.desc, this.icon})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (icon != null) ...[
          AppIconBadge(icon: icon!, size: 38),
          const SizedBox(height: 8),
        ],
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
              fontSize: 12,
              color: ColorRes.textMuted,
              fontFamily: FontRes.medium),
        ),
        const SizedBox(height: 3),
        Text(
          desc,
          maxLines: 1,
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
              fontSize: 13.5, color: ColorRes.ink, fontFamily: FontRes.bold),
        ),
      ],
    );
  }
}
