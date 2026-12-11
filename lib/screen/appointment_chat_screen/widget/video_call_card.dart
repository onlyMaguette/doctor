import 'package:doctor_flutter/common/ink_surface.dart';
import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/chat/appointment_chat.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/extention.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/update_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VideoCallCard extends StatelessWidget {
  final AppointmentChat data;
  final Function(AppointmentChat data) onJoinMeeting;

  const VideoCallCard(
      {Key? key, required this.data, required this.onJoinMeeting})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxWidth: Get.width / 1.4,
      ),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: ColorRes.white,
        border: Border.all(color: ColorRes.border),
        borderRadius: BorderRadius.circular(20),
        boxShadow: StyleRes.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppIconBadge(icon: Icons.videocam_rounded, size: 40),
                const SizedBox(height: 10),
                RichText(
                  text: TextSpan(
                    text: S.current.video.toUpperCase(),
                    style: const TextStyle(
                        color: ColorRes.ink,
                        fontFamily: FontRes.extraBold,
                        fontSize: 14),
                    children: [
                      TextSpan(
                        text: " ${S.current.consultation}",
                        style: const TextStyle(
                            color: ColorRes.ink,
                            fontFamily: FontRes.medium,
                            fontSize: 13,
                            letterSpacing: 0.5),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 7,
                ),
                Text(
                  '${data.senderUser?.name} ${S.current.isAskingYouToJoinEtc} ',
                  style: const TextStyle(
                      color: ColorRes.textSecondary,
                      fontSize: 13.5,
                      height: 1.45),
                ),
                const SizedBox(
                  height: 7,
                ),
                Text(
                  (data.videoCall?.time ?? milliDate)
                      .dateMilliFormat(ddMmmYyyyDesHhMmA),
                  style: const TextStyle(
                      color: ColorRes.primary,
                      fontFamily: FontRes.semiBold,
                      fontSize: 12.5),
                ),
              ],
            ),
          ),
          InkSurface(
            onTap: () => onJoinMeeting(data),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
                gradient: data.videoCall?.isStarted == true
                    ? const LinearGradient(
                        colors: [ColorRes.mediumGreen, ColorRes.irishGreen])
                    : null,
                color: data.videoCall?.isStarted == true
                    ? null
                    : ColorRes.whiteSmoke),
            alignment: Alignment.center,
            child: Text(
              (data.videoCall?.isStarted == true
                      ? S.current.joinMeeting
                      : S.current.endMeeting)
                  .toUpperCase(),
              style: TextStyle(
                  color: data.videoCall?.isStarted == true
                      ? ColorRes.white
                      : ColorRes.textMuted,
                  fontSize: 13,
                  letterSpacing: 0.6,
                  fontFamily: FontRes.bold),
            ),
          )
        ],
      ),
    );
  }
}
