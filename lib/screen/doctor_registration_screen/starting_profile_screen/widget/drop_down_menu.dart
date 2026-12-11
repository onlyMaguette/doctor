import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';

class DropDownMenu extends StatelessWidget {
  final List<String> items;
  final String initialValue;
  final String fontFamily;
  final Color textColor;
  final double radius;
  final Function(String? onChange) onChange;

  const DropDownMenu(
      {Key? key,
      required this.items,
      required this.initialValue,
      required this.onChange,
      this.fontFamily = FontRes.bold,
      this.textColor = ColorRes.charcoalGrey,
      this.radius = 14})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 54,
      padding: const EdgeInsetsDirectional.only(start: 16, end: 10),
      decoration: BoxDecoration(
          color: ColorRes.aquaHaze,
          border: Border.all(color: ColorRes.border),
          borderRadius: BorderRadius.circular(radius)),
      child: DropdownButton<String>(
        value: initialValue,
        isExpanded: true,
        alignment: AlignmentDirectional.centerStart,
        borderRadius: BorderRadius.circular(16),
        dropdownColor: ColorRes.white,
        icon: const Icon(Icons.keyboard_arrow_down_rounded,
            color: ColorRes.textMuted, size: 26),
        onChanged: onChange,
        items: items
            .map<DropdownMenuItem<String>>(
                (String value) => DropdownMenuItem<String>(
                      value: value,
                      child: Text(
                        value,
                        style: TextStyle(
                            fontFamily: fontFamily,
                            color: textColor,
                            fontSize: 15),
                      ),
                    ))
            .toList(),
        underline: const SizedBox(),
      ),
    );
  }
}
