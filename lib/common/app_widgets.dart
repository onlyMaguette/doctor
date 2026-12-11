import 'package:doctor_flutter/common/brand.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';
import 'package:doctor_flutter/utils/style_res.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Bouton principal de l'application : dégradé du logo, ombre douce et léger
/// effet d'enfoncement au toucher.
class AppPrimaryButton extends StatefulWidget {
  final String title;
  final VoidCallback? onTap;
  final IconData? icon;
  final double height;
  final bool expand;
  final Gradient? gradient;
  final Color? color;
  final Color textColor;
  final bool shadow;

  const AppPrimaryButton({
    super.key,
    required this.title,
    required this.onTap,
    this.icon,
    this.height = 56,
    this.expand = true,
    this.gradient,
    this.color,
    this.textColor = Colors.white,
    this.shadow = true,
  });

  @override
  State<AppPrimaryButton> createState() => _AppPrimaryButtonState();
}

class _AppPrimaryButtonState extends State<AppPrimaryButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null;
    final solid = widget.color;
    return AnimatedScale(
      scale: _pressed ? 0.975 : 1,
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOut,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: enabled ? 1 : 0.5,
        child: Container(
          height: widget.height,
          width: widget.expand ? double.infinity : null,
          decoration: BoxDecoration(
            color: solid,
            gradient: solid == null
                ? (widget.gradient ?? StyleRes.linearGradient)
                : null,
            borderRadius: BorderRadius.circular(StyleRes.radiusM + 2),
            boxShadow: widget.shadow && enabled && solid == null
                ? StyleRes.primaryShadow
                : null,
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(StyleRes.radiusM + 2),
              onHighlightChanged: (v) => setState(() => _pressed = v),
              onTap: enabled
                  ? () {
                      HapticFeedback.selectionClick();
                      widget.onTap!();
                    }
                  : null,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                child: Row(
                  mainAxisSize:
                      widget.expand ? MainAxisSize.max : MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (widget.icon != null) ...[
                      Icon(widget.icon, color: widget.textColor, size: 20),
                      const SizedBox(width: 10),
                    ],
                    Flexible(
                      child: Text(
                        widget.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontFamily: FontRes.semiBold,
                            fontSize: 16,
                            color: widget.textColor,
                            letterSpacing: 0.2),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Bouton rond d'en-tête (retour, fermer, action).
class AppCircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final Color background;
  final Color iconColor;
  final double size;
  final double iconSize;
  final Gradient? gradient;
  final String? tooltip;

  const AppCircleButton({
    super.key,
    required this.icon,
    this.onTap,
    this.background = ColorRes.whiteSmoke,
    this.iconColor = ColorRes.ink,
    this.size = 42,
    this.iconSize = 20,
    this.gradient,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    final button = Material(
      color: gradient == null ? background : Colors.transparent,
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: Ink(
        decoration: gradient != null
            ? BoxDecoration(gradient: gradient, shape: BoxShape.circle)
            : null,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
              height: size,
              width: size,
              child: Icon(icon, color: iconColor, size: iconSize)),
        ),
      ),
    );
    return tooltip == null ? button : Tooltip(message: tooltip!, child: button);
  }
}

/// Petite pastille d'icône colorée (listes, paramètres, informations).
class AppIconBadge extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;

  const AppIconBadge(
      {super.key,
      required this.icon,
      this.color = ColorRes.primary,
      this.size = 40});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(size * 0.32),
      ),
      child: Icon(icon, color: color, size: size * 0.5),
    );
  }
}

/// Titre de section avec action facultative.
class AppSectionTitle extends StatelessWidget {
  final String title;
  final String? action;
  final VoidCallback? onAction;
  final EdgeInsets padding;

  const AppSectionTitle({
    super.key,
    required this.title,
    this.action,
    this.onAction,
    this.padding = const EdgeInsets.fromLTRB(20, 20, 20, 10),
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        children: [
          Expanded(
            child: Text(title,
                style: const TextStyle(
                    fontFamily: FontRes.bold,
                    fontSize: 17,
                    color: ColorRes.ink)),
          ),
          if (action != null)
            InkWell(
              onTap: onAction,
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                child: Text(action!,
                    style: const TextStyle(
                        fontFamily: FontRes.semiBold,
                        fontSize: 13,
                        color: ColorRes.primary)),
              ),
            ),
        ],
      ),
    );
  }
}

/// Pastille de statut (en attente, accepté, terminé…).
class AppStatusChip extends StatelessWidget {
  final String label;
  final Color color;
  final IconData? icon;

  const AppStatusChip(
      {super.key, required this.label, required this.color, this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(30)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: color),
            const SizedBox(width: 4)
          ],
          Text(label,
              style: TextStyle(
                  fontFamily: FontRes.semiBold, fontSize: 11.5, color: color)),
        ],
      ),
    );
  }
}

/// État vide illustré.
class AppEmptyState extends StatelessWidget {
  final String message;
  final IconData icon;
  final String? subtitle;

  final double illustrationSize;

  const AppEmptyState(
      {super.key,
      required this.message,
      this.icon = Icons.inbox_rounded,
      this.subtitle,
      this.illustrationSize = 150});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppSpotIllustration(icon: icon, size: illustrationSize),
            const SizedBox(height: 18),
            Text(message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontFamily: FontRes.bold,
                    fontSize: 17,
                    color: ColorRes.ink,
                    letterSpacing: -0.2)),
            if (subtitle != null) ...[
              const SizedBox(height: 6),
              Text(subtitle!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 13.5,
                      color: ColorRes.textSecondary,
                      height: 1.4)),
            ],
          ],
        ),
      ),
    );
  }
}

/// Apparition en fondu + glissement, pour animer l'entrée des contenus.
class FadeSlideIn extends StatelessWidget {
  final Widget child;
  final int delayMs;
  final double offset;

  const FadeSlideIn(
      {super.key, required this.child, this.delayMs = 0, this.offset = 16});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 420 + delayMs),
      curve: Interval(delayMs / (420 + delayMs), 1, curve: Curves.easeOutCubic),
      builder: (context, v, child) => Opacity(
        opacity: v,
        child: Transform.translate(
            offset: Offset(0, (1 - v) * offset), child: child),
      ),
      child: child,
    );
  }
}

/// En-tête de feuille modale : titre + bouton fermer.
class AppSheetHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final VoidCallback? onClose;

  const AppSheetHeader(
      {super.key, required this.title, this.subtitle, this.onClose});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 6, bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontFamily: FontRes.extraBold,
                        fontSize: 21,
                        color: ColorRes.ink,
                        letterSpacing: -0.3)),
                if (subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(subtitle!,
                      style: const TextStyle(
                          fontSize: 13.5,
                          color: ColorRes.textSecondary,
                          height: 1.4)),
                ],
              ],
            ),
          ),
          const SizedBox(width: 12),
          AppCircleButton(
            icon: Icons.close_rounded,
            size: 38,
            iconSize: 20,
            background: ColorRes.whiteSmoke,
            iconColor: ColorRes.textSecondary,
            onTap: onClose ?? () => Navigator.of(context).maybePop(),
          ),
        ],
      ),
    );
  }
}

/// Logo de l'application (trousse médicale blanche sur dégradé), fidèle à l'icône.
class AppLogoMark extends StatelessWidget {
  final double size;
  final bool onGradient;

  const AppLogoMark({super.key, this.size = 72, this.onGradient = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        gradient: onGradient ? null : StyleRes.linearGradient,
        color: onGradient ? Colors.white.withValues(alpha: 0.18) : null,
        borderRadius: BorderRadius.circular(size * 0.28),
        border: onGradient
            ? Border.all(
                color: Colors.white.withValues(alpha: 0.35), width: 1.2)
            : null,
        boxShadow: onGradient ? null : StyleRes.primaryShadow,
      ),
      child: Icon(Icons.medical_services_rounded,
          color: Colors.white, size: size * 0.5),
    );
  }
}

/// Carte de solde (portefeuille) : dégradé du logo, halos décoratifs.
class AppBalanceCard extends StatelessWidget {
  final String label;
  final Widget amount;
  final Widget? action;
  final IconData icon;

  const AppBalanceCard({
    super.key,
    required this.label,
    required this.amount,
    this.action,
    this.icon = Icons.account_balance_wallet_rounded,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
              color: ColorRes.midnight.withValues(alpha: 0.16),
              blurRadius: 24,
              offset: const Offset(0, 10)),
        ],
      ),
      child: BrandBackdrop(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        height: 38,
                        width: 38,
                        decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(14)),
                        child: Icon(icon, color: Colors.white, size: 20),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(label,
                            style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.85),
                                fontFamily: FontRes.medium,
                                fontSize: 14)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: DefaultTextStyle(
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 32,
                              fontFamily: FontRes.extraBold,
                              letterSpacing: -0.5),
                          child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: AlignmentDirectional.centerStart,
                              child: amount),
                        ),
                      ),
                      if (action != null) ...[
                        const SizedBox(width: 12),
                        action!
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Bouton translucide à poser sur un fond dégradé.
class AppGlassButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final IconData? icon;

  const AppGlassButton(
      {super.key, required this.title, required this.onTap, this.icon});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(30),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(30),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 17, color: ColorRes.primary),
                const SizedBox(width: 6)
              ],
              Flexible(
                child: Text(title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        color: ColorRes.primary,
                        fontFamily: FontRes.bold,
                        fontSize: 13.5)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Ligne de transaction (crédit / débit).
class AppTransactionTile extends StatelessWidget {
  final bool credit;
  final String title;
  final String subtitle;
  final String amount;
  final String? tag;

  const AppTransactionTile({
    super.key,
    required this.credit,
    required this.title,
    required this.subtitle,
    required this.amount,
    this.tag,
  });

  @override
  Widget build(BuildContext context) {
    final color = credit ? ColorRes.success : ColorRes.danger;
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: ColorRes.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: ColorRes.border),
      ),
      child: Row(
        children: [
          Container(
            height: 42,
            width: 42,
            decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(13)),
            child: Icon(
                credit ? Icons.south_west_rounded : Icons.north_east_rounded,
                color: color,
                size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            color: ColorRes.ink,
                            fontFamily: FontRes.bold,
                            fontSize: 13.5)),
                    if (tag != null) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 7, vertical: 2),
                        decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8)),
                        child: Text(tag!,
                            style: TextStyle(
                                color: color,
                                fontFamily: FontRes.bold,
                                fontSize: 10,
                                letterSpacing: 0.4)),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Text(subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        color: ColorRes.textMuted, fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Text('${credit ? '+' : '−'}$amount',
              style: TextStyle(
                  fontFamily: FontRes.extraBold, fontSize: 15.5, color: color)),
        ],
      ),
    );
  }
}

/// Indicateur de progression du parcours d'inscription du médecin.
class AppStepIndicator extends StatelessWidget {
  final int step;
  final int total;

  const AppStepIndicator({super.key, required this.step, this.total = 5});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: List.generate(total, (i) {
                return Expanded(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    height: 5,
                    margin:
                        EdgeInsetsDirectional.only(end: i == total - 1 ? 0 : 6),
                    decoration: BoxDecoration(
                      gradient: i <= step ? StyleRes.linearGradient : null,
                      color: i <= step ? null : ColorRes.border,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            '${step + 1} / $total',
            style: const TextStyle(
                fontFamily: 'bold', fontSize: 12.5, color: ColorRes.primary),
          ),
        ],
      ),
    );
  }
}
