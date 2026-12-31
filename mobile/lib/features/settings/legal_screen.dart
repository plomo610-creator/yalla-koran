import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/services/app_controller.dart';
import '../../core/theme/app_theme.dart';

class LegalScreen extends StatelessWidget {
  final AppController controller;
  const LegalScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final s = controller.s;
    final items = [
      (
        icon: Icons.verified_user_rounded,
        title: s.tr('حماية الخصوصية (Google Play Ready)', 'Confidentialité (Google Play)', 'Privacy Policy (Google Play Ready)'),
        body: s.tr(
          'لا يقوم تطبيق Yalla Koran بجمع أي بيانات شخصية حساسة. تُخزَّن تفضيلات الفرق والمباريات ورمز الإشعارات (FCM) محلياً أو على الخادم فقط لإرسال التنبيهات التي طلبتها.',
          'Yalla Koran ne collecte aucune donnée personnelle sensible. Vos favoris et votre jeton FCM servent uniquement à livrer vos alertes de match.',
          'Yalla Koran does not collect sensitive personal identity data. Favorites and FCM tokens are used solely to deliver the match alerts you opt into.',
        ),
      ),
      (
        icon: Icons.tv_off_rounded,
        title: s.tr('احترام حقوق البث والشعارات', 'Droits de diffusion & logos', 'Broadcast & Trademark Compliance'),
        body: s.tr(
          'لا يبث التطبيق أي روابط مقرصنة أو غير رسمية، ويعرض فقط أسماء القنوات الرسمية الناقلة للمباريات. يتم تحميل شعارات الفرق ديناميكياً عبر مزوّد بيانات كرة القدم لأغراض التعريف فقط (مع شارات بديلة عند غياب الاتصال)، وبدون تخزين أي أصول محمية داخل التطبيق.',
          'Aucune diffusion piratée n’est proposée. Seules les chaînes officielles sont affichées. Les logos d’équipes sont chargés dynamiquement depuis l’API sportive à des fins d’identification uniquement, avec écussons de secours hors-ligne.',
          'No pirated or unauthorized streams are hosted or linked. Only official broadcast channel listings are shown. Team crests are loaded dynamically from the sports data API for identification purposes only, with monogram fallbacks offline.',
        ),
      ),
      (
        icon: Icons.ads_click_rounded,
        title: s.tr('الإعلانات والربح (AdMob / Freemium)', 'Publicités & Freemium', 'Ads & Freemium Policy'),
        body: s.tr(
          'التطبيق مجاني على Google Play مع بنية مهيأة لإعلانات AdMob خفيفة وغير مزعجة، مع خيار Yalla Koran Pro لإزالة الإعلانات وتفعيل التنبيهات غير المحدودة.',
          'Application gratuite avec emplacement AdMob léger prêt à l’emploi, et option Pro pour supprimer les pubs.',
          'Free on Google Play with light AdMob-ready placement and an optional Yalla Koran Pro upgrade for an ad-free experience.',
        ),
      ),
      (
        icon: Icons.mail_outline_rounded,
        title: s.tr('التواصل والدعم', 'Contact & Support', 'Support Contact'),
        body: '${AppConstants.supportEmail}\n${AppConstants.privacyUrl}',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(s.settingsPrivacy)),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, idx) {
          final item = items[idx];
          return Container(
            padding: const EdgeInsets.all(16),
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
                    Icon(item.icon, color: AppTheme.emerald, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        item.title,
                        style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  item.body,
                  style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13, height: 1.5),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
