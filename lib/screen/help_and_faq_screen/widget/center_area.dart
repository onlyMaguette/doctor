import 'package:doctor_flutter/model/global/faq_cat.dart';
import 'package:doctor_flutter/screen/help_and_faq_screen/help_and_faq_screen_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CenterArea extends StatelessWidget {
  final HelpAndFaqScreenController controller;

  const CenterArea({Key? key, required this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: controller,
      builder: (controller) {
        return Expanded(
          child: ListView.builder(
            padding: EdgeInsets.fromLTRB(
                20, 4, 20, MediaQuery.paddingOf(context).bottom + 20),
            itemCount:
                controller.faqData?[controller.selectedCategory].faqs?.length,
            itemBuilder: (context, index) {
              Faqs? data =
                  controller.faqData?[controller.selectedCategory].faqs?[index];
              return Container(
                decoration: SectionStyle.decoration,
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 30,
                      width: 30,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: ColorRes.primarySoft,
                          borderRadius: BorderRadius.circular(10)),
                      child: const Icon(Icons.help_outline_rounded,
                          size: 18, color: ColorRes.primary),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            data?.question ?? '',
                            style: const TextStyle(
                                fontSize: 15,
                                height: 1.35,
                                color: ColorRes.ink,
                                fontFamily: FontRes.bold),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            data?.answer ?? '',
                            style: const TextStyle(
                                fontSize: 14,
                                height: 1.5,
                                color: ColorRes.textSecondary,
                                fontFamily: FontRes.regular),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
