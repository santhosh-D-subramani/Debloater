import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'logger.dart';

const _log = AppLogger('WebViewChecker');

class WebViewChecker {
  WebViewChecker._();

  static const MethodChannel _channel =
      MethodChannel('com.santhoshDsubramani.debloater/system_health');

  static bool? _isAvailable;

  /// Returns whether a working Android System WebView provider is installed and
  /// available on the device.
  ///
  /// On non-Android platforms, returns true.
  /// On Android, tests whether the WebView provider can be accessed without throwing
  /// [MissingWebViewPackageException] or other OS runtime errors.
  /// The result is cached after the first check.
  static Future<bool> isWebViewAvailable({bool forceRefresh = false}) async {
    if (!Platform.isAndroid) {
      _isAvailable = true;
      return true;
    }
    if (_isAvailable != null && !forceRefresh) {
      return _isAvailable!;
    }

    try {
      final bool? result =
          await _channel.invokeMethod<bool>('isWebViewAvailable');
      _isAvailable = result ?? false;
    } on MissingPluginException {
      // Platform channel not registered (e.g. running outside Android app runner).
      _isAvailable = false;
    } catch (e, stack) {
      _log.e('Error checking WebView availability', e, stack);
      _isAvailable = false;
    }

    if (!_isAvailable!) {
      _log.w('Android System WebView is missing, disabled, or updating.');
    }
    return _isAvailable!;
  }

  /// Synchronous cached value (defaults to false until verified available).
  static bool get isAvailable => _isAvailable ?? false;

  /// Visible for testing to set the cached availability state.
  static void setMockAvailability(bool? value) {
    _isAvailable = value;
  }

  /// Reinstalls the native uncaught exception filter on top of Firebase Crashlytics.
  static Future<void> reinstallExceptionHandler() async {
    if (!Platform.isAndroid) return;
    try {
      await _channel.invokeMethod('reinstallExceptionHandler');
    } catch (e) {
      // Ignore in tests or if channel not ready
    }
  }
}

/// Riverpod provider for UI components to reactively check WebView availability.
final isWebViewAvailableProvider = FutureProvider<bool>((ref) async {
  return await WebViewChecker.isWebViewAvailable();
});
