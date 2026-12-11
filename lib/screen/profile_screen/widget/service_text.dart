import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/doctorProfile/registration/registration.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';

class ServiceText extends StatelessWidget {
  final int? itemCount;
  final List<Services>? services;

  const ServiceText({Key? key, required this.itemCount, required this.services})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      primary: false,
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      itemCount: itemCount,
      itemBuilder: (context, index) {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: ColorRes.border)),
          ),
          child: Row(
            children: [
              Container(
                height: 22,
                width: 22,
                decoration: const BoxDecoration(
                    color: ColorRes.primarySoft, shape: BoxShape.circle),
                child: const Icon(Icons.check_rounded,
                    size: 14, color: ColorRes.primary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  services?[index].title ?? S.current.noData,
                  style: const TextStyle(
                      fontSize: 14,
                      fontFamily: FontRes.medium,
                      color: ColorRes.textPrimary),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class ServiceHeading extends StatelessWidget {
  final String heading;
  final VoidCallback onManageTap;
  final bool isManageVisible;

  const ServiceHeading(
      {Key? key,
      required this.heading,
      required this.onManageTap,
      required this.isManageVisible})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 10, 12),
      child: Row(
        children: [
          Expanded(child: Text(heading, style: SectionStyle.title)),
          Visibility(
            visible: isManageVisible,
            child: TextButton.icon(
              onPressed: onManageTap,
              style: TextButton.styleFrom(
                visualDensity: VisualDensity.compact,
                padding: const EdgeInsets.symmetric(horizontal: 10),
              ),
              icon: const Icon(Icons.edit_rounded, size: 16),
              label: Text(
                S.current.manage,
                style: const TextStyle(
                    fontFamily: FontRes.semiBold, fontSize: 13.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
