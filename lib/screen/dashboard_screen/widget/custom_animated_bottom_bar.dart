import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomAnimatedBottomBar extends StatelessWidget {
  const CustomAnimatedBottomBar({
    Key? key,
    this.selectedIndex = 0,
    this.showElevation = true,
    this.backgroundColor,
    this.containerHeight = 50,
    this.animationDuration = const Duration(milliseconds: 250),
    this.mainAxisAlignment = MainAxisAlignment.spaceBetween,
    required this.items,
    required this.onItemSelected,
    this.curve = Curves.linear,
  })  : assert(items.length >= 2 && items.length <= 5),
        super(key: key);

  final int selectedIndex;
  final Color? backgroundColor;
  final bool showElevation;
  final Duration animationDuration;
  final List<BottomNavyBarItem> items;
  final ValueChanged<int> onItemSelected;
  final MainAxisAlignment mainAxisAlignment;
  final double containerHeight;
  final Curve curve;

  @override
  Widget build(BuildContext context) {
    // La barre gère elle-même la zone de sécurité basse (Home Indicator /
    // barre de navigation Android). Le Scaffold retire alors cette marge du
    // contenu, ce qui évite tout double espacement.
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? ColorRes.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
        boxShadow: [
          if (showElevation)
            BoxShadow(
              color: const Color(0xff1E3A66).withValues(alpha: 0.08),
              blurRadius: 24,
              offset: const Offset(0, -6),
            ),
        ],
      ),
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: 6),
        child: Container(
          width: double.infinity,
          height: containerHeight + 12,
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: items.map((item) {
              var index = items.indexOf(item);
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  if (index != selectedIndex) HapticFeedback.selectionClick();
                  onItemSelected(index);
                },
                child: _ItemWidget(
                  item: item,
                  isSelected: index == selectedIndex,
                  backgroundColor: ColorRes.white,
                  animationDuration: animationDuration,
                  curve: curve,
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

class _ItemWidget extends StatelessWidget {
  final bool isSelected;
  final BottomNavyBarItem item;
  final Color backgroundColor;
  final Duration animationDuration;
  final Curve curve;

  const _ItemWidget({
    Key? key,
    required this.isSelected,
    required this.item,
    required this.backgroundColor,
    required this.animationDuration,
    this.curve = Curves.linear,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      selected: isSelected,
      child: AnimatedContainer(
        height: double.maxFinite,
        duration: animationDuration,
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.symmetric(horizontal: isSelected ? 14 : 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: isSelected ? ColorRes.primarySoft : ColorRes.transparent,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            AnimatedScale(
              scale: isSelected ? 1.0 : 0.92,
              duration: animationDuration,
              curve: Curves.easeOutBack,
              child: SizedBox(height: 26, child: Center(child: item.image)),
            ),
            AnimatedSize(
              duration: animationDuration,
              curve: Curves.easeOutCubic,
              child: isSelected
                  ? Padding(
                      padding: const EdgeInsetsDirectional.only(start: 8),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 96),
                        child: DefaultTextStyle.merge(
                          style: const TextStyle(
                              color: ColorRes.primary,
                              fontFamily: FontRes.bold,
                              fontSize: 13),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: item.textAlign,
                          child: item.title,
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}

class BottomNavyBarItem {
  BottomNavyBarItem({
    required this.image,
    required this.title,
    this.textAlign,
  });

  final Widget image;
  final Widget title;
  final TextAlign? textAlign;
}
