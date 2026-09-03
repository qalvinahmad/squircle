import 'package:flutter/material.dart';
import 'squircle_badge.dart';

/// A modern, beautiful avatar widget with a smooth squircle (continuous rectangle)
/// shape, optional image, initials, gradient, borders, shadow, and status badge.
class SquircleAvatar extends StatelessWidget {
  /// The size (width and height) of the avatar.
  final double size;

  /// The squircle border radius. Defaults to `BorderRadius.circular(size * 0.7)`.
  final BorderRadius? borderRadius;

  /// The avatar image to display.
  final ImageProvider? image;

  /// Initials or text to display if no image is provided (e.g. "A" or "JD").
  final String? initials;

  /// Custom text style for the initials.
  final TextStyle? textStyle;

  /// Background color of the avatar. Defaults to `Theme.of(context).primaryColor` or [Color(0xFF8B5CF6)].
  final Color? backgroundColor;

  /// Optional gradient for the avatar background.
  final Gradient? gradient;

  /// Optional border around the squircle avatar.
  final BorderSide? border;

  /// Optional box shadows for the avatar.
  final List<BoxShadow>? boxShadow;

  /// Custom child widget to display inside the squircle avatar.
  final Widget? child;

  /// Whether to show the status badge.
  final bool showBadge;

  /// Custom badge widget. If null and [showBadge] is true, a default [SquircleBadge] is shown.
  final Widget? badge;

  /// Status badge color (default: Colors.green / online).
  final Color badgeColor;

  /// Status badge size.
  final double badgeSize;

  /// Status badge border color.
  final Color badgeBorderColor;

  /// Status badge border width.
  final double badgeBorderWidth;

  /// Alignment of the badge on the avatar (default: [Alignment.topRight]).
  final Alignment badgeAlignment;

  /// Optional offset to fine-tune the badge position.
  final Offset badgeOffset;

  /// Callback when the avatar is tapped.
  final VoidCallback? onTap;

  /// Callback when the avatar is long pressed.
  final VoidCallback? onLongPress;

  const SquircleAvatar({
    super.key,
    this.size = 40.0,
    this.borderRadius,
    this.image,
    this.initials,
    this.textStyle,
    this.backgroundColor,
    this.gradient,
    this.border,
    this.boxShadow,
    this.child,
    this.showBadge = false,
    this.badge,
    this.badgeColor = const Color(0xFF4CAF50),
    this.badgeSize = 12.0,
    this.badgeBorderColor = Colors.white,
    this.badgeBorderWidth = 2.0,
    this.badgeAlignment = Alignment.topRight,
    this.badgeOffset = Offset.zero,
    this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveRadius =
        borderRadius ?? BorderRadius.circular(size * 0.7);
    final effectiveBgColor = backgroundColor ??
        (gradient == null
            ? (Theme.of(context).primaryColor)
            : null);

    Widget avatarContent;
    if (child != null) {
      avatarContent = child!;
    } else if (image != null) {
      avatarContent = const SizedBox.shrink();
    } else if (initials != null && initials!.isNotEmpty) {
      avatarContent = Center(
        child: Text(
          initials!.toUpperCase(),
          style: textStyle ??
              TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: size * 0.45,
              ),
        ),
      );
    } else {
      avatarContent = const SizedBox.shrink();
    }

    Widget avatarBox = Container(
      width: size,
      height: size,
      decoration: ShapeDecoration(
        color: image == null ? effectiveBgColor : null,
        gradient: gradient,
        shadows: boxShadow,
        shape: ContinuousRectangleBorder(
          borderRadius: effectiveRadius,
          side: border ?? BorderSide.none,
        ),
        image: image != null
            ? DecorationImage(
                image: image!,
                fit: BoxFit.cover,
              )
            : null,
      ),
      child: avatarContent,
    );

    if (showBadge || badge != null) {
      final effectiveBadge = badge ??
          SquircleBadge(
            size: badgeSize,
            color: badgeColor,
            borderColor: badgeBorderColor,
            borderWidth: badgeBorderWidth,
          );

      avatarBox = SizedBox(
        width: size,
        height: size,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(child: avatarBox),
            Align(
              alignment: badgeAlignment,
              child: Transform.translate(
                offset: badgeOffset,
                child: effectiveBadge,
              ),
            ),
          ],
        ),
      );
    }

    if (onTap != null || onLongPress != null) {
      return GestureDetector(
        onTap: onTap,
        onLongPress: onLongPress,
        behavior: HitTestBehavior.opaque,
        child: avatarBox,
      );
    }

    return avatarBox;
  }
}
