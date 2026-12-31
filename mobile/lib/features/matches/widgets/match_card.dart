import 'package:flutter/material.dart';
import '../../../core/models/match_models.dart';
import '../../../core/services/app_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/time_utils.dart';
import 'team_badge.dart';

class MatchCard extends StatelessWidget {
  final FootballMatch match;
  final AppController controller;
  final VoidCallback onTap;
  final VoidCallback onAlertTap;

  const MatchCard({
    super.key,
    required this.match,
    required this.controller,
    required this.onTap,
    required this.onAlertTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = controller.s;
    final lang = controller.lang;
    final isFav = controller.isFavorite('match', match.id);
    final localTime = TimeUtils.formatLocalKickoff(match.kickoffUtc);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: match.isLive
              ? AppTheme.liveRed.withValues(alpha: 0.5)
              : isFav
                  ? AppTheme.emerald.withValues(alpha: 0.45)
                  : AppTheme.borderSubtle,
          width: match.isLive ? 1.3 : 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Column(
              children: [
                // Top row: home team | score/time | away team
                Row(
                  children: [
                    // Home
                    Expanded(
                      child: Column(
                        children: [
                          TeamBadge(team: match.home, size: 42),
                          const SizedBox(height: 6),
                          Text(
                            match.home.localizedName(lang),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Center status & score
                    SizedBox(
                      width: 104,
                      child: Column(
                        children: [
                          if (match.isLive) ...[
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: AppTheme.liveRed.withValues(alpha: 0.16),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: AppTheme.liveRed.withValues(alpha: 0.55)),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 6,
                                    height: 6,
                                    decoration: const BoxDecoration(
                                      color: AppTheme.liveRed,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    "${match.minute ?? 1}'",
                                    style: const TextStyle(
                                      color: AppTheme.liveRed,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '${match.homeScore ?? 0} - ${match.awayScore ?? 0}',
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                                color: AppTheme.textPrimary,
                                letterSpacing: 1.5,
                              ),
                            ),
                          ] else if (match.isFinished) ...[
                            Text(
                              s.finished,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.textMuted,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${match.homeScore ?? 0} - ${match.awayScore ?? 0}',
                              style: const TextStyle(
                                fontSize: 21,
                                fontWeight: FontWeight.w800,
                                color: AppTheme.textPrimary,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ] else ...[
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppTheme.emerald.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                localTime,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w900,
                                  color: AppTheme.emerald,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              TimeUtils.localTimezoneBadge(),
                              style: const TextStyle(
                                fontSize: 10,
                                color: AppTheme.textMuted,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),

                    // Away
                    Expanded(
                      child: Column(
                        children: [
                          TeamBadge(team: match.away, size: 42),
                          const SizedBox(height: 6),
                          Text(
                            match.away.localizedName(lang),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.only(top: 8),
                  decoration: const BoxDecoration(
                    border: Border(
                      top: BorderSide(color: AppTheme.borderSubtle, width: 0.7),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.tv_rounded, size: 14, color: AppTheme.gold),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          match.channels.isEmpty
                              ? 'TBA'
                              : match.channels.map((c) => c.name).join(' • '),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: AppTheme.textSecondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      InkWell(
                        onTap: onAlertTap,
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                          decoration: BoxDecoration(
                            color: isFav
                                ? AppTheme.emerald.withValues(alpha: 0.16)
                                : AppTheme.bgElevated,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isFav
                                  ? AppTheme.emerald.withValues(alpha: 0.6)
                                  : AppTheme.borderSubtle,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                isFav
                                    ? Icons.notifications_active_rounded
                                    : Icons.notifications_none_rounded,
                                size: 14,
                                color: isFav ? AppTheme.emerald : AppTheme.textSecondary,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                isFav
                                    ? s.tr('مفعل', 'Actif', 'On')
                                    : s.tr('تنبيه', 'Alerte', 'Alert'),
                                style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  color: isFav ? AppTheme.emerald : AppTheme.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
