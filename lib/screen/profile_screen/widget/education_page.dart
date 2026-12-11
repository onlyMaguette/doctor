import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/doctorProfile/registration/registration.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';

class EducationPage extends StatelessWidget {
  final DoctorData? doctorData;

  const EducationPage({Key? key, required this.doctorData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(20, 4, 20, 24),
      padding: const EdgeInsets.all(16),
      decoration: SectionStyle.decoration,
      child: Text(
        doctorData?.educationalJourney ?? S.current.noData,
        style: const TextStyle(
            fontSize: 14,
            height: 1.55,
            color: ColorRes.textSecondary,
            fontFamily: FontRes.regular),
      ),
    );
  }
}
