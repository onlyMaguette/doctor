import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';

class ProblemCard extends StatelessWidget {
  final String title;
  final String description;

  const ProblemCard({Key? key, required this.title, required this.description})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: SectionStyle.margin,
      padding: const EdgeInsets.all(16),
      decoration: SectionStyle.decoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: SectionStyle.title),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
                color: ColorRes.textSecondary,
                fontSize: 14,
                height: 1.5,
                fontFamily: FontRes.regular),
          ),
        ],
      ),
    );
  }
}
