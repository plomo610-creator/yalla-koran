import 'package:flutter/material.dart';
import '../../../core/services/app_controller.dart';
import '../../../core/theme/app_theme.dart';

/// Light, policy-friendly AdMob banner container.
/// Automatically hides when the user enables Yalla Koran Pro (Freemium).
/// Replace with google_mobile_ads AdWidget using real unit IDs before Play Store launch.
class AdBannerSlot extends StatelessWidget {
  final AppController controller;
  const AdBannerSlot({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    if (controller.isPro) return const SizedBox.shrink();
    final s = controller.s;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.bgElevated,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.borderSubtle),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: AppTheme.gold.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Text(
              'AD',
              style: TextStyle(
                color: AppTheme.gold,
                fontSize: 10,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              s.adLabel,
              style: const TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(
            s.tr('إزالة؟ Pro', 'Sans pub?', 'Remove?'),
            style: const TextStyle(
              color: AppTheme.emerald,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
