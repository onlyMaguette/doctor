import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

class SelectMonthDialog extends StatefulWidget {
  final Function(int month, int year) onDoneClick;
  final int? month;
  final int? year;

  const SelectMonthDialog({
    Key? key,
    required this.onDoneClick,
    this.month,
    this.year,
  }) : super(key: key);

  @override
  State<SelectMonthDialog> createState() => _SelectMonthDialogState();
}

class _SelectMonthDialogState extends State<SelectMonthDialog> {
  int selectedIndex = 0;
  int year = DateTime.now().year;
  int currentYear = DateTime.now().year;
  List<String> months = [
    S.current.jan,
    S.current.feb,
    S.current.mar,
    S.current.apr,
    S.current.may,
    S.current.jun,
    S.current.jul,
    S.current.aug,
    S.current.sep,
    S.current.oct,
    S.current.nov,
    S.current.dec,
  ];

  @override
  void initState() {
    selectedIndex = widget.month != null ? widget.month! - 1 : 0;
    year = widget.year ?? DateTime.now().year;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Wrap(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.fromLTRB(18, 20, 18, 18),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          S.of(context).selectMonth,
                          style: const TextStyle(
                              color: ColorRes.ink,
                              fontSize: 18,
                              fontFamily: FontRes.bold),
                        ),
                      ),
                      InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () {
                          year--;
                          if (year >= currentYear) {
                            setState(() {});
                          } else {
                            year++;
                          }
                        },
                        child: Icon(
                          Directionality.of(context) == TextDirection.rtl
                              ? Icons.keyboard_arrow_right_rounded
                              : Icons.keyboard_arrow_left_rounded,
                          color: ColorRes.primary,
                          size: 26,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          year.toString(),
                          style: const TextStyle(
                            color: ColorRes.ink,
                            fontFamily: FontRes.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                      InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () {
                          year++;
                          if (year <= currentYear + 1) {
                            setState(() {});
                          } else {
                            year--;
                          }
                        },
                        child: RotatedBox(
                          quarterTurns: 2,
                          child: Icon(
                            Directionality.of(context) == TextDirection.rtl
                                ? Icons.keyboard_arrow_right_rounded
                                : Icons.keyboard_arrow_left_rounded,
                            color: ColorRes.primary,
                            size: 26,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  GridView(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      childAspectRatio: 1 / .62,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                    ),
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: List.generate(
                      months.length,
                      (index) => InkWell(
                        onTap: () {
                          selectedIndex = index;
                          setState(() {});
                        },
                        borderRadius: BorderRadius.circular(14),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          decoration: BoxDecoration(
                            gradient: selectedIndex == index
                                ? StyleRes.linearGradient
                                : null,
                            color: selectedIndex == index
                                ? null
                                : ColorRes.whiteSmoke,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Center(
                            child: Text(
                              months[index],
                              style: TextStyle(
                                color: selectedIndex == index
                                    ? ColorRes.white
                                    : ColorRes.textSecondary,
                                fontFamily: FontRes.semiBold,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            Get.back();
                          },
                          style: OutlinedButton.styleFrom(
                              minimumSize: const Size(0, 50),
                              foregroundColor: ColorRes.textSecondary),
                          child: Text(S.of(context).cancel),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton(
                          onPressed: () {
                            widget.onDoneClick(selectedIndex + 1, year);
                            Get.back();
                          },
                          style: FilledButton.styleFrom(
                              minimumSize: const Size(0, 50)),
                          child: Text(S.of(context).done),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
