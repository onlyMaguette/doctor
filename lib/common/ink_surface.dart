import 'package:flutter/material.dart';

/// Surface tactile décorée dont l'onde de toucher (ripple) reste visible.
///
/// Les effets d'encre d'un [InkWell] ou d'un [ListTile] sont peints sur le
/// [Material] le plus proche. Un fond peint entre ce Material et l'InkWell
/// (Container coloré, dégradé…) les masque, et Flutter le signale par
/// « ListTile background color or ink splashes may be invisible ».
///
/// Ce composant peint d'abord la décoration, puis pose un Material
/// transparent et l'InkWell au-dessus : la décoration reste identique et
/// l'encre est visible. Il remplace le motif `InkWell(child: Container(decoration: …))`.
class InkSurface extends StatelessWidget {
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final Decoration? decoration;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final AlignmentGeometry? alignment;
  final double? width;
  final double? height;
  final BoxConstraints? constraints;

  /// Si renseignée, les changements de décoration, de taille ou de marge
  /// sont animés (équivalent d'un AnimatedContainer).
  final Duration? duration;
  final Curve curve;
  final Color? splashColor;
  final Color? highlightColor;
  final Widget? child;

  const InkSurface({
    super.key,
    this.onTap,
    this.onLongPress,
    this.decoration,
    this.padding,
    this.margin,
    this.alignment,
    this.width,
    this.height,
    this.constraints,
    this.duration,
    this.curve = Curves.linear,
    this.splashColor,
    this.highlightColor,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    final Decoration? deco = decoration;
    ShapeBorder? border;
    if (deco is BoxDecoration) {
      if (deco.shape == BoxShape.circle) {
        border = const CircleBorder();
      } else if (deco.borderRadius != null) {
        border = RoundedRectangleBorder(
            borderRadius:
                deco.borderRadius!.resolve(Directionality.of(context)));
      }
    } else if (deco is ShapeDecoration) {
      border = deco.shape;
    }

    Widget content = child ?? const SizedBox.shrink();
    if (alignment != null)
      content = Align(alignment: alignment!, child: content);
    if (padding != null) content = Padding(padding: padding!, child: content);

    final Widget ink = Material(
      type: MaterialType.transparency,
      shape: border,
      clipBehavior: border == null ? Clip.none : Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        customBorder: border,
        splashColor: splashColor,
        highlightColor: highlightColor,
        child: content,
      ),
    );

    if (duration != null) {
      return AnimatedContainer(
        duration: duration!,
        curve: curve,
        width: width,
        height: height,
        margin: margin,
        constraints: constraints,
        decoration: decoration,
        child: ink,
      );
    }
    return Container(
      width: width,
      height: height,
      margin: margin,
      constraints: constraints,
      decoration: decoration,
      child: ink,
    );
  }
}
