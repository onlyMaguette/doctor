import 'package:doctor_flutter/common/custom_ui.dart';
import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/doctorProfile/registration/registration.dart';
import 'package:doctor_flutter/utils/asset_res.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:flutter/material.dart';

class AwardPage extends StatelessWidget {
  final DoctorData? doctorData;

  const AwardPage({
    Key? key,
    this.doctorData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return doctorData?.awards == null || doctorData!.awards!.isEmpty
        ? CustomUi.noDataImage(icon: Icons.emoji_events_rounded, size: 100)
        : ListView.builder(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            shrinkWrap: true,
            primary: false,
            itemCount: doctorData?.awards?.length,
            itemBuilder: (context, index) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: ColorRes.warningSoft.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    height: 34,
                    width: 34,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                        color: ColorRes.white,
                        borderRadius: BorderRadius.circular(11)),
                    child: Image.asset(AssetRes.award),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      doctorData?.awards?[index].title ?? S.current.noData,
                      style: const TextStyle(
                          color: ColorRes.textPrimary,
                          fontSize: 14,
                          height: 1.45,
                          fontFamily: 'medium'),
                    ),
                  ),
                ],
              ),
            ),
          );
  }
}
