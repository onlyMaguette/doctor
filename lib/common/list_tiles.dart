import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:flutter/material.dart';

/// Ligne de menu (paramètres, profil). À regrouper dans un [ListTilesGroup].
class ListTiles extends StatelessWidget {
  final VoidCallback onTap;
  final String title;
  final Color textColor;
  final Color iconColor;
  final IconData? leading;

  const ListTiles(
      {Key? key,
      required this.onTap,
      required this.title,
      this.textColor = ColorRes.charcoalGrey,
      this.iconColor = ColorRes.tuftsBlue,
      this.leading})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool danger = textColor != ColorRes.charcoalGrey;
    final Color accent = danger ? textColor : ColorRes.primary;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            if (leading != null) ...[
              Container(
                height: 36,
                width: 36,
                decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(11)),
                child: Icon(leading, size: 19, color: accent),
              ),
              const SizedBox(width: 14),
            ],
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                    fontFamily: FontRes.semiBold,
                    color: danger ? textColor : ColorRes.textPrimary,
                    fontSize: 14.5),
              ),
            ),
            Icon(
              Directionality.of(context) == TextDirection.rtl
                  ? Icons.chevron_left_rounded
                  : Icons.chevron_right_rounded,
              size: 22,
              color: danger ? iconColor : ColorRes.textMuted,
            )
          ],
        ),
      ),
    );
  }
}

/// Groupe de lignes de menu présenté dans une carte arrondie.
class ListTilesGroup extends StatelessWidget {
  final List<Widget> children;
  final String? title;

  const ListTilesGroup({super.key, required this.children, this.title});

  @override
  Widget build(BuildContext context) {
    final items = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      if (i > 0) items.add(const Divider(height: 1, indent: 64));
      items.add(children[i]);
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null)
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
              child: Text(
                title!.toUpperCase(),
                style: const TextStyle(
                    fontFamily: FontRes.bold,
                    fontSize: 11.5,
                    letterSpacing: 0.8,
                    color: ColorRes.textMuted),
              ),
            ),
          Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: ColorRes.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: ColorRes.border),
            ),
            child: Material(
                color: Colors.transparent, child: Column(children: items)),
          ),
        ],
      ),
    );
  }
}
