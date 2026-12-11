import 'package:doctor_flutter/utils/style_res.dart';
import 'package:doctor_flutter/common/custom_ui.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/doctorProfile/registration/registration.dart';
import 'package:doctor_flutter/screen/services_screen/services_screen_controller.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:flutter/material.dart';

class ListTileWithMoreButton extends StatelessWidget {
  final List<Services>? data;
  final ServicesScreenController controller;
  final int screenType;
  final String noData;

  const ListTileWithMoreButton(
      {Key? key,
      this.data,
      required this.controller,
      required this.screenType,
      required this.noData})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: data == null || data!.isEmpty
          ? CustomUi.noData(message: noData)
          : ListView.builder(
              itemCount: data?.length,
              padding: EdgeInsets.only(
                  top: 4, bottom: MediaQuery.paddingOf(context).bottom + 96),
              primary: false,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                Services? services = data?[index];
                return Container(
                  decoration: SectionStyle.decoration,
                  padding: const EdgeInsets.fromLTRB(16, 6, 4, 6),
                  margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                  constraints: const BoxConstraints(minHeight: 56),
                  child: Row(
                    children: [
                      Container(
                        height: 8,
                        width: 8,
                        decoration: const BoxDecoration(
                            color: ColorRes.primary, shape: BoxShape.circle),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          services?.title ?? '',
                          style: const TextStyle(
                              fontSize: 14,
                              height: 1.4,
                              fontFamily: 'medium',
                              color: ColorRes.textPrimary),
                        ),
                      ),
                      PopUpMenuCustom(
                          services: services,
                          controller: controller,
                          screenType: screenType)
                    ],
                  ),
                );
              },
            ),
    );
  }
}

class PopUpMenuCustom extends StatelessWidget {
  final Services? services;
  final ServicesScreenController controller;
  final int screenType;

  const PopUpMenuCustom(
      {Key? key,
      this.services,
      required this.controller,
      required this.screenType})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
      icon: const Icon(Icons.more_vert_rounded, color: ColorRes.textMuted),
      onSelected: (value) {
        controller.serviceController =
            TextEditingController(text: services?.title ?? '');
        if (value == 0) {
          controller.onServiceSheetOpen(
              apiType: 2,
              id: services?.id,
              isAdd: false,
              screenType: screenType);
        } else {
          controller.onAddBtnTap(
              apiType: 3, id: services?.id, screenType: screenType);
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 0,
          child: Row(children: [
            const Icon(Icons.edit_rounded, size: 18, color: ColorRes.primary),
            const SizedBox(width: 10),
            Text(S.current.edit),
          ]),
        ),
        PopupMenuItem(
          value: 1,
          child: Row(children: [
            const Icon(Icons.delete_outline_rounded,
                size: 18, color: ColorRes.danger),
            const SizedBox(width: 10),
            Text(S.current.delete,
                style: const TextStyle(color: ColorRes.danger)),
          ]),
        ),
      ],
    );
  }
}
