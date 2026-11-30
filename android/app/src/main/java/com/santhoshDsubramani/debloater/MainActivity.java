package com.santhoshDsubramani.debloater;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.os.Build;
import android.webkit.CookieManager;
import android.webkit.WebSettings;
import android.webkit.WebView;
import androidx.annotation.NonNull;
import androidx.annotation.Nullable;
import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.plugin.common.MethodChannel;

public class MainActivity extends FlutterActivity {
    private static final String CHANNEL = "com.santhoshDsubramani.debloater/system_health";

    @Override
    public void configureFlutterEngine(@NonNull FlutterEngine flutterEngine) {
        super.configureFlutterEngine(flutterEngine);
        new MethodChannel(flutterEngine.getDartExecutor().getBinaryMessenger(), CHANNEL)
            .setMethodCallHandler((call, result) -> {
                if ("isWebViewAvailable".equals(call.method)) {
                    result.success(isWebViewAvailable(this));
                } else if ("reinstallExceptionHandler".equals(call.method)) {
                    DebloaterApplication.setupGlobalExceptionHandler();
                    result.success(true);
                } else {
                    result.notImplemented();
                }
            });
    }

    public static boolean isWebViewAvailable(@Nullable Context context) {
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                PackageInfo currentPackage = WebView.getCurrentWebViewPackage();
                if (currentPackage == null) {
                    return false;
                }
            }
            CookieManager.getInstance();
            if (context != null) {
                WebSettings.getDefaultUserAgent(context);
            }
            return true;
        } catch (Throwable t) {
            return false;
        }
    }
}
