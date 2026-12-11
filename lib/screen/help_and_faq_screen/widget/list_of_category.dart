import 'package:doctor_flutter/model/global/faq_cat.dart';
import 'package:doctor_flutter/screen/help_and_faq_screen/help_and_faq_screen_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ListOfCategory extends StatelessWidget {
  final HelpAndFaqScreenController controller;

  const ListOfCategory({Key? key, required this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: controller,
      builder: (c) {
        return Container(
          height: 44,
          margin: const EdgeInsets.symmetric(vertical: 14),
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: controller.faqData?.length ?? 0,
            itemBuilder: (context, index) {
              FaqCatData? data = controller.faqData?[index];
              return GestureDetector(
                onTap: () {
                  controller.onCategoryChange(index);
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: controller.selectedCategory == index
                        ? StyleRes.linearGradient
                        : null,
                    color: controller.selectedCategory == index
                        ? null
                        : ColorRes.white,
                    border: controller.selectedCategory == index
                        ? null
                        : Border.all(color: ColorRes.border),
                    boxShadow: controller.selectedCategory == index
                        ? StyleRes.primaryShadow
                        : null,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    data?.title ?? '',
                    style: TextStyle(
                      fontSize: 14,
                      fontFamily: FontRes.semiBold,
                      color: controller.selectedCategory == index
                          ? ColorRes.white
                          : ColorRes.textSecondary,
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
