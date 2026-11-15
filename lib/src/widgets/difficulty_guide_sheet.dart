// lib/src/widgets/difficulty_guide_sheet.dart
import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_strings.dart';
import '../utils/app_theme.dart';
import '../utils/difficulty.dart';
import 'design.dart';

/// "Cum se clasifică o etapă de drumeție?" — thresholds from the client guide.
class DifficultyGuideSheet extends StatelessWidget {
  const DifficultyGuideSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.9,
      ),
      builder: (_) => const DifficultyGuideSheet(),
    );
  }

  static const _levels = <_Level>[
    _Level(
      Difficulty.easy,
      '≤ 4 ore',
      '≤ 300 m urcare',
      'Teren accesibil (drumuri, poteci bine conturate). Potrivit pentru '
          'majoritatea drumeților, inclusiv începători.',
    ),
    _Level(
      Difficulty.medium,
      '4 – 6 ore',
      '300 – 600 m urcare',
      'Teren variat (poteci, drumuri forestiere, urcări susținute). '
          'Necesită o condiție fizică acceptabilă.',
    ),
    _Level(
      Difficulty.hard,
      '6 – 8 ore',
      '600 – 1.000 m urcare',
      'Teren solicitant (poteci înguste, pietriș, urcări/coborâri '
          'accentuate). Pentru drumeți cu experiență.',
    ),
    _Level(
      Difficulty.veryHard,
      '> 8 ore',
      '> 1.000 m urcare',
      'Teren tehnic (pasaje expuse, traversări, grohotiș). Pentru drumeți '
          'foarte bine antrenați.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return GlassSheet(
      child: ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        children: [
          Text(S.difficultyGuideTitle, style: displayStyle(26)),
          const SizedBox(height: 8),
          const Text(
            S.difficultyGuideIntro,
            style: TextStyle(color: AppColors.textMuted, height: 1.4),
          ),
          const SizedBox(height: 16),
          for (final level in _levels) ...[
            _LevelTile(level: level),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 4),
          const Text(
            S.difficultyGuideFactors,
            style: TextStyle(fontSize: 13, height: 1.4),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.segmentRed,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Text(
              S.difficultyGuideDisclaimer,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontStyle: FontStyle.italic,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Level {
  final Difficulty difficulty;
  final String duration;
  final String ascent;
  final String description;
  const _Level(this.difficulty, this.duration, this.ascent, this.description);
}

class _LevelTile extends StatelessWidget {
  final _Level level;
  const _LevelTile({required this.level});

  @override
  Widget build(BuildContext context) {
    final color = level.difficulty.color;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(width: 8, color: color),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      level.difficulty.label,
                      style: displayStyle(20, color: color),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${level.duration}  ·  ${level.ascent}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      level.description,
                      style: const TextStyle(
                        fontSize: 13,
                        height: 1.35,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
