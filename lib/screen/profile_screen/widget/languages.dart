import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/screen/profile_screen/profile_screen_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Languages extends StatelessWidget {
  final ProfileScreenController controller;

  const Languages({Key? key, required this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: SectionStyle.decoration,
      clipBehavior: Clip.antiAlias,
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      margin: SectionStyle.margin,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(
            height: 5,
          ),
          Text(S.current.languages, style: SectionStyle.title),
          const SizedBox(
            height: 10,
          ),
          GetBuilder(
            init: controller,
            builder: (context) {
              return Wrap(
                children: List.generate(
                  controller.doctorData?.languagesSpoken?.split(',').length ??
                      0,
                  (index) {
                    return Container(
                      margin:
                          const EdgeInsetsDirectional.only(end: 8, bottom: 8),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 7),
                      decoration: BoxDecoration(
                          color: ColorRes.primarySoft,
                          borderRadius: BorderRadius.circular(30)),
                      child: Text(
                        controller.doctorData?.languagesSpoken
                                ?.split(',')[index]
                                .toString() ??
                            '',
                        style: const TextStyle(
                            color: ColorRes.primary,
                            fontSize: 13,
                            fontFamily: FontRes.semiBold),
                      ),
                    );
                  },
                ),
              );
            },
          )
        ],
      ),
    );
  }
}
