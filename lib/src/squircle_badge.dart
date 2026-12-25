import 'package:material_ui/material_ui.dart';

/// A status badge widget that displays an online indicator, notification count,
/// or custom indicator over an avatar or container.
class SquircleBadge extends StatelessWidget {
  /// The size (diameter) of the badge.
  final double size;

  /// Background color of the badge indicator.
  final Color color;

  /// Border color around the badge.
  final Color borderColor;

  /// Width of the border around the badge.
  final double borderWidth;

  /// Optional child widget inside the badge (e.g., text counter or icon).
  final Widget? child;

  /// Optional shape of the badge (defaults to [BoxShape.circle]).
  final BoxShape shape;

  /// Optional custom border radius if shape is rectangle/squircle.
  final BorderRadius? borderRadius;

  const SquircleBadge({
    super.key,
    this.size = 12.0,
    this.color = const Color(0xFF4CAF50),
    this.borderColor = Colors.white,
    this.borderWidth = 2.0,
    this.child,
    this.shape = BoxShape.circle,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: shape,
        borderRadius: shape == BoxShape.circle
            ? null
            : (borderRadius ?? BorderRadius.circular(size * 0.35)),
        border: Border.all(
          color: borderColor,
          width: borderWidth,
        ),
      ),
      child: child != null ? Center(child: child) : null,
    );
  }
}
