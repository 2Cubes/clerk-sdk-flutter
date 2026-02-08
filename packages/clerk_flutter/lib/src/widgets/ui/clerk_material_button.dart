import 'package:clerk_flutter/src/widgets/control/clerk_auth.dart';
import 'package:clerk_flutter/src/widgets/ui/common.dart';
import 'package:clerk_flutter/src/widgets/ui/style/clerk_theme.dart';
import 'package:flutter/material.dart';

/// Style of [ClerkMaterialButton].
///
enum ClerkMaterialButtonStyle {
  /// light
  light,

  /// dark
  dark;
}

/// A reusable and Clerk themed [MaterialButton].
///
@immutable
class ClerkMaterialButton extends StatelessWidget {
  /// Constructs a new [ClerkMaterialButton].
  const ClerkMaterialButton({
    super.key,
    this.onPressed,
    required this.label,
    this.style = ClerkMaterialButtonStyle.dark,
    this.elevation = 2.0,
    this.square = false,
    this.height = 32,
  });

  /// Called when the button is tapped or otherwise activated.
  final VoidCallback? onPressed;

  /// [Widget] to be displayed in button.
  final Widget label;

  /// Light or dark styled button.
  final ClerkMaterialButtonStyle style;

  /// Elevation creating shadow effect.
  final double elevation;

  /// Should the button be square?
  final bool square;

  /// height of the button
  final double height;

  @override
  Widget build(BuildContext context) {
    final dark = style == ClerkMaterialButtonStyle.dark;
    final themeExtension = ClerkAuth.themeExtensionOf(context);

    final color = dark
        ? ClerkCustomColors.primaryBlue
        : Colors.transparent;

    final textColor = dark
        ? Colors.white
        : ClerkCustomColors.primaryBlue;

    final child = DefaultTextStyle(
      style: TextStyle(
        color: textColor,
        fontSize: dark ? 16.0 : 14.0,
        fontWeight: FontWeight.w500,
        letterSpacing: 0,
        height: 1.0,
        overflow: TextOverflow.ellipsis,
      ),
      child: IconTheme(
        data: IconThemeData(color: textColor, size: dark ? 20.0 : 16.0),
        child: Padding(
          padding: dark ? horizontalPadding4 : EdgeInsets.zero,
          child: label,
        ),
      ),
    );

    return SizedBox(
      height: dark ? 50.0 : height,
      width: square ? height : null,
      child: FilledButton(
        onPressed: onPressed,
        style: ButtonStyle(
          padding: WidgetStateProperty.all(EdgeInsets.zero),
          backgroundColor: WidgetStateProperty.all(color),
          foregroundColor: WidgetStateProperty.all(textColor),
          elevation: WidgetStateProperty.all(0),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(dark ? 25 : 0),
              side: BorderSide.none,
            ),
          ),
        ),
        child: child,
      ),
    );
  }
}
