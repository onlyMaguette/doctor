import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';

class PreviousAppointment extends StatelessWidget {
  final String title;
  final String description;
  final bool isDescription;
  final VoidCallback onTap;

  const PreviousAppointment(
      {Key? key,
      required this.title,
      required this.description,
      this.isDescription = false,
      required this.onTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: SectionStyle.margin,
      decoration: SectionStyle.decoration,
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                AppIconBadge(
                    icon: isDescription
                        ? Icons.history_rounded
                        : Icons.medication_rounded,
                    size: 40),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                            color: ColorRes.ink,
                            fontFamily: FontRes.bold,
                            fontSize: 14.5),
                      ),
                      Visibility(
                        visible: isDescription,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 3),
                          child: Text(
                            description,
                            style: const TextStyle(
                                fontFamily: FontRes.regular,
                                fontSize: 12.5,
                                color: ColorRes.textSecondary),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Icon(
                  Directionality.of(context) == TextDirection.rtl
                      ? Icons.chevron_left_rounded
                      : Icons.chevron_right_rounded,
                  size: 24,
                  color: ColorRes.textMuted,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
