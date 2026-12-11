import 'package:doctor_flutter/common/brand.dart';
import 'package:doctor_flutter/common/common_fun.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/appointment/appointment_request.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/extention.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';

class UserCard extends StatelessWidget {
  final bool isViewVisible;
  final AppointmentData? appointmentData;
  final VoidCallback onViewTap;

  const UserCard(
      {Key? key,
      this.isViewVisible = false,
      this.appointmentData,
      required this.onViewTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      decoration: StyleRes.card(radius: 20),
      child: Column(
        children: [
          Row(
            children: [
              AppAvatar(
                  name: appointmentData?.user?.fullname,
                  image: appointmentData?.user?.profileImage,
                  size: 52,
                  radius: 17),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      appointmentData?.user?.fullname ?? S.current.unKnown,
                      maxLines: 1,
                      style: const TextStyle(
                          color: ColorRes.ink,
                          fontFamily: FontRes.bold,
                          fontSize: 16,
                          overflow: TextOverflow.ellipsis),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "${appointmentData?.user?.dob == null ? '0' : CommonFun.calculateAge(appointmentData?.user?.dob ?? '')} ${S.current.years} · ${appointmentData?.user?.gender == 1 ? S.current.male : S.current.feMale}",
                      maxLines: 1,
                      style: const TextStyle(
                          fontFamily: FontRes.medium,
                          color: ColorRes.textSecondary,
                          fontSize: 13,
                          overflow: TextOverflow.ellipsis),
                    ),
                  ],
                ),
              ),
              Visibility(
                visible: isViewVisible,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(start: 8),
                  child: Material(
                    color: ColorRes.primarySoft,
                    borderRadius: BorderRadius.circular(30),
                    child: InkWell(
                      onTap: onViewTap,
                      borderRadius: BorderRadius.circular(30),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 9, horizontal: 16),
                        child: Text(
                          S.current.view,
                          style: const TextStyle(
                            color: ColorRes.primary,
                            fontFamily: FontRes.bold,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            decoration: BoxDecoration(
                color: ColorRes.background,
                borderRadius: BorderRadius.circular(12)),
            child: Row(
              children: [
                const Icon(Icons.event_rounded,
                    size: 15, color: ColorRes.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${(appointmentData?.date ?? '').appointmentDate} ${(appointmentData?.time ?? '').appointmentTime}',
                    maxLines: 1,
                    style: const TextStyle(
                        fontFamily: FontRes.semiBold,
                        color: ColorRes.textPrimary,
                        fontSize: 13,
                        overflow: TextOverflow.ellipsis),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
