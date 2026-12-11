import 'package:doctor_flutter/common/top_bar_area.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:doctor_flutter/screen/languages_screen/languages_screen_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LanguagesScreen extends StatelessWidget {
  const LanguagesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LanguagesScreenController());
    return Scaffold(
      backgroundColor: ColorRes.background,
      body: GetBuilder(
          init: controller,
          builder: (_) {
            return Column(
              children: [
                TopBarArea(title: S.current.languages),
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.fromLTRB(
                        20, 16, 20, MediaQuery.paddingOf(context).bottom + 20),
                    children: [
                      Material(
                        color: ColorRes.white,
                        shape: SectionStyle.shape,
                        clipBehavior: Clip.antiAlias,
                        child: RadioGroup<int>(
                          groupValue: controller.value,
                          onChanged: controller.onLanguageChange,
                          child: Column(
                            children: List.generate(controller.languages.length,
                                (index) {
                              final bool selected = controller.value == index;
                              return Column(
                                children: [
                                  if (index != 0)
                                    const Divider(
                                        height: 1,
                                        indent: 16,
                                        endIndent: 16,
                                        color: ColorRes.border),
                                  RadioListTile(
                                    value: index,
                                    controlAffinity:
                                        ListTileControlAffinity.trailing,
                                    contentPadding:
                                        const EdgeInsetsDirectional.only(
                                            start: 16, end: 8),
                                    tileColor:
                                        selected ? ColorRes.primarySoft : null,
                                    title: Text(controller.languages[index],
                                        style: TextStyle(
                                            color: selected
                                                ? ColorRes.primaryDark
                                                : ColorRes.ink,
                                            fontFamily: FontRes.semiBold,
                                            fontSize: 15)),
                                    subtitle:
                                        Text(controller.subLanguage[index],
                                            style: const TextStyle(
                                              color: ColorRes.textMuted,
                                              fontFamily: FontRes.regular,
                                              fontSize: 13,
                                            )),
                                  ),
                                ],
                              );
                            }),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            );
          }),
    );
  }
}

// class RadioListBuilder extends StatefulWidget {
//   final int num;
//
//   const RadioListBuilder({Key? key, required this.num}) : super(key: key);
//
//   @override
//   RadioListBuilderState createState() {
//     return RadioListBuilderState();
//   }
// }
//
// class RadioListBuilderState extends State<RadioListBuilder> {
//   int? value;
//
//   @override
//   Widget build(BuildContext context) {
//     return
//   }
// }
