import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_app_info/package_info_plus.dart';

import '../Features/Home/Service/uad_api.dart';
import 'app_log.dart';
import 'shared_prefs_helper.dart';
import 'utils.dart';

/// Builds the plain-text report users paste into a bug report (Settings >
/// Copy diagnostic info). It contains app/device/Shizuku facts and the recent
/// [AppLog] lines - no app lists, account details or ids.
class Diagnostics {
  Diagnostics._();

  static Future<String> buildReport() async {
    final out = StringBuffer('Debloater diagnostic report\n');

    Future<void> section(String name, Future<String> Function() body) async {
      try {
        out.writeln('$name: ${await body()}');
      } catch (e) {
        out.writeln('$name: unavailable ($e)');
      }
    }

    await section('App', () async {
      final info = await PackageInfo.fromPlatform();
      final store = info.installerStore ?? 'direct/sideload';
      return '${info.version}+${info.buildNumber} (source: $store)'
          '${kReleaseMode ? '' : ' (non-release build)'}';
    });

    await section('Device', () async {
      if (!Platform.isAndroid) return Platform.operatingSystem;
      final a = await DeviceInfoPlugin().androidInfo;
      return '${a.manufacturer} ${a.model}, Android ${a.version.release} '
          '(SDK ${a.version.sdkInt})';
    });

    await section('Shizuku', () async {
      final status = await Utils.checkShizukuStatus();
      return status == null ? 'ready' : status.name;
    });

    await section('UAD list', () async {
      final cached =
          SharedPrefsHelper.prefs.getString(UadApi.cachedListKey) ?? '';
      final list = UadApi.parseList(cached);
      final last = SharedPrefsHelper.prefs.getInt(UadApi.lastFetchKey);
      return '${list?.length ?? 0} entries, cloud sync '
          '${last == null ? 'never' : DateTime.fromMillisecondsSinceEpoch(last).toIso8601String()}';
    });

    out.writeln('Recent events:');
    final lines = AppLog.lines;
    out.writeln(lines.isEmpty ? '  (none this session)' : lines.map((l) => '  $l').join('\n'));
    return out.toString();
  }

  /// Copies the report to the clipboard.
  static Future<void> copyToClipboard() async {
    await Clipboard.setData(ClipboardData(text: await buildReport()));
  }
}
