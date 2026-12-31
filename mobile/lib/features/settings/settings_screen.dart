import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/services/app_controller.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/time_utils.dart';
import 'legal_screen.dart';

class SettingsScreen extends StatefulWidget {
  final AppController controller;
  const SettingsScreen({super.key, required this.controller});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late TextEditingController _apiCtrl;
  bool _testing = false;
  String? _testResult;

  @override
  void initState() {
    super.initState();
    _apiCtrl = TextEditingController(text: widget.controller.apiUrl);
  }

  @override
  void dispose() {
    _apiCtrl.dispose();
    super.dispose();
  }

  Future<void> _saveAndTestApi() async {
    setState(() {
      _testing = true;
      _testResult = null;
    });
    final health = await widget.controller.updateApiUrl(_apiCtrl.text);
    if (!mounted) return;
    setState(() {
      _testing = false;
      if (_apiCtrl.text.trim().isEmpty) {
        _testResult = widget.controller.s.tr(
          'تم التبديل إلى الوضع المحلي السريع.',
          'Mode démo hors-ligne activé.',
          'Switched to offline demo mode.',
        );
      } else if (health != null) {
        _testResult =
            '✅ ${health['service']} (${health['provider']} • ${health['cache']})';
      } else {
        _testResult = widget.controller.s.tr(
          'تعذر الاتصال بالخادم — سيبقى التطبيق يشتغل بالوضع المحلي.',
          'Serveur inaccessible — repli hors-ligne actif.',
          'Server unreachable — staying on offline fallback.',
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final s = c.s;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        children: [
          // App identity card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF10281F), Color(0xFF0A1713)],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppTheme.emerald.withValues(alpha: 0.35)),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset(
                    'assets/images/yalla_koran_logo.png',
                    width: 56,
                    height: 56,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Yalla Koran',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
                      ),
                      Text(
                        'v${AppConstants.appVersion} • ${c.isPro ? "PRO" : "FREE MVP"}',
                        style: TextStyle(
                          fontSize: 12,
                          color: c.isPro ? AppTheme.gold : AppTheme.emerald,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Freemium Pro toggle preview
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.bgCard,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppTheme.gold.withValues(alpha: 0.45)),
            ),
            child: Row(
              children: [
                const Icon(Icons.workspace_premium_rounded, color: AppTheme.gold, size: 30),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.upgradePro,
                        style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                      ),
                      Text(
                        s.tr(
                          'بدون إعلانات • مفضلة غير محدودة (معاينة)',
                          'Sans pub • Favoris illimités (aperçu)',
                          'Ad-free • Unlimited alerts (preview)',
                        ),
                        style: const TextStyle(color: AppTheme.textSecondary, fontSize: 11.5),
                      ),
                    ],
                  ),
                ),
                Switch(
                  activeThumbColor: AppTheme.gold,
                  value: c.isPro,
                  onChanged: c.setPro,
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Language selector
          _SectionCard(
            title: s.settingsLanguage,
            icon: Icons.language_rounded,
            child: Wrap(
              spacing: 8,
              children: [
                ChoiceChip(
                  label: const Text('العربية'),
                  selected: c.lang == 'ar',
                  onSelected: (_) => c.setLanguage('ar'),
                ),
                ChoiceChip(
                  label: const Text('Français'),
                  selected: c.lang == 'fr',
                  onSelected: (_) => c.setLanguage('fr'),
                ),
                ChoiceChip(
                  label: const Text('English'),
                  selected: c.lang == 'en',
                  onSelected: (_) => c.setLanguage('en'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Timezone & Push
          _SectionCard(
            title: s.settingsTimezone,
            icon: Icons.schedule_rounded,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    s.autoDetected,
                    style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppTheme.emerald.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    TimeUtils.localTimezoneBadge(),
                    style: const TextStyle(
                      color: AppTheme.emerald,
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          _SectionCard(
            title: s.tr('إشعارات FCM', 'Notifications FCM', 'FCM Push Alerts'),
            icon: Icons.notifications_rounded,
            child: SwitchListTile(
              contentPadding: EdgeInsets.zero,
              activeThumbColor: AppTheme.emerald,
              title: Text(
                s.tr('تفعيل تنبيهات المباريات والأهداف', 'Activer alertes matchs & buts', 'Enable match & goal alerts'),
                style: const TextStyle(fontSize: 13),
              ),
              value: c.masterPushEnabled,
              onChanged: c.setMasterPush,
            ),
          ),

          const SizedBox(height: 12),

          // Backend API URL config
          _SectionCard(
            title: s.settingsApi,
            icon: Icons.dns_rounded,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _apiCtrl,
                  decoration: InputDecoration(
                    hintText: 'https://api.yallakoran.app (optional)',
                    filled: true,
                    fillColor: AppTheme.bgPrimary,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppTheme.borderSubtle),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppTheme.emerald,
                      foregroundColor: const Color(0xFF042213),
                    ),
                    onPressed: _testing ? null : _saveAndTestApi,
                    icon: _testing
                        ? const SizedBox(
                            width: 14,
                            height: 14,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.sync_rounded, size: 18),
                    label: Text(
                      s.tr('حفظ واختبار الاتصال', 'Enregistrer & tester', 'Save & Test Connection'),
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                ),
                if (_testResult != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    _testResult!,
                    style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
                  ),
                ],
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Legal & Privacy
          ListTile(
            tileColor: AppTheme.bgCard,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: AppTheme.borderSubtle),
            ),
            leading: const Icon(Icons.privacy_tip_rounded, color: AppTheme.emerald),
            title: Text(s.settingsPrivacy, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => LegalScreen(controller: c)),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;

  const _SectionCard({
    required this.title,
    required this.icon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: AppTheme.emerald),
              const SizedBox(width: 8),
              Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
            ],
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}
