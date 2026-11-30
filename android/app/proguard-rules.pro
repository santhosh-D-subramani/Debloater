# Flutter Engine & Native Library Loader rules
-keep class com.getkeepsafe.relinker.** { *; }
-keep interface com.getkeepsafe.relinker.** { *; }
-keep class io.flutter.embedding.engine.** { *; }
-keep class io.flutter.embedding.android.** { *; }
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }

# Preserve native JNI methods
-keepclasseswithmembernames class * {
    native <methods>;
}

# Flutter Deferred Components Play Core stubs (optional if not using deferred components)
-dontwarn com.google.android.play.core.**
