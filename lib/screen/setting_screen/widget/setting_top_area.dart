import 'package:doctor_flutter/common/ink_surface.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';

class SettingTopArea extends StatelessWidget {
  final String title;
  final String title2;
  final AlignmentGeometry alignment;
  final bool enable;
  final VoidCallback onTap;

  const SettingTopArea(
      {Key? key,
      required this.title,
      required this.title2,
      required this.alignment,
      required this.enable,
      required this.onTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: ColorRes.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: ColorRes.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                      fontFamily: FontRes.bold,
                      fontSize: 14.5,
                      color: ColorRes.ink),
                ),
                const SizedBox(
                  height: 5,
                ),
                Text(
                  title2.replaceAll('\n', ' '),
                  style: const TextStyle(
                      fontSize: 12.5,
                      height: 1.4,
                      color: ColorRes.textSecondary),
                )
              ],
            ),
          ),
          const SizedBox(width: 12),
          InkSurface(
            onTap: onTap,
            height: 30,
            width: 52,
            padding: const EdgeInsets.symmetric(horizontal: 3),
            alignment: alignment,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              gradient: enable
                  ? StyleRes.linearGradient
                  : const LinearGradient(
                      colors: [ColorRes.lightGrey, ColorRes.lightGrey],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter),
            ),
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOutCubic,
            child: Container(
              height: 24,
              width: 24,
              decoration: BoxDecoration(
                color: ColorRes.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                      color: ColorRes.ink.withValues(alpha: 0.15),
                      blurRadius: 4,
                      offset: const Offset(0, 1))
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
