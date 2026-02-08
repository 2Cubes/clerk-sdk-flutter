import 'dart:async';

import 'package:clerk_auth/clerk_auth.dart' as clerk;
import 'package:clerk_flutter/src/assets.dart';
import 'package:clerk_flutter/src/clerk_auth_state.dart';
import 'package:clerk_flutter/src/widgets/control/clerk_auth.dart';
import 'package:clerk_flutter/src/widgets/ui/common.dart';
import 'package:clerk_flutter/src/widgets/ui/style/clerk_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// The [ClerkVerticalCard] will provide a reusable frame for Clerk branded Widgets with a
/// vertical layout.
@immutable
class ClerkVerticalCard extends StatelessWidget {
  /// Constructs a new [ClerkVerticalCard].
  const ClerkVerticalCard({
    super.key,
    required this.topPortion,
    this.bottomPortion = emptyWidget,
  });

  /// Widget to be displayed in the elevated top card in the stack.
  final Widget topPortion;

  /// Widget to be displayed in the bottom card of the stack. Typically branding and a
  /// text based c.t.a.
  final Widget bottomPortion;

  @override
  Widget build(BuildContext context) {
    final displayConfig = ClerkAuth.displayConfigOf(context);
    final authState = ClerkAuth.of(context);
    final themeExtension = ClerkAuth.themeExtensionOf(context);
    final l10ns = displayConfig.showDevmodeWarning
        ? authState.localizationsOf(context)
        : null;

    return SafeArea(
      child: SizedBox(
        height: double.infinity,
        child: Material(
          borderRadius: BorderRadius.zero,
          clipBehavior: Clip.antiAlias,
          color: themeExtension.colors.background,
          child: Column(
            children: [
              // Error display section
              _ClerkErrorDisplay(authState: authState),
              Expanded(
                child: SizedBox(
                  width: double.infinity,
                  height: double.infinity,
                  child: SingleChildScrollView(
                    child: topPortion,
                  ),
                ),
              ),
              bottomPortion,
              if (displayConfig.branded) ...[
                Divider(
                  color: ClerkCustomColors.seashell,
                  thickness: 2.0,
                  height: 2.0,
                ),
                verticalMargin12,
                Center(
                  child: SvgPicture.asset(
                    ClerkAssets.securedByClerkLogo,
                    package: 'clerk_flutter',
                  ),
                ),
                verticalMargin12,
              ],
              if (l10ns case final l10ns?) ...[
                if (displayConfig.branded == false) //
                  verticalMargin12,
                Center(
                  child: Text(
                    l10ns.developmentMode,
                    style: themeExtension.styles.heading
                        .copyWith(color: Colors.orange),
                  ),
                ),
                verticalMargin12,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Widget to display authentication errors
class _ClerkErrorDisplay extends StatefulWidget {
  final ClerkAuthState authState;

  const _ClerkErrorDisplay({required this.authState});

  @override
  State<_ClerkErrorDisplay> createState() => _ClerkErrorDisplayState();
}

class _ClerkErrorDisplayState extends State<_ClerkErrorDisplay> {
  List<clerk.ClerkError> _displayedErrors = [];
  StreamSubscription<clerk.ClerkError>? _errorSubscription;

  @override
  void initState() {
    super.initState();
    _errorSubscription = widget.authState.errorStream.listen(_onErrorReceived);
  }

  @override
  void dispose() {
    _errorSubscription?.cancel();
    super.dispose();
  }

  void _onErrorReceived(clerk.ClerkError error) {
    setState(() {
      _displayedErrors = [error];
    });
  }

  void _dismissError(clerk.ClerkError error) {
    setState(() {
      _displayedErrors.remove(error);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_displayedErrors.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: _displayedErrors.map((error) {
          return Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFFEBEE),
              border: Border.all(color: const Color(0xFFE57373)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.error_outline,
                  color: Color(0xFFC62828),
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    error.toString(),
                    style: const TextStyle(
                      color: Color(0xFFC62828),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => _dismissError(error),
                  child: const Icon(
                    Icons.close,
                    color: Color(0xFFC62828),
                    size: 18,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
