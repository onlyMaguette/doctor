import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/model/doctorProfile/registration/registration.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/extention.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';

/// Bandeau de chiffres clés + diplômes et adresse du cabinet
/// (même composition que la fiche médecin de l'application Patient).
class ProfileTopBarCard extends StatelessWidget {
  final DoctorData? doctorData;

  const ProfileTopBarCard({Key? key, this.doctorData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool hasRating =
        !(doctorData?.rating == null || doctorData?.rating == 0);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 4),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: ColorRes.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: ColorRes.border),
            ),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  _stat(
                      Icons.workspace_premium_rounded,
                      ColorRes.primary,
                      "${doctorData?.experienceYear ?? 0} ${S.current.years}",
                      S.current.experience),
                  const VerticalDivider(
                      width: 1,
                      color: ColorRes.border,
                      indent: 4,
                      endIndent: 4),
                  _stat(
                      Icons.favorite_rounded,
                      ColorRes.danger,
                      doctorData?.totalPatientsCured?.number ?? '0',
                      S.current.happyPatients),
                  if (hasRating) ...[
                    const VerticalDivider(
                        width: 1,
                        color: ColorRes.border,
                        indent: 4,
                        endIndent: 4),
                    _stat(Icons.star_rounded, ColorRes.warning,
                        '${doctorData?.rating ?? ''}', S.current.ratings),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: ColorRes.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: ColorRes.border),
            ),
            child: Column(
              children: [
                _line(Icons.school_rounded, ColorRes.violet,
                    doctorData?.degrees ?? S.current.addYourDegreesEtc),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  child: Divider(height: 1, color: ColorRes.border),
                ),
                _line(Icons.place_rounded, ColorRes.mint,
                    doctorData?.clinicAddress ?? S.current.noAddressFound),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _stat(IconData icon, Color color, String value, String label) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Column(
          children: [
            Icon(icon, size: 20, color: color),
            const SizedBox(height: 6),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(value,
                  style: const TextStyle(
                      fontFamily: FontRes.extraBold,
                      fontSize: 17,
                      color: ColorRes.ink,
                      letterSpacing: -0.3)),
            ),
            const SizedBox(height: 2),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
                maxLines: 1,
                style: const TextStyle(
                    fontFamily: FontRes.medium,
                    fontSize: 11.5,
                    color: ColorRes.textMuted),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _line(IconData icon, Color color, String text) {
    return Row(
      children: [
        Container(
          height: 34,
          width: 34,
          decoration: BoxDecoration(
              color: color.withValues(alpha: 0.11),
              borderRadius: BorderRadius.circular(11)),
          child: Icon(icon, size: 18, color: color),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
                fontFamily: FontRes.medium,
                fontSize: 13.5,
                height: 1.35,
                color: ColorRes.textPrimary),
          ),
        ),
      ],
    );
  }
}
