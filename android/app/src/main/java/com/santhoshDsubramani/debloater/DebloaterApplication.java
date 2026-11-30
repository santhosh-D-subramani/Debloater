package com.santhoshDsubramani.debloater;

import android.app.Application;
import android.util.Log;

public class DebloaterApplication extends Application {
    private static final String TAG = "DebloaterApp";

    @Override
    public void onCreate() {
        super.onCreate();
        setupGlobalExceptionHandler();
    }

    public static void setupGlobalExceptionHandler() {
        final Thread.UncaughtExceptionHandler defaultHandler = Thread.getDefaultUncaughtExceptionHandler();
        if (defaultHandler instanceof SafeUncaughtExceptionHandler) {
            return;
        }
        Thread.setDefaultUncaughtExceptionHandler(new SafeUncaughtExceptionHandler(defaultHandler));
    }

    private static class SafeUncaughtExceptionHandler implements Thread.UncaughtExceptionHandler {
        private final Thread.UncaughtExceptionHandler defaultHandler;

        public SafeUncaughtExceptionHandler(Thread.UncaughtExceptionHandler defaultHandler) {
            this.defaultHandler = defaultHandler;
        }

        @Override
        public void uncaughtException(Thread thread, Throwable throwable) {
            if (isCatchableExternalCrash(throwable)) {
                Log.w(TAG, "Suppressed external library crash on thread [" + thread.getName() + "]: " + throwable.getMessage(), throwable);
                try {
                    Class<?> crashlyticsClass = Class.forName("com.google.firebase.crashlytics.FirebaseCrashlytics");
                    Object instance = crashlyticsClass.getMethod("getInstance").invoke(null);
                    crashlyticsClass.getMethod("recordException", Throwable.class).invoke(instance, throwable);
                } catch (Throwable ignored) {
                }
                // If libflutter.so is completely missing on the main UI thread (e.g. corrupted split-APK sideload),
                // terminate the process cleanly after recording to Crashlytics to avoid freezing the system in an ANR.
                if (isMissingNativeLibrary(throwable) && "main".equals(thread.getName())) {
                    android.os.Process.killProcess(android.os.Process.myPid());
                    System.exit(1);
                }
                return;
            }
            if (defaultHandler != null) {
                defaultHandler.uncaughtException(thread, throwable);
            }
        }
    }

    private static boolean isCatchableExternalCrash(Throwable throwable) {
        Throwable current = throwable;
        while (current != null) {
            String className = current.getClass().getName();
            String message = current.getMessage();
            if (className.contains("MissingWebViewPackageException") ||
                className.contains("MissingLibraryException") ||
                className.contains("UnsatisfiedLinkError") ||
                (message != null && (message.contains("Failed to load WebView provider") ||
                                     message.contains("No WebView installed") ||
                                     message.contains("libflutter.so")))) {
                return true;
            }
            if (current instanceof NullPointerException) {
                for (StackTraceElement ste : current.getStackTrace()) {
                    String steClass = ste.getClassName();
                    if (steClass.contains("ProxyBillingActivity") ||
                        steClass.contains("ShizukuRemoteProcess") ||
                        steClass.contains("ShizukuShell")) {
                        return true;
                    }
                }
            }
            if (current instanceof IllegalStateException && message != null && message.contains("Reply already submitted")) {
                for (StackTraceElement ste : current.getStackTrace()) {
                    String steClass = ste.getClassName();
                    if (steClass.contains("ShizukuApiPlugin") || steClass.contains("Shizuku") || steClass.contains("DartMessenger")) {
                        return true;
                    }
                }
            }
            current = current.getCause();
        }
        return false;
    }

    private static boolean isMissingNativeLibrary(Throwable throwable) {
        Throwable current = throwable;
        while (current != null) {
            String className = current.getClass().getName();
            String message = current.getMessage();
            if (className.contains("MissingLibraryException") ||
                className.contains("UnsatisfiedLinkError") ||
                (message != null && message.contains("libflutter.so"))) {
                return true;
            }
            current = current.getCause();
        }
        return false;
    }
}
