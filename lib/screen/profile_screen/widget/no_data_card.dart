import 'package:doctor_flutter/generated/l10n.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';

class NoDataCard extends StatelessWidget {
  final String title;
  final String example;
  final VoidCallback onTap;

  const NoDataCard(
      {Key? key,
      required this.title,
      required this.onTap,
      required this.example})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ColorRes.snowDrift,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ColorRes.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${S.current.thereIsNothingToShow}${S.current.pleaseAddSome}$title${S.current.toYourProfile}',
            style: const TextStyle(
                color: ColorRes.textPrimary,
                fontSize: 14,
                height: 1.45,
                fontFamily: FontRes.medium),
          ),
          const SizedBox(height: 6),
          Text(
            example,
            style: const TextStyle(
                color: ColorRes.textMuted, fontSize: 13, height: 1.4),
          ),
          const SizedBox(height: 14),
          Material(
            color: ColorRes.primarySoft,
            borderRadius: BorderRadius.circular(30),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(30),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.add_rounded,
                        size: 18, color: ColorRes.primary),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        '${S.current.add} $title',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            color: ColorRes.primary,
                            fontSize: 14,
                            fontFamily: FontRes.bold),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
