class AppStrings {
  final String lang;
  const AppStrings(this.lang);

  bool get isAr => lang == 'ar';
  bool get isFr => lang == 'fr';

  String tr(String ar, String fr, String en) {
    if (isAr) return ar;
    if (isFr) return fr;
    return en;
  }

  String get navMatches => tr('المباريات', 'Matchs', 'Matches');
  String get navLive => tr('مباشر', 'Direct', 'Live');
  String get navFavorites => tr('المفضلة', 'Favoris', 'Favorites');
  String get navSettings => tr('الإعدادات', 'Réglages', 'Settings');

  String get allLeagues => tr('الكل', 'Tous', 'All');
  String get searchHint => tr('ابحث عن فريق أو بطولة...', 'Rechercher une équipe ou ligue...', 'Search team or league...');
  String get liveNow => tr('مباشر', 'DIRECT', 'LIVE');
  String get finished => tr('انتهت', 'FIN', 'FT');
  String get localTime => tr('التوقيت المحلي', 'Heure locale', 'Local time');
  String get officialChannels => tr('القنوات الرسمية الناقلة', 'Chaînes officielles', 'Official Channels');
  String get noIllegalStreams => tr(
        'معلومات القنوات الرسمية فقط — لا نبث مباريات غير مرخصة.',
        'Infos des chaînes officielles uniquement — aucun flux illégal.',
        'Official channel listings only — no unauthorized streams.',
      );

  String get eventsTab => tr('الأحداث', 'Événements', 'Events');
  String get statsTab => tr('الإحصائيات', 'Stats', 'Stats');
  String get lineupsTab => tr('التشكيلة', 'Compos', 'Lineups');
  String get infoTab => tr('معلومات', 'Infos', 'Info');

  String get matchNotStarted => tr('لم تبدأ المباراة بعد', 'Match pas encore commencé', 'Match has not started yet');
  String get stadium => tr('الملعب', 'Stade', 'Stadium');
  String get referee => tr('الحكم', 'Arbitre', 'Referee');
  String get round => tr('الجولة', 'Journée', 'Round');
  String get headToHead => tr('آخر المواجهات (H2H)', 'Confrontations (H2H)', 'Head to Head (H2H)');
  String get draws => tr('تعادل', 'Nuls', 'Draws');
  String get wins => tr('فوز', 'Victoires', 'Wins');

  String get alertSettings => tr('إعدادات التنبيهات', 'Alertes du match', 'Alert Preferences');
  String get preMatchAlert => tr('تنبيه قبل المباراة', 'Rappel avant match', 'Pre-match reminder');
  String get kickoffAlert => tr('انطلاق المباراة', 'Coup d’envoi', 'Kickoff');
  String get goalsAlert => tr('الأهداف', 'Buts', 'Goals');
  String get redCardsAlert => tr('البطاقات الحمراء', 'Cartons rouges', 'Red cards');
  String get fullTimeAlert => tr('نهاية المباراة', 'Fin du match', 'Full time');
  String get saveAlerts => tr('حفظ التنبيهات', 'Enregistrer', 'Save Alerts');
  String get testNotification => tr('تجربة إشعار', 'Tester une alerte', 'Test alert');

  String get favTeamsTitle => tr('الفرق المفضلة', 'Équipes favorites', 'Favorite Teams');
  String get favMatchesTitle => tr('المباريات المتابعة', 'Matchs suivis', 'Followed Matches');
  String get quickAddTeams => tr('أضف فرقك بسرعة', 'Ajout rapide d’équipes', 'Quick Add Teams');
  String get noFavMatches => tr(
        'اضغط على أيقونة الجرس أو النجمة بجانب أي مباراة باش توصل بتنبيه قبل الماتش والأهداف.',
        'Appuyez sur la cloche d’un match pour recevoir des alertes avant le coup d’envoi et les buts.',
        'Tap the bell or star on any match to get pre-match and goal alerts.',
      );

  String get settingsLanguage => tr('لغة التطبيق', 'Langue de l’app', 'App Language');
  String get settingsTimezone => tr('المنطقة الزمنية', 'Fuseau horaire', 'Timezone');
  String get autoDetected => tr('تحويل تلقائي لتوقيت الهاتف', 'Conversion automatique locale', 'Auto-converted to device time');
  String get settingsApi => tr('خادم البيانات (API + Redis)', 'Serveur API (Redis)', 'Backend API (Redis)');
  String get settingsPrivacy => tr('سياسة الخصوصية وحقوق البث', 'Confidentialité & Droits', 'Privacy & Copyright');
  String get upgradePro => tr('ترقية إلى Yalla Koran Pro', 'Passer à Yalla Koran Pro', 'Upgrade to Yalla Koran Pro');
  String get adLabel => tr('إعلان خفيف • AdMob Ready', 'Pub légère • AdMob Ready', 'Light Ad • AdMob Ready');
}
