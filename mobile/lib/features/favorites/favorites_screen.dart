import 'package:flutter/material.dart';
import '../../core/services/app_controller.dart';
import '../../core/services/local_data_service.dart';
import '../../core/theme/app_theme.dart';
import '../matches/widgets/team_badge.dart';

class FavoritesScreen extends StatelessWidget {
  final AppController controller;
  const FavoritesScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final s = controller.s;
    final lang = controller.lang;
    final favMatches = controller.favoriteMatches;
    final favTeams = controller.favoriteTeams;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          Row(
            children: [
              const Icon(Icons.star_rounded, color: AppTheme.gold, size: 26),
              const SizedBox(width: 8),
              Text(
                s.navFavorites,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.emerald.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${favMatches.length + favTeams.length}',
                  style: const TextStyle(color: AppTheme.emerald, fontWeight: FontWeight.w900),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          // Quick Add Popular Teams
          Text(
            s.quickAddTeams,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 98,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: LocalDataService.popularTeams.length,
              separatorBuilder: (_, _) => const SizedBox(width: 10),
              itemBuilder: (context, idx) {
                final team = LocalDataService.popularTeams[idx];
                final isFav = controller.isFavorite('team', team.id);
                return InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => controller.toggleFavorite(
                    itemType: 'team',
                    itemId: team.id,
                    displayName: team.localizedName(lang),
                  ),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: 84,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isFav
                          ? AppTheme.emerald.withValues(alpha: 0.14)
                          : AppTheme.bgCard,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isFav ? AppTheme.emerald : AppTheme.borderSubtle,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            TeamBadge(team: team, size: 42),
                            if (isFav)
                              Positioned(
                                right: -4,
                                top: -4,
                                child: Container(
                                  decoration: const BoxDecoration(
                                    color: AppTheme.emerald,
                                    shape: BoxShape.circle,
                                  ),
                                  padding: const EdgeInsets.all(2),
                                  child: const Icon(
                                    Icons.check_rounded,
                                    size: 11,
                                    color: Color(0xFF042213),
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          team.localizedName(lang),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 22),

          // Saved Match Alerts
          Text(
            s.favMatchesTitle,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),

          if (favMatches.isEmpty && favTeams.isEmpty)
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: AppTheme.bgCard,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppTheme.borderSubtle),
              ),
              child: Column(
                children: [
                  const Icon(Icons.notifications_none_rounded, size: 44, color: AppTheme.textMuted),
                  const SizedBox(height: 10),
                  Text(
                    s.noFavMatches,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13.5, height: 1.45),
                  ),
                ],
              ),
            )
          else ...[
            ...favMatches.map(
              (rule) => Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppTheme.bgCard,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.emerald.withValues(alpha: 0.35)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.notifications_active_rounded, color: AppTheme.emerald),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            rule.displayName,
                            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13.5),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            [
                              if (rule.notifyPreMatch) '-${rule.preMatchMinutes}m',
                              if (rule.notifyKickoff) s.kickoffAlert,
                              if (rule.notifyGoals) s.goalsAlert,
                              if (rule.notifyFullTime) s.fullTimeAlert,
                            ].join(' • '),
                            style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => controller.toggleFavorite(
                        itemType: rule.itemType,
                        itemId: rule.itemId,
                        displayName: rule.displayName,
                      ),
                      icon: const Icon(Icons.delete_outline_rounded, color: AppTheme.liveRed),
                    ),
                  ],
                ),
              ),
            ),
            if (favTeams.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                s.favTeamsTitle,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              ...favTeams.map(
                (rule) => Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: AppTheme.bgCard,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppTheme.borderSubtle),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.shield_rounded, color: AppTheme.gold, size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(rule.displayName, style: const TextStyle(fontWeight: FontWeight.w700)),
                      ),
                      Switch(
                        activeThumbColor: AppTheme.emerald,
                        value: rule.notifyGoals,
                        onChanged: (v) => controller.saveFavoriteRule(rule.copyWith(notifyGoals: v)),
                      ),
                      IconButton(
                        onPressed: () => controller.toggleFavorite(
                          itemType: rule.itemType,
                          itemId: rule.itemId,
                          displayName: rule.displayName,
                        ),
                        icon: const Icon(Icons.close_rounded, size: 18, color: AppTheme.textMuted),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ],
      ),
    );
  }
}
