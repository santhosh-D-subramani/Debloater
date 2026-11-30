/// A system app remembered by a removal, keyed by its package name.
///
/// Icons are deliberately not stored: they were serialised into
/// SharedPreferences as base64 (and were empty anyway, since the app list is
/// fetched without icons). Screens load the live icon via `AppIconBox`.
class AppsModel {
  String appName;
  String packageName;

  AppsModel(this.appName, this.packageName);

  Map<String, dynamic> toJson() => {
        'appName': appName,
        'packageName': packageName,
      };

  /// Tolerates entries saved by older versions, which also carried an `icon`.
  factory AppsModel.fromJson(Map<String, dynamic> json) => AppsModel(
        json['appName'] as String? ?? '',
        json['packageName'] as String,
      );
}
