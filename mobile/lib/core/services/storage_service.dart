import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';
import '../models/match_models.dart';

class StorageService {
  static const _kFavorites = 'yk_favorites_v1';
  static const _kLang = 'yk_lang_v1';
  static const _kApiUrl = 'yk_api_url_v1';
  static const _kIsPro = 'yk_is_pro_v1';
  static const _kDeviceId = 'yk_device_id_v1';
  static const _kMasterPush = 'yk_master_push_v1';

  Future<SharedPreferences> get _prefs => SharedPreferences.getInstance();

  Future<String> getOrCreateDeviceId() async {
    final p = await _prefs;
    var id = p.getString(_kDeviceId);
    if (id == null || id.isEmpty) {
      id = 'yk-android-${DateTime.now().millisecondsSinceEpoch}';
      await p.setString(_kDeviceId, id);
    }
    return id;
  }

  Future<String> loadLang() async {
    final p = await _prefs;
    return p.getString(_kLang) ?? 'ar';
  }

  Future<void> saveLang(String lang) async {
    final p = await _prefs;
    await p.setString(_kLang, lang);
  }

  Future<String> loadApiUrl() async {
    final p = await _prefs;
    return p.getString(_kApiUrl) ?? AppConstants.defaultApiBaseUrl;
  }

  Future<void> saveApiUrl(String url) async {
    final p = await _prefs;
    await p.setString(_kApiUrl, url.trim());
  }

  Future<bool> loadIsPro() async {
    final p = await _prefs;
    return p.getBool(_kIsPro) ?? false;
  }

  Future<void> saveIsPro(bool value) async {
    final p = await _prefs;
    await p.setBool(_kIsPro, value);
  }

  Future<bool> loadMasterPush() async {
    final p = await _prefs;
    return p.getBool(_kMasterPush) ?? true;
  }

  Future<void> saveMasterPush(bool value) async {
    final p = await _prefs;
    await p.setBool(_kMasterPush, value);
  }

  Future<Map<String, FavoriteRule>> loadFavorites() async {
    final p = await _prefs;
    final raw = p.getString(_kFavorites);
    if (raw == null || raw.isEmpty) return {};
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      final map = <String, FavoriteRule>{};
      for (final entry in list) {
        final rule = FavoriteRule.fromJson(entry as Map<String, dynamic>);
        map['${rule.itemType}:${rule.itemId}'] = rule;
      }
      return map;
    } catch (_) {
      return {};
    }
  }

  Future<void> saveFavorites(Map<String, FavoriteRule> favorites) async {
    final p = await _prefs;
    final encoded = jsonEncode(favorites.values.map((e) => e.toJson()).toList());
    await p.setString(_kFavorites, encoded);
  }
}
