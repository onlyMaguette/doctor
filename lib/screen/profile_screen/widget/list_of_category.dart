import 'package:doctor_flutter/screen/profile_screen/profile_screen_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';

class ListOfCategory extends StatelessWidget {
  final ProfileScreenController controller;

  const ListOfCategory({Key? key, required this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      margin: const EdgeInsets.only(top: 8, bottom: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: controller.list.length,
        itemBuilder: (context, index) {
          final selected = controller.selectedCategory == index;
          return Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: GestureDetector(
              onTap: () => controller.onCategoryChange(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                padding: const EdgeInsets.symmetric(horizontal: 18),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: selected ? StyleRes.linearGradient : null,
                  color: selected ? null : ColorRes.whiteSmoke,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: selected ? StyleRes.primaryShadow : null,
                ),
                child: Text(
                  controller.list[index],
                  style: TextStyle(
                    color: selected ? ColorRes.white : ColorRes.textSecondary,
                    fontFamily: selected ? FontRes.bold : FontRes.semiBold,
                    fontSize: 13.5,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
