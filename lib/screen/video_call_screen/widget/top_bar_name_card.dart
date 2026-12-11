import 'dart:ui';

import 'package:doctor_flutter/screen/video_call_screen/video_call_screen_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';

class TopBarNameCard extends StatelessWidget {
  final VideoCallScreenController controller;

  const TopBarNameCard({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
          child: Container(
            height: 52,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            decoration: BoxDecoration(
              color: ColorRes.ink.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: ColorRes.white.withValues(alpha: 0.12)),
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: controller.leave,
                  icon: const Icon(Icons.arrow_back_rounded,
                      color: ColorRes.white),
                ),
                Expanded(
                  child: Text(
                    controller.appointmentChat.videoCall?.patientName ?? '',
                    maxLines: 1,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: FontRes.bold,
                      fontSize: 16,
                      color: ColorRes.white,
                    ),
                  ),
                ),
                const SizedBox(width: 48),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
