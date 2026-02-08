import 'package:clerk_auth/clerk_auth.dart' as clerk;
import 'package:clerk_flutter/src/widgets/control/clerk_auth.dart';
import 'package:clerk_flutter/src/widgets/ui/clerk_cached_image.dart';
import 'package:clerk_flutter/src/widgets/ui/common.dart';
import 'package:clerk_flutter/src/widgets/ui/style/clerk_theme.dart';
import 'package:flutter/material.dart';

/// should we invert the logo for dark mode?
extension on clerk.SocialConnection {
  bool get invertLogoForDarkMode => const [
        clerk.Strategy.oauthApple,
        clerk.Strategy.oauthGithub,
        clerk.Strategy.oauthX,
        clerk.Strategy.oauthTiktok,
        clerk.Strategy.oauthNotion,
        clerk.Strategy.oauthVercel,
      ].contains(strategy);
}

/// The [SocialConnectionButton] is to be used with the authentication flow when working with
/// a an oAuth provider. When there is sufficient space, an [Icon] and [Text] description of
/// the provider. Else, just the [Icon].
///
@immutable
class SocialConnectionButton extends StatelessWidget {
  /// Constructs a new [SocialConnectionButton].
  const SocialConnectionButton({
    super.key,
    required this.connection,
    required this.onPressed,
  });

  /// Function to call when a strategy chosen
  final VoidCallback? onPressed;

  /// The oAuth provider this button represents.
  final clerk.SocialConnection connection;

  @override
  Widget build(BuildContext context) {
    final themeExtension = ClerkAuth.themeExtensionOf(context);
    return MaterialButton(
      onPressed: onPressed,
      elevation: 0,
      height: 50,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
        side: const BorderSide(
          color: ClerkCustomColors.primaryBlue,
          width: 1,
        ),
      ),
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      textColor: ClerkCustomColors.primaryBlue,
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final logo = SizedBox.square(
            dimension: 24,
            child: Center(
              child: connection.logoUrl.isNotEmpty
                  ? ClerkCachedImage(
                      connection.logoUrl,
                      invertColors: connection.invertLogoForDarkMode &&
                          themeExtension.brightness == Brightness.dark,
                      width: 24,
                    )
                  : Text(
                      connection.name.initials,
                      textAlign: TextAlign.center,
                      style: themeExtension.styles.heading.copyWith(
                        height: .1,
                        fontSize: 32,
                      ),
                    ),
            ),
          );
          if (constraints.maxWidth < 100.0) {
            return logo;
          }
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              logo,
              horizontalMargin8,
              Text(
                connection.name,
                maxLines: 1,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0,
                  color: ClerkCustomColors.primaryBlue,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
