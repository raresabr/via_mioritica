// lib/src/screens/home_screen.dart
import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_strings.dart';
import '../utils/app_theme.dart';
import '../widgets/design.dart';

/// Landing tab: hero photo, brand mark, tagline and a single entry card.
/// Navigation lives in the bottom bar only, so no tab shortcuts here.
class HomeScreen extends StatelessWidget {
  /// Called when the "Traseul Via Mioritica" card is tapped.
  final VoidCallback onOpenTrail;

  const HomeScreen({super.key, required this.onOpenTrail});

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return Scaffold(
      backgroundColor: AppColors.night,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/home_hero.webp',
            fit: BoxFit.cover,
            alignment: const Alignment(0.1, 0),
            errorBuilder: (_, _, _) => const ColoredBox(color: AppColors.night),
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0, 0.3, 0.45, 0.85],
                colors: [
                  Color(0xB3F5EFE2),
                  Color(0x00F5EFE2),
                  Color(0x00211D17),
                  Color(0xE6211D17),
                ],
              ),
            ),
          ),
          Positioned(
            top: top + 28,
            left: 24,
            right: 24,
            child: FadeSlideIn(
              dy: 16,
              child: Column(
                children: [
                  Text(
                    'M',
                    style: displayStyle(
                      64,
                      color: AppColors.green,
                      weight: FontWeight.w700,
                      height: 1,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    S.appName.toUpperCase(),
                    textAlign: TextAlign.center,
                    style: displayStyle(
                      34,
                      color: AppColors.night,
                      weight: FontWeight.w600,
                    ).copyWith(letterSpacing: 2),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(width: 28, height: 1.5, color: AppColors.green),
                      const SizedBox(width: 10),
                      const Text(
                        S.homeSlogan,
                        style: TextStyle(
                          fontSize: 12,
                          letterSpacing: 2.6,
                          fontWeight: FontWeight.w600,
                          color: AppColors.night,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(width: 28, height: 1.5, color: AppColors.green),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: navBarClearance(context) + 8,
            child: FadeSlideIn(
              index: 1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    S.homeHeroTagline,
                    style: displayStyle(
                      28,
                      color: Colors.white,
                      height: 1.2,
                    ).copyWith(fontStyle: FontStyle.italic),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      for (final c in const [
                        Color(0xFF002B7F),
                        Color(0xFFFCD116),
                        Color(0xFFCE1126),
                      ])
                        Container(width: 22, height: 3, color: c),
                    ],
                  ),
                  const SizedBox(height: 18),
                  PressableScale(
                    onTap: onOpenTrail,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.cream.withValues(alpha: 0.95),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.location_on_rounded,
                            color: AppColors.green,
                            size: 34,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  S.homeTrailTitle,
                                  style: displayStyle(
                                    19,
                                    weight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  S.homeTrailSubtitle,
                                  style: TextStyle(
                                    fontSize: 13.5,
                                    height: 1.35,
                                    color: AppColors.textMuted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.chevron_right_rounded,
                            color: AppColors.green,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
