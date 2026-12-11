import 'dart:math' as math;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:doctor_flutter/utils/color_res.dart';
import 'package:doctor_flutter/utils/const_res.dart';
import 'package:doctor_flutter/utils/font_res.dart';

/// Identité visuelle « DocPatCare » : nuit médicale profonde + bleu du logo,
/// motif de croix médicales, tracé d'électrocardiogramme, monogrammes et
/// illustrations vectorielles (aucune photographie générique).
class Brand {
  /// Afficher les photos envoyées par les utilisateurs (petites pastilles).
  /// À `false`, seules les initiales sont utilisées.
  static const bool showUserPhotos = true;

  /// Spectre d'accents utilisé pour les spécialités, avatars et icônes.
  static const List<Color> spectrum = [
    Color(0xff4A8FE0), // bleu logo
    Color(0xff17B394), // menthe
    Color(0xff7B6CF0), // violet
    Color(0xffF0A23B), // ambre
    Color(0xffEF6B73), // corail
    Color(0xff2FB2E6), // ciel
  ];

  static Color accentFor(String? seed) {
    final s = (seed ?? '').trim();
    if (s.isEmpty) return spectrum.first;
    var h = 0;
    for (final c in s.codeUnits) {
      h = (h * 31 + c) & 0x7fffffff;
    }
    return spectrum[h % spectrum.length];
  }

  static String initials(String? name) {
    final cleaned = (name ?? '')
        .replaceAll(
            RegExp(r'^(dr\.?|docteur|doctor)\s+', caseSensitive: false), '')
        .trim();
    if (cleaned.isEmpty) return '?';
    final parts =
        cleaned.split(RegExp(r'\s+')).where((e) => e.isNotEmpty).toList();
    if (parts.length == 1) return parts.first.characters.first.toUpperCase();
    return (parts.first.characters.first + parts[1].characters.first)
        .toUpperCase();
  }

  /// Dégradé « nuit médicale » des surfaces immersives.
  static const LinearGradient nightGradient = LinearGradient(
    colors: [ColorRes.midnight, Color(0xff123764), Color(0xff2A62B0)],
    stops: [0, 0.55, 1],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient tint(Color c) => LinearGradient(
        colors: [
          Color.lerp(c, Colors.white, 0.18)!,
          Color.lerp(c, Colors.black, 0.12)!
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
}

/// Fond de marque : dégradé nuit, halos lumineux, trame de croix médicales et
/// tracé d'électrocardiogramme optionnel.
class BrandBackdrop extends StatelessWidget {
  final Widget? child;
  final bool pulse;
  final BorderRadius? borderRadius;
  final double patternOpacity;

  const BrandBackdrop(
      {super.key,
      this.child,
      this.pulse = true,
      this.borderRadius,
      this.patternOpacity = 1});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: CustomPaint(
        painter: _BackdropPainter(pulse: pulse, patternOpacity: patternOpacity),
        child: child,
      ),
    );
  }
}

class _BackdropPainter extends CustomPainter {
  final bool pulse;
  final double patternOpacity;

  _BackdropPainter({required this.pulse, required this.patternOpacity});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
        rect, Paint()..shader = Brand.nightGradient.createShader(rect));

    void glow(Offset c, double r, Color color) {
      canvas.drawCircle(
          c,
          r,
          Paint()
            ..shader =
                RadialGradient(colors: [color, color.withValues(alpha: 0)])
                    .createShader(Rect.fromCircle(center: c, radius: r)));
    }

    glow(Offset(size.width * 0.95, size.height * 0.05), size.width * 0.75,
        const Color(0xff5FAAF4).withValues(alpha: 0.55));
    glow(Offset(size.width * 0.02, size.height * 1.0), size.width * 0.6,
        const Color(0xff17B394).withValues(alpha: 0.22));

    // Trame de croix médicales.
    final cross = Paint()
      ..color = Colors.white.withValues(alpha: 0.055 * patternOpacity)
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;
    const step = 30.0;
    for (double y = 14; y < size.height; y += step) {
      final offset = ((y / step).floor() % 2) * step / 2;
      for (double x = 12 + offset; x < size.width; x += step) {
        canvas.drawLine(Offset(x - 3.5, y), Offset(x + 3.5, y), cross);
        canvas.drawLine(Offset(x, y - 3.5), Offset(x, y + 3.5), cross);
      }
    }

    // Arcs concentriques.
    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = Colors.white.withValues(alpha: 0.08);
    for (var i = 1; i <= 3; i++) {
      canvas.drawCircle(
          Offset(size.width * 0.92, size.height * 0.08), 60.0 * i, arc);
    }

    if (pulse) {
      final y = size.height * 0.78;
      final path = Path()..moveTo(0, y);
      final w = size.width;
      final pts = [
        [0.40, 0.0],
        [0.47, 0.0],
        [0.50, -18.0],
        [0.53, 22.0],
        [0.56, -42.0],
        [0.595, 30.0],
        [0.62, 0.0],
        [0.70, 0.0],
        [0.73, -10.0],
        [0.76, 0.0],
      ];
      for (final p in pts) {
        path.lineTo(w * p[0], y + p[1]);
      }
      path.lineTo(w, y);
      canvas.drawPath(
          path,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2
            ..strokeJoin = StrokeJoin.round
            ..shader = LinearGradient(colors: [
              Colors.white.withValues(alpha: 0),
              Colors.white.withValues(alpha: 0.32),
              Colors.white.withValues(alpha: 0),
            ]).createShader(rect));
    }
  }

  @override
  bool shouldRepaint(covariant _BackdropPainter old) =>
      old.pulse != pulse || old.patternOpacity != patternOpacity;
}

/// Avatar : photo envoyée par l'utilisateur (si autorisée) ou monogramme.
class AppAvatar extends StatelessWidget {
  final String? name;
  final String? image;
  final double size;
  final double? radius;
  final bool ring;

  const AppAvatar(
      {super.key,
      this.name,
      this.image,
      this.size = 48,
      this.radius,
      this.ring = false});

  @override
  Widget build(BuildContext context) {
    final r = BorderRadius.circular(radius ?? size * 0.32);
    final mono = _Monogram(name: name, size: size, radius: r);
    Widget child = mono;
    if (Brand.showUserPhotos && image != null && image!.trim().isNotEmpty) {
      child = CachedNetworkImage(
        imageUrl: '${ConstRes.itemBaseURL}$image',
        width: size,
        height: size,
        fit: BoxFit.cover,
        fadeInDuration: const Duration(milliseconds: 200),
        placeholder: (_, __) => mono,
        errorWidget: (_, __, ___) => mono,
      );
    }
    child = ClipRRect(
        borderRadius: r,
        child: SizedBox(width: size, height: size, child: child));
    if (!ring) return child;
    return Container(
      padding: const EdgeInsets.all(2.5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular((radius ?? size * 0.32) + 3),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: ColorRes.midnight.withValues(alpha: 0.12),
              blurRadius: 12,
              offset: const Offset(0, 4))
        ],
      ),
      child: child,
    );
  }
}

class _Monogram extends StatelessWidget {
  final String? name;
  final double size;
  final BorderRadius radius;

  const _Monogram(
      {required this.name, required this.size, required this.radius});

  @override
  Widget build(BuildContext context) {
    final c = Brand.accentFor(name);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(borderRadius: radius, gradient: Brand.tint(c)),
      child: Stack(
        children: [
          Positioned(
            right: -size * 0.18,
            top: -size * 0.18,
            child: Container(
              width: size * 0.62,
              height: size * 0.62,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.12)),
            ),
          ),
          Center(
            child: Text(
              Brand.initials(name),
              style: TextStyle(
                fontFamily: FontRes.extraBold,
                fontSize: size * 0.36,
                color: Colors.white,
                letterSpacing: -0.5,
                height: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Tuile d'icône teintée (squircle).
class AppIconTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  final bool filled;

  const AppIconTile(
      {super.key,
      required this.icon,
      this.color = ColorRes.primary,
      this.size = 44,
      this.filled = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.34),
        color: filled ? null : color.withValues(alpha: 0.11),
        gradient: filled ? Brand.tint(color) : null,
        boxShadow: filled
            ? [
                BoxShadow(
                    color: color.withValues(alpha: 0.30),
                    blurRadius: 14,
                    spreadRadius: -4,
                    offset: const Offset(0, 6))
              ]
            : null,
      ),
      child: Icon(icon, size: size * 0.5, color: filled ? Colors.white : color),
    );
  }
}

/// Petit sur-titre en capitales espacées.
class AppEyebrow extends StatelessWidget {
  final String text;
  final Color color;

  const AppEyebrow(this.text, {super.key, this.color = ColorRes.textMuted});

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: TextStyle(
          fontFamily: FontRes.bold,
          fontSize: 11,
          letterSpacing: 1.3,
          color: color),
    );
  }
}

/// Illustration vectorielle « spot » : halos, carte inclinée, pictogramme et
/// éléments flottants. Remplace les photos et GIF génériques.
class AppSpotIllustration extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  final bool onDark;

  const AppSpotIllustration(
      {super.key,
      required this.icon,
      this.color = ColorRes.primary,
      this.size = 150,
      this.onDark = false});

  @override
  Widget build(BuildContext context) {
    final s = size;
    final halo = onDark ? Colors.white : color;
    return SizedBox(
      width: s,
      height: s,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: s * 0.94,
            height: s * 0.94,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: halo.withValues(alpha: onDark ? 0.06 : 0.07)),
          ),
          Container(
            width: s * 0.68,
            height: s * 0.68,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: halo.withValues(alpha: onDark ? 0.08 : 0.10)),
          ),
          Transform.rotate(
            angle: 10 * math.pi / 180,
            child: Container(
              width: s * 0.44,
              height: s * 0.44,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(s * 0.13),
                color: color.withValues(alpha: onDark ? 0.45 : 0.22),
              ),
            ),
          ),
          Transform.rotate(
            angle: -6 * math.pi / 180,
            child: Container(
              width: s * 0.44,
              height: s * 0.44,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(s * 0.13),
                gradient: Brand.tint(color),
                boxShadow: [
                  BoxShadow(
                      color: color.withValues(alpha: 0.35),
                      blurRadius: s * 0.12,
                      spreadRadius: -s * 0.03,
                      offset: Offset(0, s * 0.05)),
                ],
              ),
              child: Icon(icon, color: Colors.white, size: s * 0.22),
            ),
          ),
          Positioned(
              left: s * 0.12,
              top: s * 0.2,
              child:
                  _Plus(size: s * 0.1, color: onDark ? Colors.white : color)),
          Positioned(
            right: s * 0.12,
            top: s * 0.3,
            child: Container(
              width: s * 0.06,
              height: s * 0.06,
              decoration: const BoxDecoration(
                  shape: BoxShape.circle, color: Color(0xff17B394)),
            ),
          ),
          Positioned(
            right: s * 0.2,
            bottom: s * 0.12,
            child: Container(
              width: s * 0.09,
              height: s * 0.09,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                    color:
                        (onDark ? Colors.white : color).withValues(alpha: 0.5),
                    width: 2),
              ),
            ),
          ),
          Positioned(
            left: s * 0.2,
            bottom: s * 0.16,
            child: Container(
              width: s * 0.045,
              height: s * 0.045,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xffF0A23B).withValues(alpha: 0.9)),
            ),
          ),
        ],
      ),
    );
  }
}

class _Plus extends StatelessWidget {
  final double size;
  final Color color;

  const _Plus({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    final t = size * 0.32;
    return SizedBox(
      width: size,
      height: size,
      child: Stack(alignment: Alignment.center, children: [
        Container(
            width: size,
            height: t,
            decoration: BoxDecoration(
                color: color.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(t))),
        Container(
            width: t,
            height: size,
            decoration: BoxDecoration(
                color: color.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(t))),
      ]),
    );
  }
}

/// Icône de spécialité déduite du libellé (aucune dépendance aux images API).
IconData specialityIcon(String? title) {
  final t = (title ?? '').toLowerCase();
  bool has(List<String> k) => k.any(t.contains);
  if (has(['card', 'cœur', 'coeur', 'heart'])) return Icons.favorite_rounded;
  if (has(['pédi', 'pedi', 'enfant', 'child'])) return Icons.child_care_rounded;
  if (has(['derm', 'peau', 'skin']))
    return Icons.face_retouching_natural_rounded;
  if (has(['psy', 'neuro', 'mental', 'brain'])) return Icons.psychology_rounded;
  if (has(['opht', 'eye', 'œil', 'oeil', 'vision']))
    return Icons.visibility_rounded;
  if (has(['orl', 'ent', 'ear', 'oreille'])) return Icons.hearing_rounded;
  if (has(['dent', 'tooth'])) return Icons.mood_rounded;
  if (has(['gyn', 'obst', 'women', 'femme']))
    return Icons.pregnant_woman_rounded;
  if (has(['ortho', 'bone', 'os', 'rhuma']))
    return Icons.accessibility_new_rounded;
  if (has(['gastro', 'stomach', 'digest'])) return Icons.restaurant_rounded;
  if (has(['pneu', 'lung', 'poumon', 'respir'])) return Icons.air_rounded;
  if (has(['onco', 'cancer'])) return Icons.healing_rounded;
  if (has(['uro', 'kidney', 'rein', 'néph', 'neph']))
    return Icons.water_drop_rounded;
  if (has(['radio', 'imag'])) return Icons.monitor_heart_rounded;
  if (has(['général', 'general', 'family', 'famille']))
    return Icons.medical_services_rounded;
  return Icons.local_hospital_rounded;
}

/// Composition d'accueil : logo central en orbite, cartes flottantes
/// (agenda, messagerie, suivi cardiaque, ordonnance). Remplace la photo.
class BrandHeroArt extends StatelessWidget {
  final double size;

  const BrandHeroArt({super.key, this.size = 260});

  @override
  Widget build(BuildContext context) {
    final s = size;
    Widget ring(double d, double a) => Container(
          width: d,
          height: d,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
                color: Colors.white.withValues(alpha: a), width: 1.2),
          ),
        );
    return SizedBox(
      width: s * 1.35,
      height: s,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          ring(s * 0.98, 0.08),
          ring(s * 0.70, 0.12),
          Container(
            width: s * 0.36,
            height: s * 0.36,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(s * 0.11),
              gradient: const LinearGradient(
                colors: [Color(0xff6DB4F7), Color(0xff3F7DD1)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              border: Border.all(
                  color: Colors.white.withValues(alpha: 0.35), width: 1.5),
              boxShadow: [
                BoxShadow(
                    color: const Color(0xff4A8FE0).withValues(alpha: 0.55),
                    blurRadius: s * 0.18,
                    spreadRadius: -s * 0.02),
              ],
            ),
            child: Icon(Icons.medical_services_rounded,
                color: Colors.white, size: s * 0.17),
          ),
          Positioned(
            left: s * 0.02,
            top: s * 0.12,
            child: _FloatCard(
                icon: Icons.event_available_rounded,
                color: const Color(0xff17B394),
                width: s * 0.42,
                s: s),
          ),
          Positioned(
            right: s * 0.0,
            top: s * 0.26,
            child: _FloatCard(
                icon: Icons.monitor_heart_rounded,
                color: const Color(0xffEF6B73),
                width: s * 0.38,
                s: s,
                pulse: true),
          ),
          Positioned(
            left: s * 0.12,
            bottom: s * 0.08,
            child: _FloatCard(
                icon: Icons.forum_rounded,
                color: const Color(0xff7B6CF0),
                width: s * 0.36,
                s: s),
          ),
          Positioned(
            right: s * 0.12,
            bottom: s * 0.02,
            child: Container(
              width: s * 0.17,
              height: s * 0.17,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(s * 0.055),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withValues(alpha: 0.18),
                      blurRadius: 16,
                      offset: const Offset(0, 6))
                ],
              ),
              child: Icon(Icons.medication_rounded,
                  color: const Color(0xffF0A23B), size: s * 0.09),
            ),
          ),
          Positioned(
              right: s * 0.36,
              top: s * 0.02,
              child: _Plus(size: s * 0.06, color: Colors.white)),
          Positioned(
              left: s * 0.05,
              bottom: s * 0.38,
              child: _Plus(size: s * 0.045, color: Colors.white)),
        ],
      ),
    );
  }
}

class _FloatCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double width;
  final double s;
  final bool pulse;

  const _FloatCard(
      {required this.icon,
      required this.color,
      required this.width,
      required this.s,
      this.pulse = false});

  @override
  Widget build(BuildContext context) {
    final h = s * 0.15;
    return Container(
      width: width,
      height: h,
      padding: EdgeInsets.all(h * 0.18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(h * 0.32),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.18),
              blurRadius: 18,
              offset: const Offset(0, 8))
        ],
      ),
      child: Row(
        children: [
          Container(
            width: h * 0.64,
            height: h * 0.64,
            decoration: BoxDecoration(
                color: color.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(h * 0.2)),
            child: Icon(icon, color: color, size: h * 0.38),
          ),
          SizedBox(width: h * 0.16),
          Expanded(
            child: pulse
                ? CustomPaint(size: Size.infinite, painter: _MiniPulse(color))
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: h * 0.11,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            color:
                                const Color(0xff0E1D33).withValues(alpha: 0.75),
                            borderRadius: BorderRadius.circular(4)),
                      ),
                      SizedBox(height: h * 0.1),
                      FractionallySizedBox(
                        widthFactor: 0.6,
                        child: Container(
                          height: h * 0.09,
                          decoration: BoxDecoration(
                              color: const Color(0xff8D99AD)
                                  .withValues(alpha: 0.5),
                              borderRadius: BorderRadius.circular(4)),
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _MiniPulse extends CustomPainter {
  final Color color;

  _MiniPulse(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final y = size.height / 2;
    final w = size.width;
    final p = Path()
      ..moveTo(0, y)
      ..lineTo(w * 0.28, y)
      ..lineTo(w * 0.36, y - size.height * 0.32)
      ..lineTo(w * 0.46, y + size.height * 0.36)
      ..lineTo(w * 0.56, y - size.height * 0.42)
      ..lineTo(w * 0.64, y)
      ..lineTo(w, y);
    canvas.drawPath(
        p,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.2
          ..strokeJoin = StrokeJoin.round
          ..strokeCap = StrokeCap.round
          ..color = color);
  }

  @override
  bool shouldRepaint(covariant _MiniPulse oldDelegate) =>
      oldDelegate.color != color;
}
