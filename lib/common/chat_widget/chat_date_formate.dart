import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/extention.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/update_res.dart';
import 'package:flutter/material.dart';

class ChatDateFormat extends StatelessWidget {
  final String? time;

  const ChatDateFormat({Key? key, required this.time}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 4, bottom: 12, left: 4, right: 4),
      child: Text(
        (time ?? milliDate).dateMilliFormat(ddMmmYyyyHhMmA),
        style: const TextStyle(
          fontFamily: FontRes.medium,
          fontSize: 10.5,
          color: ColorRes.textMuted,
        ),
      ),
    );
  }
}
