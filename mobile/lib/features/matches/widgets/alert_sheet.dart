import 'package:flutter/material.dart';
import '../../../core/models/match_models.dart';
import '../../../core/services/app_controller.dart';
import '../../../core/theme/app_theme.dart';

Future<void> showMatchAlertSheet({
  required BuildContext context,
  required AppController controller,
  required FootballMatch match,
}) async {
  final s = controller.s;
  final displayName =
      '${match.home.localizedName(controller.lang)} vs ${match.away.localizedName(controller.lang)}';
  final existing = controller.getFavoriteRule('match', match.id) ??
      FavoriteRule(itemType: 'match', itemId: match.id, displayName: displayName);

  await showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppTheme.bgCard,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (ctx) {
      var rule = existing;
      return StatefulBuilder(
        builder: (context, setModalState) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppTheme.borderSubtle,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.notifications_active_rounded, color: AppTheme.emerald),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          s.alertSettings,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    displayName,
                    style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13),
                  ),
                  const SizedBox(height: 14),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    activeThumbColor: AppTheme.emerald,
                    title: Text(s.preMatchAlert),
                    value: rule.notifyPreMatch,
                    onChanged: (v) => setModalState(() => rule = rule.copyWith(notifyPreMatch: v)),
                  ),
                  if (rule.notifyPreMatch)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Wrap(
                        spacing: 8,
                        children: [10, 15, 30, 60].map((mins) {
                          final selected = rule.preMatchMinutes == mins;
                          return ChoiceChip(
                            label: Text('$mins ${s.tr('د', 'min', 'm')}'),
                            selected: selected,
                            onSelected: (_) =>
                                setModalState(() => rule = rule.copyWith(preMatchMinutes: mins)),
                          );
                        }).toList(),
                      ),
                    ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    activeThumbColor: AppTheme.emerald,
                    title: Text(s.kickoffAlert),
                    value: rule.notifyKickoff,
                    onChanged: (v) => setModalState(() => rule = rule.copyWith(notifyKickoff: v)),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    activeThumbColor: AppTheme.emerald,
                    title: Text(s.goalsAlert),
                    value: rule.notifyGoals,
                    onChanged: (v) => setModalState(() => rule = rule.copyWith(notifyGoals: v)),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    activeThumbColor: AppTheme.emerald,
                    title: Text(s.fullTimeAlert),
                    value: rule.notifyFullTime,
                    onChanged: (v) => setModalState(() => rule = rule.copyWith(notifyFullTime: v)),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            Navigator.pop(ctx);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                backgroundColor: AppTheme.bgElevated,
                                content: Text(
                                  '⚽ ${s.tr('تنبيه تجريبي:', 'Alerte test :', 'Test alert:')} $displayName (${rule.preMatchMinutes}m)',
                                  style: const TextStyle(color: AppTheme.textPrimary),
                                ),
                              ),
                            );
                          },
                          icon: const Icon(Icons.send_rounded, size: 16),
                          label: Text(s.testNotification),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: AppTheme.emerald,
                            foregroundColor: const Color(0xFF042213),
                          ),
                          onPressed: () async {
                            await controller.saveFavoriteRule(rule);
                            if (ctx.mounted) Navigator.pop(ctx);
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  backgroundColor: AppTheme.bgElevated,
                                  content: Text(
                                    s.tr('تم تفعيل التنبيهات بنجاح ✅', 'Alertes enregistrées ✅', 'Alerts saved ✅'),
                                    style: const TextStyle(color: AppTheme.emerald),
                                  ),
                                ),
                              );
                            }
                          },
                          child: Text(s.saveAlerts, style: const TextStyle(fontWeight: FontWeight.w800)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}
