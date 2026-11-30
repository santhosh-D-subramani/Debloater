import '../../../Service/removal_service.dart';
import 'apps_modal.dart';

/// One removal run: the apps that were taken off the device (or just checked,
/// for entries written by older versions), how, and when.
class HistoryModel {
  /// The `&&`-joined shell commands of the run. Kept for older entries and for
  /// display/debugging; the app list and [method] are the source of truth.
  String command;
  List<AppsModel> appList;
  DateTime copiedTime;

  /// Name of the [RemovalMethod] used. Older entries were always uninstalls.
  String method;

  /// How many apps of the run could not be removed.
  int failedCount;

  HistoryModel(
    this.command,
    this.appList,
    this.copiedTime, {
    this.method = 'uninstall',
    this.failedCount = 0,
  });

  RemovalMethod get removalMethod => RemovalMethod.fromName(method);

  Map<String, dynamic> toJson() => {
        'command': command,
        'appList': appList.map((app) => app.toJson()).toList(),
        'copiedTime': copiedTime.toIso8601String(),
        'method': method,
        'failedCount': failedCount,
      };

  factory HistoryModel.fromJson(Map<String, dynamic> json) => HistoryModel(
        json['command'] as String? ?? '',
        (json['appList'] as List<dynamic>)
            .map((item) => AppsModel.fromJson(item as Map<String, dynamic>))
            .toList(),
        DateTime.parse(json['copiedTime'] as String),
        method: json['method'] as String? ?? 'uninstall',
        failedCount: json['failedCount'] as int? ?? 0,
      );
}
