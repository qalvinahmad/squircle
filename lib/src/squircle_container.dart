import 'package:material_ui/material_ui.dart';

/// A container with smooth squircle (continuous rectangle) borders and clipping.
class SquircleContainer extends StatelessWidget {
  /// The width of the container.
  final double? width;

  /// The height of the container.
  final double? height;

  /// Empty space to inscribe inside the decoration.
  final EdgeInsetsGeometry? padding;

  /// Empty space to surround the decoration and child.
  final EdgeInsetsGeometry? margin;

  /// Align the child within the container.
  final AlignmentGeometry? alignment;

  /// The color to fill the background of the squircle.
  final Color? color;

  /// The gradient to use for the background. Takes precedence over [color].
  final Gradient? gradient;

  /// The radius of the squircle corners.
  final BorderRadius? borderRadius;

  /// The border to draw around the squircle.
  final BorderSide? border;

  /// The shadows cast by the squircle container.
  final List<BoxShadow>? boxShadow;

  /// The clip behavior when drawing child widgets.
  final Clip clipBehavior;

  /// The widget below this widget in the tree.
  final Widget? child;

  /// Callback when tapped.
  final VoidCallback? onTap;

  const SquircleContainer({
    super.key,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.alignment,
    this.color,
    this.gradient,
    this.borderRadius,
    this.border,
    this.boxShadow,
    this.clipBehavior = Clip.antiAlias,
    this.child,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveRadius =
        borderRadius ?? BorderRadius.circular(28.0);

    Widget container = Container(
      width: width,
      height: height,
      padding: padding,
      margin: margin,
      alignment: alignment,
      clipBehavior: clipBehavior,
      decoration: ShapeDecoration(
        // ShapeDecoration does not accept a color and a gradient together.
        color: gradient == null ? color : null,
        gradient: gradient,
        shadows: boxShadow,
        shape: ContinuousRectangleBorder(
          borderRadius: effectiveRadius,
          side: border ?? BorderSide.none,
        ),
      ),
      child: child,
    );

    if (onTap != null) {
      return GestureDetector(
        onTap: onTap,
        child: container,
      );
    }

    return container;
  }
}
