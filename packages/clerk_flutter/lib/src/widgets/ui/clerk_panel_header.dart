import 'package:clerk_flutter/src/widgets/control/clerk_auth.dart';
import 'package:clerk_flutter/src/widgets/ui/clerk_cached_image.dart';
import 'package:clerk_flutter/src/widgets/ui/common.dart';
import 'package:clerk_flutter/src/widgets/ui/style/clerk_theme.dart';
import 'package:flutter/material.dart';

/// A Generic header widget for use across the Clerk UI
///
@immutable
class ClerkPanelHeader extends StatelessWidget {
  /// Constructor for [ClerkPanelHeader]
  const ClerkPanelHeader({
    super.key,
    this.subtitle,
    this.title,
    this.padding = horizontalPadding24,
    this.customLogo,
  });

  /// The title, if other than the app title
  final String? title;

  /// Subtitle if required
  final String? subtitle;

  /// Padding around the content
  final EdgeInsets padding;

  /// Custom logo widget to display instead of the default app logo
  final Widget? customLogo;

  @override
  Widget build(BuildContext context) {
    final display = ClerkAuth.displayConfigOf(context);
    final themeExtension = ClerkAuth.themeExtensionOf(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        // "Welcome back" text
        Padding(
          padding: const EdgeInsets.only(top: 20),
          child: Center(
            child: Text(
              'Welcome back',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: ClerkCustomColors.primaryOrange,
                letterSpacing: 0,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        Padding(
          padding: verticalPadding32,
          child: Center(
            child: SizedBox(
              height: 40.0,
              child: customLogo ??
                  (display.logoUrl?.isNotEmpty == true
                      ? ClerkCachedImage(display.logoUrl!)
                      : defaultOrgLogo),
            ),
          ),
        ),
        Padding(
          padding: padding,
          child: Text(
            title ?? display.applicationName,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: themeExtension.styles.heading,
          ),
        ),
        if (subtitle case String subtitle) //
          Padding(
            padding: padding,
            child: Text(
              subtitle,
              textAlign: TextAlign.center,
              maxLines: 2,
              style: themeExtension.styles.subheading,
            ),
          ),
        verticalMargin32,
      ],
    );
  }
}
