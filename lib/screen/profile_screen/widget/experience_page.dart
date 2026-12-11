import 'package:doctor_flutter/common/custom_ui.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/doctorProfile/registration/registration.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';

class ExperiencePage extends StatelessWidget {
  final DoctorData? doctorData;

  const ExperiencePage({
    Key? key,
    this.doctorData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return doctorData?.experience == null || doctorData!.experience!.isEmpty
        ? CustomUi.noDataImage(
            message: S.current.nothingToShow,
            icon: Icons.work_history_rounded,
            size: 100)
        : ListView.builder(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            shrinkWrap: true,
            primary: false,
            itemCount: doctorData?.experience?.length,
            itemBuilder: (context, index) => _TimelineTile(
              text: doctorData?.experience?[index].title ?? S.current.noData,
              icon: Icons.work_rounded,
              isLast: index == (doctorData?.experience?.length ?? 1) - 1,
            ),
          );
  }
}

/// Élément de frise chronologique (expérience, distinctions).
class _TimelineTile extends StatelessWidget {
  final String text;
  final IconData icon;
  final bool isLast;

  const _TimelineTile(
      {required this.text, required this.icon, required this.isLast});

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              Container(
                height: 34,
                width: 34,
                decoration: BoxDecoration(
                    color: ColorRes.primarySoft,
                    borderRadius: BorderRadius.circular(11)),
                child: Icon(icon, size: 17, color: ColorRes.primary),
              ),
              if (!isLast)
                Expanded(
                    child: Container(
                        width: 2,
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        color: ColorRes.border)),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 7, bottom: 20),
              child: Text(
                text,
                style: const TextStyle(
                    color: ColorRes.textPrimary,
                    fontSize: 14,
                    height: 1.45,
                    fontFamily: FontRes.medium),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
