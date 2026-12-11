import 'package:doctor_flutter/common/animate_expansion.dart';
import 'package:doctor_flutter/common/common_fun.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/appointment/appointment_request.dart';
import 'package:doctor_flutter/screen/accept_reject_screen/widget/appointment_detail_card.dart';
import 'package:doctor_flutter/screen/request_screen/widget/request_card.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';

class AppointmentDetailList extends StatelessWidget {
  final AppointmentData? appointmentData;

  const AppointmentDetailList({Key? key, this.appointmentData})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ListTileTheme(
        dense: true,
        contentPadding: const EdgeInsets.all(0),
        child: ExpansionTile(
          leading: const Icon(Icons.event_note_rounded,
              color: ColorRes.primary, size: 20),
          title: Text(
            S.current.appointmentDetails,
            style: const TextStyle(
                color: ColorRes.ink,
                fontSize: 14,
                fontFamily: FontRes.semiBold),
          ),
          collapsedBackgroundColor: ColorRes.snowDrift,
          iconColor: ColorRes.primary,
          collapsedIconColor: ColorRes.textMuted,
          backgroundColor: ColorRes.snowDrift,
          shape: const Border(bottom: BorderSide(color: ColorRes.border)),
          collapsedShape:
              const Border(bottom: BorderSide(color: ColorRes.border)),
          tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
          children: [
            AnimatedExpansion(
              expand: true,
              child: Column(
                children: [
                  UserCard(
                    onViewTap: () {},
                    appointmentData: appointmentData,
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
                    margin: const EdgeInsets.fromLTRB(20, 6, 20, 14),
                    decoration: BoxDecoration(
                        color: ColorRes.white,
                        border: Border.all(color: ColorRes.border),
                        borderRadius: BorderRadius.circular(18)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        AppointmentCardFiled(
                            title: S.current.date,
                            desc:
                                CommonFun.dateFormat(appointmentData?.date, 2)),
                        AppointmentCardFiled(
                            title: S.current.time,
                            desc: CommonFun.convert24HoursInto12Hours(
                                appointmentData?.time)),
                        AppointmentCardFiled(
                            title: S.current.type,
                            desc: appointmentData?.type == 0
                                ? S.current.online
                                : S.current.atClinic),
                      ],
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
