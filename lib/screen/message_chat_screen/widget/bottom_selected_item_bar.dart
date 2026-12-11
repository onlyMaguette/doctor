import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomSelectedItemBar extends StatelessWidget {
  final VoidCallback onBackTap;
  final int selectedItemCount;
  final VoidCallback onItemDelete;

  const BottomSelectedItemBar(
      {Key? key,
      required this.onBackTap,
      required this.selectedItemCount,
      required this.onItemDelete})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width,
      color: ColorRes.white,
      child: SafeArea(
        bottom: false,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Align(
              alignment: Directionality.of(context) == TextDirection.rtl
                  ? Alignment.centerRight
                  : Alignment.centerLeft,
              child: AppCircleButton(
                icon: Icons.close_rounded,
                onTap: onBackTap,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder:
                      (Widget child, Animation<double> animation) {
                    return ScaleTransition(scale: animation, child: child);
                  },
                  child: Text(
                    '$selectedItemCount\t\t',
                    key: ValueKey<int>(selectedItemCount),
                    style: const TextStyle(
                      fontFamily: FontRes.semiBold,
                      fontSize: 15,
                      color: ColorRes.ink,
                    ),
                  ),
                ),
                Text(
                  S.current.selectMsg,
                  style: const TextStyle(
                      fontSize: 15,
                      color: ColorRes.ink,
                      fontFamily: FontRes.semiBold),
                ),
              ],
            ),
            Align(
              alignment: Directionality.of(context) == TextDirection.rtl
                  ? Alignment.centerLeft
                  : Alignment.centerRight,
              child: AppCircleButton(
                icon: Icons.delete_outline_rounded,
                background: ColorRes.dangerSoft,
                iconColor: ColorRes.danger,
                onTap: onItemDelete,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
