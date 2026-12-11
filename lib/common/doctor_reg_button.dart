import 'package:doctor_flutter/common/app_widgets.dart';
import 'package:doctor_flutter/common/safe_area_res.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:flutter/material.dart';

/// Bouton d'action principal fixé en bas d'écran (gère la zone de sécurité basse).
class DoctorRegButton extends StatelessWidget {
  final VoidCallback onTap;
  final String title;

  const DoctorRegButton({Key? key, required this.onTap, required this.title})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeBottomArea(
      color: ColorRes.white,
      showShadow: true,
      child: AppPrimaryButton(title: title, onTap: onTap),
    );
  }
}
