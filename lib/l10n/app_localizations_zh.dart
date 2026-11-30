// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Debloater';

  @override
  String get devName => '桑托什·苏布拉马尼';

  @override
  String get ok => '好的';

  @override
  String get cancel => '取消';

  @override
  String get processing => '加工';

  @override
  String get delete => '删除';

  @override
  String get run => '跑步';

  @override
  String get continueAction => '继续';

  @override
  String get restore => '恢复';

  @override
  String get disable => '禁用';

  @override
  String get keepDataUninstall => '卸载但保留数据';

  @override
  String get uninstall => '卸载';

  @override
  String get monthly => '每月';

  @override
  String get subscriptions => '订阅';

  @override
  String get yearly => '每年';

  @override
  String get year => '年';

  @override
  String get months => '个月';

  @override
  String get month => '月';

  @override
  String get termsAndConditions => '条款和条件';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get adBlockTitle => '检测到广告拦截器';

  @override
  String get adBlockContentTitle => '请关闭 adBlocker';

  @override
  String get adBlockContentSubtitle =>
      '检查系统设置->网络和 Internet ->私有 DNS 中是否有任何广告拦截 DNS\n如果发现任何与广告拦截相关的内容，请删除';

  @override
  String get premiumUserDialog => '您已经是高级用户了！';

  @override
  String get proTitle => '专业版';

  @override
  String get benefitOne => '整个应用程序无广告';

  @override
  String get benefitTwo => '非常支持开发';

  @override
  String get footerText =>
      '确认所选金额后，购买将记入您的帐户。除非在当前期限结束后 24 小时内取消，否则订阅将自动续订。您可以随时使用帐户设置取消。';

  @override
  String get restorePurchases => '恢复购买';

  @override
  String get firstSubscriptionOne => '1';

  @override
  String get firstSubscriptionYear => '年';

  @override
  String get secondSubscriptionOne => '6';

  @override
  String get secondSubscriptionYear => '个月';

  @override
  String get thirdSubscriptionOne => '1';

  @override
  String get thirdSubscriptionYear => '月';

  @override
  String get purchaseTitle => '购买完成了吗？';

  @override
  String get purchaseSubtitle => '如果购买完成，请点击“确定”重新启动应用程序，\n如果未购买，请点击“取消”';

  @override
  String get shizukuNotRunningWarning => 'Shizuku 未运行，请通过无线调试启动它';

  @override
  String get shizukuPermissionNotGrantedWarning => 'Shizuku 权限未授予';

  @override
  String get grantShizukuPermissionButton => '授予许可';

  @override
  String get shizukuNotInstalledGuide => '循序渐进指南';

  @override
  String get openShizukuButton => '打开 Shizuku';

  @override
  String get shizukuNotInstalledWarning => '如果没有此应用，则无法卸载系统应用';

  @override
  String get installShizukuLaterButton => '稍后安装';

  @override
  String get shizukuRequiredSheetTitle => 'Shizuku Needed';

  @override
  String get shizukuRequiredSheetSubtitle =>
      'This action needs Shizuku to run. Set it up, then try again.';

  @override
  String get installShizukuButton => 'Install Shizuku';

  @override
  String get uninstallBloatwareMessage => '从您的设备中卸载Bloatware';

  @override
  String get removeBloatwaresTitle => '删除过时的软件';

  @override
  String get removeBloatwaresSubtitle => '使用有效的解决方法删除过度膨胀的软件和不需要的应用程序。';

  @override
  String get noComputerNeededTitle => '无需电脑';

  @override
  String get noComputerNeededSubtitle => '所有操作直接在手机上运行如果你是 Android 11+';

  @override
  String get noRootRequiredTitle => '无需Root';

  @override
  String get noRootRequiredSubtitle => '安全且易于使用，无需 root 设备';

  @override
  String get trustedHelperAppTitle => '值得信赖的助手应用程序';

  @override
  String get trustedHelperAppSubtitle => '使用 Google Play 值得信赖的辅助应用 Shizuku';

  @override
  String get getStartedButton => '开始';

  @override
  String get whyShizukuWorksTitle => 'Shizuku 为何有效';

  @override
  String get safeWorkaroundTitle => '安全的解决方法';

  @override
  String get safeWorkaroundSubtitle =>
      'Shizuku 让我们可以在没有风险的 root 访问权限的情况下删除过度占用资源的软件。';

  @override
  String get fullControlTitle => '完全控制';

  @override
  String get fullControlSubtitle => '您可以完全控制权限并可以随时撤销。';

  @override
  String get openSourceTitle => '开源';

  @override
  String get openSourceSubtitle => 'Shizuku 是开源的并且受到社区的信任。';

  @override
  String get understoodLetsGoButton => '明白了，我们走吧';

  @override
  String get warningTitle => '警告';

  @override
  String get warningSubtitle => '管理系统应用前的重要提示';

  @override
  String get warningFirstItemTitle => '卸载任何系统应用程序之前，请打开移动数据、蓝牙、热点和位置';

  @override
  String get warningFirstItemSubtitle => '您删除的某些非推荐应用程序可能会影响这些系统功能';

  @override
  String get warningSecondItemTitle => '卸载应用程序前请备份数据';

  @override
  String get warningSecondItemSubtitle => '卸载应用程序之前备份其中的重要数据';

  @override
  String get warningThirdItemTitle => '无需删除所有系统应用程序';

  @override
  String get warningThirdItemSubtitle => '你的设备中可能有许多系统应用程序，但删除所有应用程序不会提高性能';

  @override
  String get warningUadOverridesTitle => '开源与实时安全规则';

  @override
  String get warningUadOverridesSubtitle =>
      '我们以开源的通用安卓去免除列表（UAD）为基础，并在用户遇到问题时持续推送实时安全覆盖规则以保护设备。';

  @override
  String get warningFooterItemTitle => '我对您的数据丢失不负责/您删除任何重要的系统应用程序而破坏了您的操作系统。';

  @override
  String get warningFooterItemSubtitle => '不要害怕，要小心！';

  @override
  String get warningGotItButton => '我知道了';

  @override
  String get warningBadgeMobileData => '移动数据';

  @override
  String get warningBadgeWifi => 'Wi-Fi';

  @override
  String get warningBadgeBluetooth => '蓝牙';

  @override
  String get warningBadgeHotspot => '热点';

  @override
  String get warningBadgeLocation => '位置';

  @override
  String get warningBadgeChats => '聊天记录';

  @override
  String get warningBadgePhotos => '媒体与文件';

  @override
  String get warningBadgeAccounts => '账户';

  @override
  String get warningBadgeOpenSource => '开源 UAD';

  @override
  String get warningBadgeLiveOverrides => '实时覆盖';

  @override
  String get warningBadgeRecommended => '首选推荐';

  @override
  String get warningScrollHint => '向下滑动查看更多提示';

  @override
  String get warningDontShowAgainTitle => '启动时不再显示此警告';

  @override
  String get warningDontShowAgainSubtitle => '您可以随时在“设置”>“安全提示”中查看这些提示';

  @override
  String get nonRecommendedWarningTitle => '注意：选中了非推荐应用';

  @override
  String nonRecommendedWarningMixedMessage(int count) {
    return '您选择了 $count 个非推荐类别的应用。';
  }

  @override
  String nonRecommendedWarningOnlyMessage(int count) {
    return '所选的全部 $count 个应用均属于非推荐类别。';
  }

  @override
  String get nonRecommendedWarningRiskBody =>
      '修改或删除非推荐列表中的应用具有较高风险，可能会导致设备无限重启（Bootloop）或系统故障。继续操作需完全自行承担责任。';

  @override
  String get nonRecommendedWarningCancel => '取消并检查';

  @override
  String get nonRecommendedWarningProceed => '已知悉风险，继续';

  @override
  String get nonRecommendedDontShowAgainTitle => '对风险应用不再提示';

  @override
  String get nonRecommendedDontShowAgainSubtitle => '您可以随时在“设置”中重新开启此保护';

  @override
  String get warnOnNonRecommendedTitle => '非推荐应用安全警告';

  @override
  String get warnOnNonRecommendedSubtitle => '选择非推荐应用时显示 5 秒倒计时警告';

  @override
  String get resetWarningsTitle => '重置安全警告';

  @override
  String get resetWarningsDone => '安全警告已重新开启';

  @override
  String get homeScreenTitle => '应用程序';

  @override
  String homeScreenAppsWithUninstalled(int appsCount, int uninstalledCount) {
    return '$appsCount + $uninstalledCount uninstalled apps';
  }

  @override
  String get homeScreenRecommendedTitle => '受到推崇的';

  @override
  String get homeScreenAdvancedTitle => '先进的';

  @override
  String get homeScreenExpertTitle => '专家';

  @override
  String get homeScreenUnsafeTitle => '不安全';

  @override
  String get homeScreenWontUninstallTitle => '无法卸载';

  @override
  String get homeScreenUnknownTitle => '未知';

  @override
  String get homeScreenSelected => '已选择';

  @override
  String get homeScreenAnalyseAction => 'Analyse & Remove';

  @override
  String homeScreenRecommendedCount(int count) {
    return '$count safe to remove';
  }

  @override
  String get analyseTitle => '分析';

  @override
  String get analyseStillInDeviceTitle => '仍在设备中';

  @override
  String get analyseSelectPrefixHint => '选择前缀';

  @override
  String get analyseUninstalledAppsTitle => '恢复已卸载的应用程序';

  @override
  String get analyseRestoreAllTitle => '全部恢复';

  @override
  String get settingsTitle => '设置';

  @override
  String get noAdsBanner => '无广告';

  @override
  String get noAdsTitle1 => '1个月';

  @override
  String get noAdsSubTitle1 => '订阅期间所有广告将被禁用';

  @override
  String get noAdsTitle2 => '1年';

  @override
  String get noAdsPurchaseButton => '购买';

  @override
  String get aboutSectionTitle => '关于';

  @override
  String get aboutSectionHelpTitle => 'Youtube 教程';

  @override
  String get aboutSectionHelpSiteTitle => '常见问题解答网站';

  @override
  String get aboutSectionSubmitFeedback => '提交反馈';

  @override
  String get aboutSectionGithubRepository => 'Github 仓库';

  @override
  String get aboutSectionDiscord => '不和谐';

  @override
  String get aboutSectionNotice =>
      '如果应用程序内出现任何问题，请通过 Github 存储库/Discord 支持报告，提交问题时，请务必提供日志和可选的屏幕截图';

  @override
  String get generalSectionTitle => '一般的';

  @override
  String get generalSectionDisplay => '展示';

  @override
  String get generalSectionAppIcon => '应用程序图标';

  @override
  String get generalSectionLanguage => '语言';

  @override
  String aboutPageVersion(String version) {
    return '版本 $version';
  }

  @override
  String get aboutPageDevelopersTitle => '开发人员';

  @override
  String get aboutPageSponsorsTitle => '赞助商';

  @override
  String get changelogTitle => '更新日志';

  @override
  String get displayTitle => '展示';

  @override
  String get displayAppearance => '外貌';

  @override
  String get displayPureDarkMode => '纯暗模式';

  @override
  String get displaySystemMode => '系统';

  @override
  String get displayLightMode => '光';

  @override
  String get displayDarkMode => '黑暗的';

  @override
  String get donateSectionTitle => '捐款';

  @override
  String get donateSectionFirstItemTitle => '表达您的支持';

  @override
  String get donateSectionSecondItemTitle => '赞助商面板中的名称';

  @override
  String get donateSectionFirstItemSubTitle =>
      '通过捐款来表达您的支持！如果您不能捐款，请将我的应用程序分享给您的朋友😊';

  @override
  String get donateSectionSecondItemSubTitle => '您的名字将作为赞助商显示在“关于”页面中';

  @override
  String get donateButton => '捐';

  @override
  String logSectionTitle(int count) {
    return '日志：$count';
  }

  @override
  String get viewLogsTitle => '查看日志';

  @override
  String get languageTitle => '语言';

  @override
  String get appIconTitle => '更改应用程序图标';

  @override
  String get appIconNotSupported => '此设备不支持更改图标';

  @override
  String get historyTitle => '历史';

  @override
  String get noHistoryAvailable => '没有可用的历史记录';

  @override
  String get clearAllHistoryTitle => '删除所有历史记录';

  @override
  String get clearAllHistoryContent => '您确实要删除所有历史记录吗？';

  @override
  String get historyReadyToRemove => '准备删除';

  @override
  String get historyDeprecationNoticeTitle => 'Notice';

  @override
  String get historyDeprecationNoticeMessage =>
      'This section might be removed soon as you can now view and restore uninstalled apps directly using the \"Uninstalled\" filter on the Home screen.';

  @override
  String get historyDeprecationNoticeAction => 'Try Home Filter';

  @override
  String get shizukuNotInstalledSnackBar => 'Shizuku 未安装';

  @override
  String get shizukuNotRunningToast => 'Shizuku 未运行，打开 Shizuku';

  @override
  String get shizukuPermissionNotGrantedToast => '雫未获许可，打开雫';

  @override
  String get finish => '结束';

  @override
  String get next => '下一个';

  @override
  String get tutorialText1 => '- 长按选择应用\n\n- 您可以点击删除（垃圾桶图标）卸载它们';

  @override
  String get tutorialText2 => '- 点击右箭头 ( → ) 卸载该应用\n\n- 点击“运行”卸载所有选定的应用';

  @override
  String get tutorialText3 =>
      '您有 3 个选项：\n\n1. 卸载：卸载应用\n\n2. 保留数据卸载：此选项会删除应用，但保留应用数据\n\n3. 禁用：某些应用无法卸载，请使用此选项禁用它。';

  @override
  String get tutorialText4 =>
      '- 恢复已卸载的应用：\n\n- 点击“全部恢复”以恢复所有已卸载的应用\n\n- 点击单个应用项中的“恢复”按钮以恢复该特定应用';

  @override
  String get tutorialStep1 =>
      '- Tap apps to select them\n- Then tap Review & Remove';

  @override
  String get tutorialStep2 =>
      '- The colored tag shows how safe each app is to remove: Recommended is safe, Expert and Unsafe need care\n- Pick how to remove them, then tap Remove';

  @override
  String get tutorialStep3 =>
      '- You have 3 options:\n1. Uninstall: removes the app\n2. Uninstall while keeping its data: removes the app but keeps its data\n3. Disable: hides and stops the app, the gentlest option';

  @override
  String get tutorialStep4 =>
      '- Changed your mind? Tap Undo right after removing\n- Any removed app can be restored from the Removed tab or from History';

  @override
  String get home => '家';

  @override
  String get all => '全部';

  @override
  String get searchApps => '搜索应用';

  @override
  String get error => '错误';

  @override
  String get unknownError => '未知错误';

  @override
  String restoringApp(String appName) {
    return '正在恢复$appName...';
  }

  @override
  String successfullyRestored(String appName) {
    return '恢复成功 $appName';
  }

  @override
  String failedToRestore(String appName) {
    return '恢复失败 $appName';
  }

  @override
  String get noUninstalledAppsToRestore => '没有已卸载的应用需要恢复';

  @override
  String restoringAppsCount(int count) {
    return '正在恢复 $count 个应用...';
  }

  @override
  String restoreComplete(int success, int fail) {
    return '恢复完成 - 成功：$success，失败：$fail';
  }

  @override
  String get noUninstalledAppsAvailable => '没有已安装的应用';

  @override
  String get restoreSelected => '恢复所选内容';

  @override
  String get noAppsFoundToUninstall => '未找到可卸载的应用';

  @override
  String get safelyRestoreDeletedItems => '安全恢复已删除项目';

  @override
  String get noUninstalledAppsFound => '未找到已卸载的应用';

  @override
  String get aboutAndSupport => '关于我们及支持';

  @override
  String get rateAndReview => '评分与评论';

  @override
  String get developer => '开发者';

  @override
  String get removeAdsSub => '移除广告并支持开发';

  @override
  String get debugConfig => '调试配置';

  @override
  String get status => '地位';

  @override
  String get statusFree => '自由的';

  @override
  String get statusPremium => '优质的';

  @override
  String get enterDebugUserId => '输入调试用户 ID';

  @override
  String get logout => '注销';

  @override
  String userId(String id) {
    return '用户 ID：$id';
  }

  @override
  String get homeScreenReviewAction => 'Review & Remove';

  @override
  String get reviewTitle => 'Review & Remove';

  @override
  String get reviewRemovedTab => 'Removed';

  @override
  String get reviewMethodTitle => 'How should they be removed?';

  @override
  String get methodUninstallDesc =>
      'Removes the app for your user. You can restore it any time.';

  @override
  String get methodKeepDataDesc =>
      'Same as Uninstall, but keeps the app\'s data so a restore brings its settings back.';

  @override
  String get methodDisableDesc =>
      'Keeps the app installed but hidden and stopped. The gentlest option, great for trying a removal out.';

  @override
  String get reviewRiskHint =>
      'Some of these apps are risky to remove. Consider Disable first, it\'s easy to undo.';

  @override
  String removeAppsButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Remove $count apps',
      one: 'Remove 1 app',
    );
    return '$_temp0';
  }

  @override
  String disableAppsButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Disable $count apps',
      one: 'Disable 1 app',
    );
    return '$_temp0';
  }

  @override
  String removingApp(String appName) {
    return 'Removing $appName...';
  }

  @override
  String removeResultSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps removed',
      one: '1 app removed',
    );
    return '$_temp0';
  }

  @override
  String removeResultFailed(int count) {
    return '$count failed';
  }

  @override
  String get removeResultShizukuNotReady =>
      'Shizuku wasn\'t ready, so nothing was changed.';

  @override
  String get undoButton => 'Undo';

  @override
  String get unsafeConfirmTitle => 'Remove risky apps?';

  @override
  String get unsafeConfirmBody =>
      'These apps are marked Unsafe. Removing them can break your phone and may need a factory reset to fix.';

  @override
  String get unsafeConfirmCheckbox => 'I understand the risk';

  @override
  String get removedDisabledLabel => 'Disabled';

  @override
  String get uninstalledLabel => 'Uninstalled';

  @override
  String cantRemoveApp(String appName) {
    return '$appName can\'t be removed';
  }

  @override
  String get shizukuBannerAction => 'Set up';

  @override
  String get howItWorksTitle => 'How it works';

  @override
  String get safetyTipsTitle => 'Safety tips';

  @override
  String get copyDiagnosticsTitle => 'Copy diagnostic info';

  @override
  String get copyDiagnosticsDone => 'Copied. Paste it into your bug report.';

  @override
  String get filterSheetTitle => 'Filter & sort';

  @override
  String get filterReset => 'Reset';

  @override
  String get filterSourceTitle => 'Source';

  @override
  String get filterSortTitle => 'Sort by';

  @override
  String get sortByName => 'Name';

  @override
  String get sortByRisk => 'Safest first';

  @override
  String get sourceOem => 'Manufacturer';

  @override
  String get sourceGoogle => 'Google';

  @override
  String get sourceAosp => 'Android (AOSP)';

  @override
  String get sourceCarrier => 'Carrier';

  @override
  String get sourceMisc => 'Other';

  @override
  String get sourcePending => 'Unreviewed';

  @override
  String get selectAllShown => 'Select all shown';

  @override
  String get noAppsMatch => 'No apps match your filters';

  @override
  String get scrollToTop => 'Back to top';

  @override
  String updateAvailableContent(String current, String latest) {
    return 'Would you like to update the app?\n$current -> $latest';
  }

  @override
  String get toolsUsed => '使用的工具';

  @override
  String get noActivePurchaseFound => '未找到有效购买记录';

  @override
  String get ignoredString => 'Ignore this string!';

  @override
  String get clearData => '清除数据';

  @override
  String get closeBtn => '关闭';

  @override
  String get skipBtn => '跳过';

  @override
  String get interactiveTutorial => '互动教程';

  @override
  String get coachSearchAppsTitle => '搜索应用';

  @override
  String get coachSearchAppsBody => '按名称或包名快速查找应用。';

  @override
  String get coachRestoreTitle => '恢复';

  @override
  String get coachRestoreBody => '在此处查看和恢复您已卸载的应用。';

  @override
  String get coachPreviousBtn => '上一步';

  @override
  String get coachNextBtn => '下一步';

  @override
  String get coachFinishBtn => '完成';

  @override
  String get coachGotItBtn => '知道了！';

  @override
  String get paywallLifetimeTitle => 'Lifetime Pro';

  @override
  String get paywallLifetimeSubtitle =>
      'One-time payment. Full access forever.';

  @override
  String get paywallForeverBadge => 'FOREVER';

  @override
  String get paywallUnlockLifetime => 'Unlock Lifetime Access';

  @override
  String get paywallSupportTitle => 'Support the Developer';

  @override
  String get paywallSupportBody =>
      'If you love using Debloater, consider supporting future development with a friendly support tip!';

  @override
  String get paywallMonthlyTip => 'Monthly Tip';

  @override
  String get paywallSixMonthTip => '6-Month Tip';

  @override
  String get paywallAnnualTip => 'Annual Tip';

  @override
  String get paywallThanksTitle => 'Thank You!';

  @override
  String get paywallThanksBody =>
      'Your generous support helps sustain ongoing development and future updates of Debloater! We truly appreciate you!';

  @override
  String get paywallYoureWelcome => 'You\'re welcome!';

  @override
  String get manageSubscriptions => 'Manage Subscriptions';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String notificationUntil(String date) {
    return 'Until $date';
  }

  @override
  String get notificationCopied => 'Notification copied to clipboard';

  @override
  String get notificationCopy => 'Copy';

  @override
  String get notificationsEmptyTitle => 'All caught up!';

  @override
  String get notificationsEmptyBody =>
      'You don\'t have any notifications right now.';

  @override
  String get logsAutoscrollOn => 'Autoscroll on';

  @override
  String get logsAutoscrollOff => 'Autoscroll paused';

  @override
  String get logsCopyTooltip => 'Copy diagnostic report';

  @override
  String get logsShareTooltip => 'Share diagnostic report';

  @override
  String get logsClearTooltip => 'Clear logs';

  @override
  String get logsCopied => 'Diagnostic report copied to clipboard';

  @override
  String get logsClearTitle => 'Clear logs?';

  @override
  String get logsClearBody =>
      'This removes all in-memory logs. It can\'t be undone.';

  @override
  String get logsClearConfirm => 'Clear all';

  @override
  String get logsSearchHint => 'Search logs, tags, errors...';

  @override
  String get logsEmptyTitle => 'No logs found';

  @override
  String get logsEmptyFiltered => 'Try adjusting your search or level filter';

  @override
  String get logsEmptyIdle => 'Logs appear here as the app does things';

  @override
  String get appDetailsTitle => 'App information';

  @override
  String get appDetailsVersion => 'Version';

  @override
  String get appDetailsStatus => 'Status';

  @override
  String get appDetailsEnabled => 'Enabled';

  @override
  String get appDetailsDisabled => 'Disabled';

  @override
  String get appDetailsRisk => 'UAD category';

  @override
  String get appDetailsInstalled => 'Installed';

  @override
  String get appDetailsUpdated => 'Updated';

  @override
  String get appDetailsApkPath => 'APK path';

  @override
  String get appDetailsDataDir => 'Data directory';

  @override
  String get appDetailsNotAvailable => 'Not available';

  @override
  String get appDetailsOpenSettings => 'App info';

  @override
  String get appDetailsLaunch => 'Launch app';

  @override
  String get appDetailsCantLaunch => 'This app can\'t be launched';

  @override
  String get appDetailsTooltip => 'App details';

  @override
  String get appDetailsRemove => 'Remove…';

  @override
  String get appDetailsEnable => 'Enable';

  @override
  String get appDetailsClearData => 'Clear data';

  @override
  String get appDetailsClearConfirmTitle => 'Clear app data?';

  @override
  String appDetailsClearConfirmBody(String app) {
    return 'This erases the settings and stored data of $app. The app itself stays installed.';
  }

  @override
  String appDetailsClearDone(String app) {
    return 'Data cleared for $app';
  }

  @override
  String appDetailsClearFailed(String app) {
    return 'Couldn\'t clear data for $app';
  }

  @override
  String get tutorialStepTitle1 => 'Select apps';

  @override
  String get tutorialStepTitle2 => 'Check the risk';

  @override
  String get tutorialStepTitle3 => 'Choose how to remove';

  @override
  String get tutorialStepTitle4 => 'Undo & restore';

  @override
  String get tourSelectBody =>
      'Tap an app to select it (long-press works too). Tap the ⓘ icon on a row for its details.';

  @override
  String get tourReviewBody =>
      'Nothing is removed yet. Review your selection here, pick how to remove the apps, and undo if you change your mind.';

  @override
  String get cantUninstallBannerTitle => 'Manufacturer-Protected Apps';

  @override
  String get cantUninstallBannerMessage =>
      'Your device manufacturer (e.g. Vivo, iQOO, Samsung, OPPO) strictly locks these packages in the system firmware. Android denies uninstallation with user-restriction errors (DELETE_FAILED_USER_RESTRICTED). They cannot be deleted or disabled via Shizuku or ADB without root access.';

  @override
  String get cantUninstallDetailWarning =>
      'Protected by device manufacturer. Cannot be uninstalled without root access.';

  @override
  String get noCantUninstallAppsFound =>
      'No manufacturer-restricted apps detected on this device.';
}
