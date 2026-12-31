import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TimeUtils {
  /// Converts an ISO-8601 UTC string into the device's local DateTime.
  static DateTime toLocal(String utcIso) {
    final parsed = DateTime.tryParse(utcIso);
    if (parsed == null) return DateTime.now();
    return parsed.toUtc().toLocal();
  }

  /// Formats kickoff time in device local timezone (HH:mm).
  static String formatLocalKickoff(String utcIso) {
    final local = toLocal(utcIso);
    return DateFormat('HH:mm').format(local);
  }

  /// Returns device timezone offset label like "GMT+1" or "GMT+0".
  static String localTimezoneBadge() {
    final offset = DateTime.now().timeZoneOffset;
    final hours = offset.inHours;
    final mins = offset.inMinutes.remainder(60).abs();
    final sign = hours >= 0 && offset.inMinutes >= 0 ? '+' : '-';
    final absHours = hours.abs();
    if (mins == 0) return 'GMT$sign$absHours';
    return 'GMT$sign$absHours:${mins.toString().padLeft(2, '0')}';
  }

  /// Returns YYYY-MM-DD key for date API queries.
  static String dateKey(DateTime date) {
    return '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  /// Friendly countdown label before kickoff.
  static String countdownText(String utcIso, String langCode) {
    final diff = toLocal(utcIso).difference(DateTime.now());
    if (diff.isNegative) {
      return langCode == 'ar' ? 'تبدأ قريباً' : langCode == 'fr' ? 'Bientôt' : 'Starting soon';
    }
    final hours = diff.inHours;
    final minutes = diff.inMinutes.remainder(60);
    if (hours > 24) {
      final days = diff.inDays;
      return langCode == 'ar'
          ? 'بعد $days يوم'
          : langCode == 'fr'
              ? 'Dans $days j'
              : 'In $days d';
    }
    if (hours > 0) {
      return langCode == 'ar'
          ? 'بعد $hoursس $minutesد'
          : langCode == 'fr'
              ? 'Dans ${hours}h ${minutes}m'
              : 'In ${hours}h ${minutes}m';
    }
    return langCode == 'ar'
        ? 'بعد $minutes دقيقة'
        : langCode == 'fr'
            ? 'Dans $minutes min'
            : 'In $minutes min';
  }

  static String shortWeekday(DateTime date, String langCode) {
    const ar = ['إثن', 'ثلا', 'أرب', 'خمي', 'جمع', 'سبت', 'أحد'];
    const fr = ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Dim'];
    const en = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final idx = date.weekday - 1;
    if (langCode == 'ar') return ar[idx];
    if (langCode == 'fr') return fr[idx];
    return en[idx];
  }

  static String dayLabel(DateTime date, String langCode) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(date.year, date.month, date.day);
    final diff = target.difference(today).inDays;
    if (diff == 0) return langCode == 'ar' ? 'اليوم' : langCode == 'fr' ? "Auj." : 'Today';
    if (diff == -1) return langCode == 'ar' ? 'أمس' : langCode == 'fr' ? 'Hier' : 'Yest.';
    if (diff == 1) return langCode == 'ar' ? 'غداً' : langCode == 'fr' ? 'Dem.' : 'Tom.';
    return shortWeekday(date, langCode);
  }
}

Color parseHexColor(String hex, {Color fallback = const Color(0xFF008751)}) {
  final cleaned = hex.replaceAll('#', '').trim();
  if (cleaned.length == 6) {
    final val = int.tryParse('FF$cleaned', radix: 16);
    if (val != null) return Color(val);
  }
  return fallback;
}
