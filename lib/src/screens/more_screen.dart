// lib/src/screens/more_screen.dart
import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_strings.dart';
import '../utils/app_theme.dart';
import '../widgets/design.dart';
import 'about_screen.dart';
import 'privacy_policy_screen.dart';
import 'recommendations_screen.dart';

/// "Mai mult" tab: secondary destinations that don't have their own tab.
class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  void _open(BuildContext context, Widget screen, {bool needsBack = true}) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => needsBack ? _WithBackButton(child: screen) : screen,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.only(bottom: navBarClearance(context) + 8),
        children: [
          const ScreenHeader(eyebrow: S.navMoreShort, title: S.navMore),
          _MoreTile(
            icon: Icons.checklist_rounded,
            label: S.navRecomandari,
            onTap: () => _open(context, const RecommendationsScreen()),
          ),
          _MoreTile(
            icon: Icons.info_outline_rounded,
            label: S.navDespreNoi,
            onTap: () => _open(context, const AboutScreen()),
          ),
          _MoreTile(
            icon: Icons.privacy_tip_outlined,
            label: S.privacyPolicyTitle,
            onTap: () =>
                _open(context, const PrivacyPolicyScreen(), needsBack: false),
          ),
        ],
      ),
    );
  }
}

class _MoreTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _MoreTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 6),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        child: ListTile(
          onTap: onTap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: AppColors.earth.withValues(alpha: 0.08)),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 6,
          ),
          leading: Icon(icon, color: AppColors.green),
          title: Text(label, style: displayStyle(19)),
          trailing: const Icon(
            Icons.chevron_right_rounded,
            color: AppColors.green,
          ),
        ),
      ),
    );
  }
}

/// Tab screens have no AppBar; adds a floating back button when pushed.
class _WithBackButton extends StatelessWidget {
  final Widget child;
  const _WithBackButton({required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        Positioned(
          top: MediaQuery.paddingOf(context).top + 8,
          left: 8,
          child: Material(
            color: AppColors.cream.withValues(alpha: 0.9),
            shape: const CircleBorder(),
            child: IconButton(
              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () => Navigator.maybePop(context),
            ),
          ),
        ),
      ],
    );
  }
}
