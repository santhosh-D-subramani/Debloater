import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:systemappremover/Common/remote_config.dart';
import 'package:systemappremover/Common/Utils/logger.dart';
import 'package:systemappremover/Features/Home/Service/uad_model.dart';

const _log = AppLogger('UAD');

class CustomUrlResult {
  final bool isSuccess;
  final int count;
  final String? error;

  const CustomUrlResult({
    required this.isSuccess,
    this.count = 0,
    this.error,
  });
}

class UadApi {
  static const String _storageKey = 'uad_lists_cached';
  static const String _overridesKey = 'uad_overrides_cached';
  static const String _timeKey = 'last_fetch_time';
  static const String customUrlKey = 'user_custom_uad_url';
  static const String applyOverridesKey = 'apply_uad_overrides';

  /// SharedPreferences keys, exposed for the diagnostic report.
  static const String cachedListKey = _storageKey;
  static const String cachedOverridesKey = _overridesKey;
  static const String lastFetchKey = _timeKey;
  static const String _assetPath = 'assets/uad_lists.json';

  /// A payload smaller than this is treated as truncated/garbage and never
  /// replaces the cached list.
  static const int minValidEntries = 100;

  /// Payloads with fewer than 5,000 entries are from obsolete 2.4k snapshots
  /// and should be upgraded to the bundled 5.3k list.
  static const int minModernEntries = 5000;

  /// Larger payloads are ignored (the real list is ~400 KB).
  static const int maxPayloadBytes = 5 * 1024 * 1024;

  /// Background sync interval: 1 day (aligned with 1 day Remote Config interval).
  static const int syncIntervalMs = 24 * 60 * 60 * 1000;

  /// [urlProvider] / [overridesUrlProvider] / [syncDisabledProvider] / [client]
  /// exist so tests can run the sync without Firebase or a network.
  UadApi({
    http.Client? client,
    String Function()? urlProvider,
    String Function()? overridesUrlProvider,
    bool Function()? syncDisabledProvider,
  })  : _client = client,
        _urlProvider = urlProvider ?? _remoteConfigUrl,
        _overridesUrlProvider =
            overridesUrlProvider ?? _remoteConfigOverridesUrl,
        _syncDisabledProvider = syncDisabledProvider ?? _remoteConfigDisabled;

  final http.Client? _client;
  final String Function() _urlProvider;
  final String Function() _overridesUrlProvider;
  final bool Function() _syncDisabledProvider;

  /// Where the cloud copy of the list lives: Remote Config (`uad_api_url`) so
  /// it can be repointed without an app update, else the built-in Worker URL.
  static String _remoteConfigUrl() {
    try {
      return Config.uadApiUrl.trim();
    } catch (_) {
      // Remote Config isn't available (Firebase failed to start, tests).
      return Config.defaultUadApiUrl;
    }
  }

  static String _remoteConfigOverridesUrl() {
    try {
      return Config.uadOverridesUrl.trim();
    } catch (_) {
      return Config.defaultUadOverridesUrl;
    }
  }

  static bool _remoteConfigDisabled() {
    try {
      return Config.uadSyncDisabled;
    } catch (_) {
      return false;
    }
  }

  /// Returns user-specified custom URL if present in preferences, otherwise
  /// the active cloud / Remote Config URL.
  String effectiveUrl(SharedPreferences prefs) {
    final custom = prefs.getString(customUrlKey)?.trim();
    if (custom != null && custom.isNotEmpty) {
      return custom;
    }
    return _urlProvider();
  }

  /// Validates and sets a user-specified custom UAD list URL.
  /// Fetches the URL to ensure it yields a valid list before saving.
  Future<CustomUrlResult> setCustomUrl(
      SharedPreferences prefs, String url) async {
    final trimmed = url.trim();
    final Uri? uri = Uri.tryParse(trimmed);
    if (uri == null || uri.scheme != 'https' || uri.host.isEmpty) {
      return const CustomUrlResult(
        isSuccess: false,
        error: 'Please enter a valid HTTPS URL.',
      );
    }

    try {
      final response = await (_client?.get(uri) ?? http.get(uri))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode != 200) {
        return CustomUrlResult(
          isSuccess: false,
          error: 'Server returned HTTP ${response.statusCode}.',
        );
      }

      if (response.bodyBytes.length > maxPayloadBytes) {
        return const CustomUrlResult(
          isSuccess: false,
          error: 'File is too large (> 5 MB).',
        );
      }

      final parsed = parseList(response.body);
      if (parsed == null || parsed.length < minValidEntries) {
        return const CustomUrlResult(
          isSuccess: false,
          error:
              'Payload is not a valid UAD list (minimum 100 entries required).',
        );
      }

      await prefs.setString(customUrlKey, trimmed);
      await prefs.setString(_storageKey, response.body);
      await prefs.setInt(_timeKey, DateTime.now().millisecondsSinceEpoch);

      return CustomUrlResult(isSuccess: true, count: parsed.length);
    } catch (e) {
      return CustomUrlResult(isSuccess: false, error: 'Network error: $e');
    }
  }

  /// Checks whether a given URL is currently accessible.
  /// Uses a lightweight HEAD request with automatic fallback to GET if HEAD is rejected.
  static Future<({bool isAccessible, String message})> checkUrlAccessibility(
    String url, {
    http.Client? client,
  }) async {
    try {
      final trimmed = url.trim();
      final uri = Uri.tryParse(trimmed);
      if (uri == null || uri.scheme != 'https' || uri.host.isEmpty) {
        return (isAccessible: false, message: 'Invalid HTTPS URL');
      }

      http.Response resp;
      try {
        resp = await (client?.head(uri) ?? http.head(uri))
            .timeout(const Duration(seconds: 5));
      } catch (_) {
        resp = await (client?.get(uri) ?? http.get(uri))
            .timeout(const Duration(seconds: 8));
      }

      if (resp.statusCode >= 200 && resp.statusCode < 400) {
        return (isAccessible: true, message: 'Accessible (${resp.statusCode})');
      } else {
        return (isAccessible: false, message: 'HTTP ${resp.statusCode}');
      }
    } catch (e) {
      return (isAccessible: false, message: 'Unreachable');
    }
  }

  /// Resets back to default bundled / cloud list by clearing custom URL and caches.
  Future<void> resetToDefault(SharedPreferences prefs) async {
    await prefs.remove(customUrlKey);
    await prefs.remove(_storageKey);
    await prefs.remove(_overridesKey);
    await prefs.remove(_timeKey);
    await prefs.setBool(applyOverridesKey, true);
  }

  Future<List<UadModel>> getList(SharedPreferences prefs) async {
    try {
      // Load any cached custom overrides if enabled (defaults to true)
      final bool applyOverrides = prefs.getBool(applyOverridesKey) ?? true;
      final String? cachedOverridesStr =
          applyOverrides ? prefs.getString(_overridesKey) : null;
      final customOverrides = cachedOverridesStr != null
          ? parseOverrides(cachedOverridesStr)
          : null;

      final hasCustomUrl =
          prefs.getString(customUrlKey)?.trim().isNotEmpty ?? false;
      final String? cachedString = prefs.getString(_storageKey);

      if (cachedString != null && cachedString.isNotEmpty) {
        final cached =
            parseList(cachedString, customOverrides: customOverrides);
        // If a custom URL is configured, respect the custom count.
        // Otherwise, ensure the cache has modern entries (>= 5,000).
        if (cached != null &&
            (hasCustomUrl
                ? cached.length >= minValidEntries
                : cached.length >= minModernEntries)) {
          _log.i('Loaded UAD list from Local Storage (${cached.length} entries)');
          return cached;
        }
        // Obsolete legacy cache (< 5,000 entries) or corrupted: drop it.
        await prefs.remove(_storageKey);
      }

      _log.w('First Run: Loading from Assets (Full Upstream List)');
      final String assetString = await rootBundle.loadString(_assetPath);

      final assetList =
          parseList(assetString, customOverrides: customOverrides);
      if (assetList != null) {
        await prefs.setString(_storageKey, assetString);
      }
      return assetList ?? [];
    } catch (e) {
      _log.e('Error loading data: $e');
      return [];
    }
  }

  Future<void> syncWithCloud(SharedPreferences prefs,
      {bool force = false}) async {
    if (_syncDisabledProvider()) {
      _log.d('Skipping Sync: disabled via Remote Config.');
      return;
    }

    final int? lastFetch = prefs.getInt(_timeKey);
    final int now = DateTime.now().millisecondsSinceEpoch;

    // Cache interval: 1 day.
    if (!force && lastFetch != null && (now - lastFetch) < syncIntervalMs) {
      _log.d('Skipping Sync: Data is fresh (checked < 1 day ago).');
      return;
    }

    final String targetUrl = effectiveUrl(prefs);
    final String overridesUrl = _overridesUrlProvider();

    // 1. Optional sync for custom overrides from cloud / GitHub
    if (overridesUrl.isNotEmpty) {
      final Uri? ovUri = Uri.tryParse(overridesUrl);
      if (ovUri != null && ovUri.scheme == 'https' && ovUri.host.isNotEmpty) {
        try {
          _log.i('Checking Cloud for custom overrides...');
          final ovResp = await (_client?.get(ovUri) ?? http.get(ovUri))
              .timeout(const Duration(seconds: 15));
          if (ovResp.statusCode == 200 &&
              ovResp.bodyBytes.length <= maxPayloadBytes) {
            final parsedOv = parseOverrides(ovResp.body);
            if (parsedOv != null) {
              await prefs.setString(_overridesKey, ovResp.body);
              _log.i('Custom overrides updated: ${parsedOv.length} rules');
            }
          }
        } catch (e) {
          _log.w('Error fetching custom overrides: $e');
        }
      }
    }

    // 2. Sync main UAD list (from custom URL if user set one, else active endpoint)
    final Uri? uri = Uri.tryParse(targetUrl);
    if (uri == null || uri.scheme != 'https' || uri.host.isEmpty) {
      _log.d('Skipping Sync: no valid uad_api_url configured.');
      return;
    }

    _log.i('Checking Cloud for updates ($targetUrl)...');
    try {
      final response = await (_client?.get(uri) ?? http.get(uri))
          .timeout(const Duration(seconds: 20));

      if (response.statusCode != 200) {
        _log.e('Server Error: ${response.statusCode}');
        return;
      }

      if (response.bodyBytes.length > maxPayloadBytes) {
        _log.e('Ignoring cloud payload: too large.');
        return;
      }
      final String cloudData = response.body;

      // Never trust a 200: parked/expired domains and captive portals answer
      // 200 with HTML, and caching that would wipe every risk label.
      final cloudList = parseList(cloudData);
      if (cloudList == null || cloudList.length < minValidEntries) {
        _log.e('Ignoring cloud payload: not a valid UAD list.');
        return;
      }

      final isCustomUrl =
          prefs.getString(customUrlKey)?.trim().isNotEmpty ?? false;
      final String? localData = prefs.getString(_storageKey);
      final localCount =
          localData != null ? (parseList(localData)?.length ?? 0) : 0;
      if (!isCustomUrl && cloudList.length < localCount) {
        _log.w(
            'Ignoring cloud payload: has fewer entries (${cloudList.length}) than current list ($localCount).');
        await prefs.setInt(_timeKey, now);
        return;
      }

      if (localData != cloudData) {
        await prefs.setString(_storageKey, cloudData);
        _log.i('New data downloaded and saved for NEXT app launch.');
      } else {
        _log.d('Data is already up to date.');
      }
      await prefs.setInt(_timeKey, now);
    } catch (e) {
      _log.w('Offline or API Error: $e');
    }
  }

  /// Applies custom overrides and custom appends to a list.
  static List<UadModel> applyOverrides(
    List<UadModel> baseList, {
    Map<String, String>? customOverrides,
    List<UadModel>? customAppends,
  }) {
    final map = <String, UadModel>{for (final item in baseList) item.id: item};

    if (customOverrides != null) {
      for (final entry in customOverrides.entries) {
        final existing = map[entry.key];
        map[entry.key] = UadModel(
          id: entry.key,
          list: existing?.list ?? 'Oem',
          removal: entry.value,
        );
      }
    }

    if (customAppends != null) {
      for (final item in customAppends) {
        map[item.id] = item;
      }
    }

    return map.values.toList();
  }

  /// Parses custom overrides from a JSON string. Supports:
  /// 1. Simple key-value map: `{"com.example.pkg": "Unsafe"}`
  /// 2. Official UAD-ng map: `{"com.example.pkg": {"removal": "Unsafe", "list": "Oem"}}`
  /// 3. Official UAD list: `[{"id": "com.example.pkg", "removal": "Unsafe", "list": "Oem"}]`
  static Map<String, String>? parseOverrides(String jsonString) {
    try {
      final dynamic body = json.decode(jsonString);
      final result = <String, String>{};

      if (body is Map) {
        body.forEach((key, val) {
          if (key is String && key.isNotEmpty) {
            if (val is String && val.isNotEmpty) {
              result[key] = val;
            } else if (val is Map && val['removal'] is String) {
              result[key] = val['removal'] as String;
            }
          }
        });
      } else if (body is List) {
        for (final item in body) {
          if (item is Map) {
            final id = item['id'];
            final removal = item['removal'];
            if (id is String &&
                removal is String &&
                id.isNotEmpty &&
                removal.isNotEmpty) {
              result[id] = removal;
            }
          }
        }
      } else {
        return null;
      }

      return result.isEmpty ? null : result;
    } catch (_) {
      return null;
    }
  }

  /// Parses a UAD list, returning `null` when [jsonString] isn't a valid JSON
  /// array or map of entries. Supports:
  /// 1. Legacy JSON array of objects: `[{"id": "...", "list": "...", "removal": "..."}]`
  /// 2. Upstream UAD-ng JSON map: `{"com.example.app": {"list": "...", "removal": "..."}}`
  ///
  /// Individual malformed entries are skipped rather than failing the whole list.
  /// Applies optional [customOverrides] / [customAppends].
  static List<UadModel>? parseList(
    String jsonString, {
    Map<String, String>? customOverrides,
    List<UadModel>? customAppends,
  }) {
    try {
      final dynamic body = json.decode(jsonString);
      final list = <UadModel>[];

      if (body is List) {
        for (final item in body) {
          final model = UadModel.tryFromJson(item);
          if (model != null) list.add(model);
        }
      } else if (body is Map) {
        body.forEach((key, val) {
          if (key is String && val is Map) {
            final removal = val['removal'];
            final listName = val['list'];
            if (removal is String) {
              list.add(UadModel(
                id: key,
                list: listName is String ? listName : '',
                removal: removal,
              ));
            }
          }
        });
      } else {
        return null;
      }

      if (list.isEmpty) return null;
      return applyOverrides(
        list,
        customOverrides: customOverrides,
        customAppends: customAppends,
      );
    } catch (_) {
      return null;
    }
  }
}


