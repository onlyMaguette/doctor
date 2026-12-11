import 'dart:ui';

import 'package:doctor_flutter/screen/video_call_screen/video_call_screen_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';

class BottomButtonArea extends StatelessWidget {
  final VideoCallScreenController controller;

  const BottomButtonArea({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 4),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(40),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              decoration: BoxDecoration(
                color: ColorRes.ink.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(40),
                border:
                    Border.all(color: ColorRes.white.withValues(alpha: 0.12)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _CallButton(
                    onTap: controller.muteUnMute,
                    icon: controller.isMuted
                        ? Icons.keyboard_voice_rounded
                        : Icons.mic_off_rounded,
                    background: ColorRes.white.withValues(alpha: 0.16),
                    iconColor: ColorRes.white,
                  ),
                  _CallButton(
                    onTap: controller.videoDisable,
                    icon: controller.isVideo
                        ? Icons.videocam_rounded
                        : Icons.videocam_off_rounded,
                    gradient: StyleRes.linearGradient,
                    iconColor: ColorRes.white,
                    size: 62,
                  ),
                  _CallButton(
                    onTap: controller.leave,
                    icon: Icons.call_end_rounded,
                    background: ColorRes.danger,
                    iconColor: ColorRes.white,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CallButton extends StatelessWidget {
  final VoidCallback onTap;
  final IconData icon;
  final Color? background;
  final Gradient? gradient;
  final Color iconColor;
  final double size;

  const _CallButton({
    required this.onTap,
    required this.icon,
    this.background,
    this.gradient,
    required this.iconColor,
    this.size = 52,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Ink(
          height: size,
          width: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: background,
            gradient: gradient,
          ),
          child: Icon(icon, color: iconColor, size: size * 0.44),
        ),
      ),
    );
  }
}
