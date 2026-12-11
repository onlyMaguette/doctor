import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';

class SettingsFiledTopBar extends StatelessWidget {
  final String title1;
  final String title2;

  const SettingsFiledTopBar(
      {Key? key, required this.title1, required this.title2})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title1,
            style: const TextStyle(
                fontFamily: FontRes.bold,
                color: ColorRes.ink,
                fontSize: 15.5),
          ),
          const SizedBox(
            height: 6,
          ),
          Text(
            title2,
            style: const TextStyle(color: ColorRes.textSecondary, fontSize: 13.5, height: 1.45),
          ),
        ],
      ),
    );
  }
}
