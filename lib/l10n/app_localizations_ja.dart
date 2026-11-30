// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Debloater';

  @override
  String get devName => 'サントシュ・スブラマニ';

  @override
  String get ok => 'わかりました';

  @override
  String get cancel => 'キャンセル';

  @override
  String get processing => '処理';

  @override
  String get delete => '消去';

  @override
  String get run => '走る';

  @override
  String get continueAction => '続く';

  @override
  String get restore => '復元する';

  @override
  String get disable => '無効にする';

  @override
  String get keepDataUninstall => 'データを保持したままアンインストールする';

  @override
  String get uninstall => 'アンインストール';

  @override
  String get monthly => '毎月';

  @override
  String get subscriptions => 'サブスクリプション';

  @override
  String get yearly => '毎年';

  @override
  String get year => '年';

  @override
  String get months => 'ヶ月';

  @override
  String get month => '月';

  @override
  String get termsAndConditions => '利用規約';

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String get adBlockTitle => '広告ブロッカーが検出されました';

  @override
  String get adBlockContentTitle => 'adBlockerをオフにしてください';

  @override
  String get adBlockContentSubtitle =>
      'システム設定 -> ネットワークとインターネット -> プライベート DNS で広告ブロック DNS がないか確認します。広告ブロックに関連するものを見つけたら削除します。';

  @override
  String get premiumUserDialog => 'あなたはすでにプレミアムユーザーです!';

  @override
  String get proTitle => 'プロ';

  @override
  String get benefitOne => 'アプリ全体に広告なし';

  @override
  String get benefitTwo => '開発を大いにサポートします';

  @override
  String get footerText =>
      '選択した金額の確認後、購入がアカウントに適用されます。現在の期間の終了から 24 時間以内にキャンセルされない限り、サブスクリプションは自動的に更新されます。アカウント設定を使用していつでもキャンセルできます。';

  @override
  String get restorePurchases => '購入を復元する';

  @override
  String get firstSubscriptionOne => '1';

  @override
  String get firstSubscriptionYear => '年';

  @override
  String get secondSubscriptionOne => '6';

  @override
  String get secondSubscriptionYear => 'ヶ月';

  @override
  String get thirdSubscriptionOne => '1';

  @override
  String get thirdSubscriptionYear => '月';

  @override
  String get purchaseTitle => '購入完了しましたか?';

  @override
  String get purchaseSubtitle =>
      '購入が完了したら「OK」をクリックしてアプリを再起動します。\n購入していない場合は「キャンセル」をクリックします。';

  @override
  String get shizukuNotRunningWarning =>
      'Shizuku が動作していません。ワイヤレス デバッグで起動してください。';

  @override
  String get shizukuPermissionNotGrantedWarning => '雫の許可は得られませんでした';

  @override
  String get grantShizukuPermissionButton => '許可を与える';

  @override
  String get shizukuNotInstalledGuide => 'ステップバイステップガイド';

  @override
  String get openShizukuButton => '雫を開く';

  @override
  String get shizukuNotInstalledWarning =>
      'このアプリなしではシステムアプリをアンインストールすることはできません';

  @override
  String get installShizukuLaterButton => '後でインストール';

  @override
  String get shizukuRequiredSheetTitle => 'Shizuku Needed';

  @override
  String get shizukuRequiredSheetSubtitle =>
      'This action needs Shizuku to run. Set it up, then try again.';

  @override
  String get installShizukuButton => 'Install Shizuku';

  @override
  String get uninstallBloatwareMessage => 'デバイスからブロートウェアをアンインストールする';

  @override
  String get removeBloatwaresTitle => 'ブロートウェアを削除する';

  @override
  String get removeBloatwaresSubtitle => '有効な回避策を使用して、ブロートウェアや不要なアプリを削除します。';

  @override
  String get noComputerNeededTitle => 'コンピューターは不要';

  @override
  String get noComputerNeededSubtitle =>
      'Android 11以降であれば、すべての操作はスマートフォン上で直接実行されます。';

  @override
  String get noRootRequiredTitle => 'ルート権限不要';

  @override
  String get noRootRequiredSubtitle => 'デバイスをルート化せずに安全かつ簡単に使用できます';

  @override
  String get trustedHelperAppTitle => '信頼できるヘルパーアプリ';

  @override
  String get trustedHelperAppSubtitle =>
      'Google Play の信頼できるヘルパーアプリ「Shizuku」を使用します';

  @override
  String get getStartedButton => '始める';

  @override
  String get whyShizukuWorksTitle => '雫が機能する理由';

  @override
  String get safeWorkaroundTitle => '安全な回避策';

  @override
  String get safeWorkaroundSubtitle =>
      'Shizuku を使用すると、危険なルートアクセスなしでブロートウェアを削除できます。';

  @override
  String get fullControlTitle => 'フルコントロール';

  @override
  String get fullControlSubtitle => '権限は完全に管理でき、いつでも取り消すことができます。';

  @override
  String get openSourceTitle => 'オープンソース';

  @override
  String get openSourceSubtitle => 'Shizuku はオープンソースであり、コミュニティから信頼されています。';

  @override
  String get understoodLetsGoButton => '分かりました、行きましょう';

  @override
  String get warningTitle => '警告';

  @override
  String get warningSubtitle => 'システムアプリを管理する前の重要なヒント';

  @override
  String get warningFirstItemTitle =>
      'システムアプリをアンインストールする前に、モバイルデータ、Bluetooth、ホットスポット、位置情報をオンにしてください。';

  @override
  String get warningFirstItemSubtitle =>
      '推奨アプリ以外で削除したアプリの中には、これらのシステム機能にバグが発生するものがあります。';

  @override
  String get warningSecondItemTitle => 'アンインストールする前にアプリのデータをバックアップしてください';

  @override
  String get warningSecondItemSubtitle => 'アプリをアンインストールする前に重要なデータをバックアップしてください';

  @override
  String get warningThirdItemTitle => 'すべてのシステムアプリを削除する必要はありません';

  @override
  String get warningThirdItemSubtitle =>
      'デバイスには多くのシステムアプリがあるかもしれませんが、すべて削除してもパフォーマンスは向上しません。';

  @override
  String get warningUadOverridesTitle => 'オープンソースとリアルタイム安全ルール';

  @override
  String get warningUadOverridesSubtitle =>
      'オープンソースのUADリストをベースにし、ユーザーが問題に遭遇した場合にはリアルタイムで安全オーバーライドを更新してデバイスを保護します。';

  @override
  String get warningFooterItemTitle =>
      'データの損失や重要なシステム アプリの削除による OS の破損については責任を負いません。';

  @override
  String get warningFooterItemSubtitle => '怖がらないで、気をつけてください!!';

  @override
  String get warningGotItButton => '了解しました';

  @override
  String get warningBadgeMobileData => 'モバイルデータ';

  @override
  String get warningBadgeWifi => 'Wi-Fi';

  @override
  String get warningBadgeBluetooth => 'Bluetooth';

  @override
  String get warningBadgeHotspot => 'テザリング';

  @override
  String get warningBadgeLocation => '位置情報';

  @override
  String get warningBadgeChats => 'チャット';

  @override
  String get warningBadgePhotos => '写真とファイル';

  @override
  String get warningBadgeAccounts => 'アカウント';

  @override
  String get warningBadgeOpenSource => 'オープンソース UAD';

  @override
  String get warningBadgeLiveOverrides => 'リアルタイム修正';

  @override
  String get warningBadgeRecommended => '推奨アプリ優先';

  @override
  String get warningScrollHint => '下にスクロールしてヒントを表示';

  @override
  String get warningDontShowAgainTitle => '起動時にこの警告を表示しない';

  @override
  String get warningDontShowAgainSubtitle => '設定 > 安全のヒント でいつでも再確認できます';

  @override
  String get nonRecommendedWarningTitle => '注意：非推奨アプリが選択されています';

  @override
  String nonRecommendedWarningMixedMessage(int count) {
    return '推奨カテゴリ以外のアプリが $count 個選択されています。';
  }

  @override
  String nonRecommendedWarningOnlyMessage(int count) {
    return '選択された $count 個のアプリはすべて非推奨カテゴリです。';
  }

  @override
  String get nonRecommendedWarningRiskBody =>
      '推奨リスト外のパッケージを変更または削除するとリスクが高まり、ブートループやシステムの不具合を引き起こす可能性があります。続行はご自身の責任で行ってください。';

  @override
  String get nonRecommendedWarningCancel => 'キャンセルして再確認';

  @override
  String get nonRecommendedWarningProceed => 'リスクを理解して続行';

  @override
  String get nonRecommendedDontShowAgainTitle => 'リスクのあるアプリについて再警告しない';

  @override
  String get nonRecommendedDontShowAgainSubtitle => '設定でいつでもこの保護を再有効化できます';

  @override
  String get warnOnNonRecommendedTitle => '非推奨アプリの警告';

  @override
  String get warnOnNonRecommendedSubtitle => '推奨外のアプリ選択時に5秒のカウントダウン警告を表示する';

  @override
  String get resetWarningsTitle => '安全警告をリセット';

  @override
  String get resetWarningsDone => '安全警告が再有効化されました';

  @override
  String get homeScreenTitle => 'アプリ';

  @override
  String homeScreenAppsWithUninstalled(int appsCount, int uninstalledCount) {
    return '$appsCount + $uninstalledCount uninstalled apps';
  }

  @override
  String get homeScreenRecommendedTitle => '推奨';

  @override
  String get homeScreenAdvancedTitle => '高度な';

  @override
  String get homeScreenExpertTitle => '専門家';

  @override
  String get homeScreenUnsafeTitle => '安全ではない';

  @override
  String get homeScreenWontUninstallTitle => 'アンインストールできません';

  @override
  String get homeScreenUnknownTitle => '未知';

  @override
  String get homeScreenSelected => '選択された';

  @override
  String get homeScreenAnalyseAction => 'Analyse & Remove';

  @override
  String homeScreenRecommendedCount(int count) {
    return '$count safe to remove';
  }

  @override
  String get analyseTitle => '分析する';

  @override
  String get analyseStillInDeviceTitle => 'まだデバイス内';

  @override
  String get analyseSelectPrefixHint => 'プレフィックスを選択';

  @override
  String get analyseUninstalledAppsTitle => 'アンインストールしたアプリを復元する';

  @override
  String get analyseRestoreAllTitle => 'すべてを復元';

  @override
  String get settingsTitle => '設定';

  @override
  String get noAdsBanner => '広告なし';

  @override
  String get noAdsTitle1 => '1ヶ月';

  @override
  String get noAdsSubTitle1 => 'サブスクリプション期間中、すべての広告が無効になります';

  @override
  String get noAdsTitle2 => '1年';

  @override
  String get noAdsPurchaseButton => '購入';

  @override
  String get aboutSectionTitle => 'について';

  @override
  String get aboutSectionHelpTitle => 'Youtubeチュートリアル';

  @override
  String get aboutSectionHelpSiteTitle => 'よくある質問サイト';

  @override
  String get aboutSectionSubmitFeedback => 'フィードバックを送信';

  @override
  String get aboutSectionGithubRepository => 'Githubリポジトリ';

  @override
  String get aboutSectionDiscord => '不和';

  @override
  String get aboutSectionNotice =>
      'アプリ内で問題が発生した場合は、Githubリポジトリ/ Discordサポートから報告してください。問題を報告する際には、必ずログとスクリーンショット（オプション）を添付してください。';

  @override
  String get generalSectionTitle => '一般的な';

  @override
  String get generalSectionDisplay => '画面';

  @override
  String get generalSectionAppIcon => 'アプリアイコン';

  @override
  String get generalSectionLanguage => '言語';

  @override
  String aboutPageVersion(String version) {
    return 'バージョン$version';
  }

  @override
  String get aboutPageDevelopersTitle => '開発者';

  @override
  String get aboutPageSponsorsTitle => 'スポンサー';

  @override
  String get changelogTitle => '変更履歴';

  @override
  String get displayTitle => '画面';

  @override
  String get displayAppearance => '外観';

  @override
  String get displayPureDarkMode => '純粋なダークモード';

  @override
  String get displaySystemMode => 'システム';

  @override
  String get displayLightMode => 'ライト';

  @override
  String get displayDarkMode => '暗い';

  @override
  String get donateSectionTitle => '寄付';

  @override
  String get donateSectionFirstItemTitle => 'サポートを表明する';

  @override
  String get donateSectionSecondItemTitle => 'スポンサーパネルの名前';

  @override
  String get donateSectionFirstItemSubTitle =>
      '寄付してサポートを示してください。寄付できない場合は、友達にアプリを共有してください😊';

  @override
  String get donateSectionSecondItemSubTitle =>
      'あなたの名前はスポンサーとしてAboutページに表示されます';

  @override
  String get donateButton => '寄付する';

  @override
  String logSectionTitle(int count) {
    return 'ログ:$count';
  }

  @override
  String get viewLogsTitle => 'ログを表示';

  @override
  String get languageTitle => '言語';

  @override
  String get appIconTitle => 'アプリアイコンを変更する';

  @override
  String get appIconNotSupported => 'このデバイスではアイコンの変更はサポートされていません';

  @override
  String get historyTitle => '歴史';

  @override
  String get noHistoryAvailable => '履歴はありません';

  @override
  String get clearAllHistoryTitle => 'すべての履歴を削除';

  @override
  String get clearAllHistoryContent => 'すべての履歴を削除してもよろしいですか?';

  @override
  String get historyReadyToRemove => '削除準備完了';

  @override
  String get historyDeprecationNoticeTitle => 'Notice';

  @override
  String get historyDeprecationNoticeMessage =>
      'This section might be removed soon as you can now view and restore uninstalled apps directly using the \"Uninstalled\" filter on the Home screen.';

  @override
  String get historyDeprecationNoticeAction => 'Try Home Filter';

  @override
  String get shizukuNotInstalledSnackBar => '雫がインストールされていません';

  @override
  String get shizukuNotRunningToast => '雫が走らない、雫が開く';

  @override
  String get shizukuPermissionNotGrantedToast => '雫の許可が下りませんでした。雫を開きます。';

  @override
  String get finish => '仕上げる';

  @override
  String get next => '次';

  @override
  String get tutorialText1 =>
      '- アプリを選択するには長押ししてください\n- アプリをアンインストールするには、削除（ゴミ箱アイコン）をクリックしてください';

  @override
  String get tutorialText2 =>
      '- 右矢印（→）をクリックして、そのアプリをアンインストールします。\n- 「実行」をクリックして、選択したすべてのアプリをアンインストールします。';

  @override
  String get tutorialText3 =>
      '- 3つのオプションがあります：\n1. アンインストール：アプリをアンインストールします\n2. データを保持したままアンインストール：アプリのデータを保持したままアプリを削除します\n3. 無効化：アンインストールできないアプリもあります。このオプションを使用してアプリを無効化します';

  @override
  String get tutorialText4 =>
      '- アンインストールしたアプリを復元する：\n- アンインストールしたすべてのアプリを復元するには、「すべて復元」をクリックします。\n- 特定のアプリを復元するには、個々のアプリ項目の「復元」をクリックします。';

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
  String get all => '全て';

  @override
  String get searchApps => '検索アプリ';

  @override
  String get error => 'エラー';

  @override
  String get unknownError => '不明なエラー';

  @override
  String restoringApp(String appName) {
    return '$appNameを復元中...';
  }

  @override
  String successfullyRestored(String appName) {
    return '正常に復元されました$appName';
  }

  @override
  String failedToRestore(String appName) {
    return '$appNameの復元に失敗しました';
  }

  @override
  String get noUninstalledAppsToRestore => '復元するアンインストール済みアプリはありません';

  @override
  String restoringAppsCount(int count) {
    return '$count個のアプリを復元しています...';
  }

  @override
  String restoreComplete(int success, int fail) {
    return '復元完了 - 成功:$success、失敗:$fail';
  }

  @override
  String get noUninstalledAppsAvailable => 'アンインストールされたアプリはありません';

  @override
  String get restoreSelected => '選択した項目を復元';

  @override
  String get noAppsFoundToUninstall => 'アンインストールするアプリが見つかりませんでした';

  @override
  String get safelyRestoreDeletedItems => '削除したアイテムを安全に復元';

  @override
  String get noUninstalledAppsFound => 'アンインストールされたアプリは見つかりませんでした';

  @override
  String get aboutAndSupport => '概要とサポート';

  @override
  String get rateAndReview => '評価とレビュー';

  @override
  String get developer => '開発者';

  @override
  String get removeAdsSub => '広告を削除して開発を支援しましょう';

  @override
  String get debugConfig => 'デバッグ設定';

  @override
  String get status => '状態';

  @override
  String get statusFree => '無料';

  @override
  String get statusPremium => 'プレミアム';

  @override
  String get enterDebugUserId => 'デバッグユーザーIDを入力してください';

  @override
  String get logout => 'ログアウト';

  @override
  String userId(String id) {
    return 'ユーザーID:$id';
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
  String get toolsUsed => '使用';

  @override
  String get noActivePurchaseFound => '有効な購入は見つかりませんでした。';

  @override
  String get ignoredString => 'Ignore this string!';

  @override
  String get clearData => 'データを消去';

  @override
  String get closeBtn => '閉じる';

  @override
  String get skipBtn => 'スキップ';

  @override
  String get interactiveTutorial => 'インタラクティブなチュートリアル';

  @override
  String get coachSearchAppsTitle => 'アプリを検索';

  @override
  String get coachSearchAppsBody => '名前やパッケージでアプリをすばやく見つけます。';

  @override
  String get coachRestoreTitle => '復元';

  @override
  String get coachRestoreBody => 'アンインストールしたアプリをここで確認および復元します。';

  @override
  String get coachPreviousBtn => '戻る';

  @override
  String get coachNextBtn => '次へ';

  @override
  String get coachFinishBtn => '完了';

  @override
  String get coachGotItBtn => '了解！';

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
