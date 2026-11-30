import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('ja'),
    Locale('pt'),
    Locale('ru'),
    Locale('ta'),
    Locale('zh')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Debloater'**
  String get appTitle;

  /// No description provided for @devName.
  ///
  /// In en, this message translates to:
  /// **'Santhosh Subramani'**
  String get devName;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get ok;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @processing.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get processing;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @run.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get run;

  /// No description provided for @continueAction.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueAction;

  /// No description provided for @restore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restore;

  /// No description provided for @disable.
  ///
  /// In en, this message translates to:
  /// **'Disable'**
  String get disable;

  /// No description provided for @keepDataUninstall.
  ///
  /// In en, this message translates to:
  /// **'Uninstall While keeping its data'**
  String get keepDataUninstall;

  /// No description provided for @uninstall.
  ///
  /// In en, this message translates to:
  /// **'Uninstall'**
  String get uninstall;

  /// No description provided for @monthly.
  ///
  /// In en, this message translates to:
  /// **'monthly'**
  String get monthly;

  /// No description provided for @subscriptions.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get subscriptions;

  /// No description provided for @yearly.
  ///
  /// In en, this message translates to:
  /// **'yearly'**
  String get yearly;

  /// No description provided for @year.
  ///
  /// In en, this message translates to:
  /// **'year'**
  String get year;

  /// No description provided for @months.
  ///
  /// In en, this message translates to:
  /// **'months'**
  String get months;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'month'**
  String get month;

  /// No description provided for @termsAndConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms And Conditions'**
  String get termsAndConditions;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @adBlockTitle.
  ///
  /// In en, this message translates to:
  /// **'AdBlocker Detected'**
  String get adBlockTitle;

  /// No description provided for @adBlockContentTitle.
  ///
  /// In en, this message translates to:
  /// **'Please turn off adBlocker'**
  String get adBlockContentTitle;

  /// No description provided for @adBlockContentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Check if you have any adblock DNS in system settings-> Network & Internet -> Private Dns \n Remove if you find anything related to Ad Blocking'**
  String get adBlockContentSubtitle;

  /// No description provided for @premiumUserDialog.
  ///
  /// In en, this message translates to:
  /// **'You are already a premium user!'**
  String get premiumUserDialog;

  /// No description provided for @proTitle.
  ///
  /// In en, this message translates to:
  /// **'Pro'**
  String get proTitle;

  /// No description provided for @benefitOne.
  ///
  /// In en, this message translates to:
  /// **'No Ads in entire app'**
  String get benefitOne;

  /// No description provided for @benefitTwo.
  ///
  /// In en, this message translates to:
  /// **'It supports the development very much'**
  String get benefitTwo;

  /// No description provided for @footerText.
  ///
  /// In en, this message translates to:
  /// **'A purchase will be applied to your account upon confirmation of the amount selected. Subscriptions will automatically renew unless cancelled within 24 hours of end of current period. You can cancel anytime using your account settings.'**
  String get footerText;

  /// No description provided for @restorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore Purchases'**
  String get restorePurchases;

  /// No description provided for @firstSubscriptionOne.
  ///
  /// In en, this message translates to:
  /// **'1'**
  String get firstSubscriptionOne;

  /// No description provided for @firstSubscriptionYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get firstSubscriptionYear;

  /// No description provided for @secondSubscriptionOne.
  ///
  /// In en, this message translates to:
  /// **'6'**
  String get secondSubscriptionOne;

  /// No description provided for @secondSubscriptionYear.
  ///
  /// In en, this message translates to:
  /// **'months'**
  String get secondSubscriptionYear;

  /// No description provided for @thirdSubscriptionOne.
  ///
  /// In en, this message translates to:
  /// **'1'**
  String get thirdSubscriptionOne;

  /// No description provided for @thirdSubscriptionYear.
  ///
  /// In en, this message translates to:
  /// **'month'**
  String get thirdSubscriptionYear;

  /// No description provided for @purchaseTitle.
  ///
  /// In en, this message translates to:
  /// **'Purchase Done ?'**
  String get purchaseTitle;

  /// No description provided for @purchaseSubtitle.
  ///
  /// In en, this message translates to:
  /// **'If purchase is completed click OK to restart the app,\n CANCEL if didn\'t purchased'**
  String get purchaseSubtitle;

  /// No description provided for @shizukuNotRunningWarning.
  ///
  /// In en, this message translates to:
  /// **'Shizuku Not Running, Go start it with Wireless Debugging'**
  String get shizukuNotRunningWarning;

  /// No description provided for @shizukuPermissionNotGrantedWarning.
  ///
  /// In en, this message translates to:
  /// **' Shizuku Permission Not Granted'**
  String get shizukuPermissionNotGrantedWarning;

  /// No description provided for @grantShizukuPermissionButton.
  ///
  /// In en, this message translates to:
  /// **'Grant Permission'**
  String get grantShizukuPermissionButton;

  /// Guide Button shown in center on Splash Screen redirects to guide of shizuku if user did not installed shizuku app.
  ///
  /// In en, this message translates to:
  /// **'Step-By-Step Guide'**
  String get shizukuNotInstalledGuide;

  /// No description provided for @openShizukuButton.
  ///
  /// In en, this message translates to:
  /// **'Open Shizuku'**
  String get openShizukuButton;

  /// Text shown in center on Splash Screen if user did not installed shizuku app.
  ///
  /// In en, this message translates to:
  /// **'You cannot manage bloatwares without this app'**
  String get shizukuNotInstalledWarning;

  /// No description provided for @installShizukuLaterButton.
  ///
  /// In en, this message translates to:
  /// **'install later'**
  String get installShizukuLaterButton;

  /// Title of the bottom sheet shown when an action needs Shizuku but it isn't ready.
  ///
  /// In en, this message translates to:
  /// **'Shizuku Needed'**
  String get shizukuRequiredSheetTitle;

  /// Subtitle of the bottom sheet shown when an action needs Shizuku but it isn't ready.
  ///
  /// In en, this message translates to:
  /// **'This action needs Shizuku to run. Set it up, then try again.'**
  String get shizukuRequiredSheetSubtitle;

  /// Button in the Shizuku-required bottom sheet that opens the Play Store listing for Shizuku.
  ///
  /// In en, this message translates to:
  /// **'Install Shizuku'**
  String get installShizukuButton;

  /// No description provided for @uninstallBloatwareMessage.
  ///
  /// In en, this message translates to:
  /// **'Uninstall Bloatware from Your device'**
  String get uninstallBloatwareMessage;

  /// No description provided for @removeBloatwaresTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove Bloatwares'**
  String get removeBloatwaresTitle;

  /// No description provided for @removeBloatwaresSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Remove bloatware and unwanted apps with working Workaround.'**
  String get removeBloatwaresSubtitle;

  /// No description provided for @noComputerNeededTitle.
  ///
  /// In en, this message translates to:
  /// **'No Computer Needed'**
  String get noComputerNeededTitle;

  /// No description provided for @noComputerNeededSubtitle.
  ///
  /// In en, this message translates to:
  /// **'All operations run directly on your phone If you are Android 11+'**
  String get noComputerNeededSubtitle;

  /// No description provided for @noRootRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'No Root Required'**
  String get noRootRequiredTitle;

  /// No description provided for @noRootRequiredSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Safe and easy to use without rooting your device'**
  String get noRootRequiredSubtitle;

  /// No description provided for @trustedHelperAppTitle.
  ///
  /// In en, this message translates to:
  /// **'Trusted Helper App'**
  String get trustedHelperAppTitle;

  /// No description provided for @trustedHelperAppSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Uses Shizuku, a trusted helper app from Google Play'**
  String get trustedHelperAppSubtitle;

  /// No description provided for @getStartedButton.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStartedButton;

  /// No description provided for @whyShizukuWorksTitle.
  ///
  /// In en, this message translates to:
  /// **'Why Shizuku Works'**
  String get whyShizukuWorksTitle;

  /// No description provided for @safeWorkaroundTitle.
  ///
  /// In en, this message translates to:
  /// **'Safe Workaround'**
  String get safeWorkaroundTitle;

  /// No description provided for @safeWorkaroundSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Shizuku lets us remove bloatware without risky root access.'**
  String get safeWorkaroundSubtitle;

  /// No description provided for @fullControlTitle.
  ///
  /// In en, this message translates to:
  /// **'Full Control'**
  String get fullControlTitle;

  /// No description provided for @fullControlSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You’re in full control of permissions and can revoke anytime.'**
  String get fullControlSubtitle;

  /// No description provided for @openSourceTitle.
  ///
  /// In en, this message translates to:
  /// **'Open Source'**
  String get openSourceTitle;

  /// No description provided for @openSourceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Shizuku is open source and community trusted.'**
  String get openSourceSubtitle;

  /// No description provided for @understoodLetsGoButton.
  ///
  /// In en, this message translates to:
  /// **'Understood lets go'**
  String get understoodLetsGoButton;

  /// No description provided for @warningTitle.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get warningTitle;

  /// No description provided for @warningSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Essential tips before you begin managing system apps'**
  String get warningSubtitle;

  /// No description provided for @warningFirstItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Turn on connectivity before managing apps'**
  String get warningFirstItemTitle;

  /// No description provided for @warningFirstItemSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keep mobile data, Wi-Fi, Bluetooth, hotspot, and location on before modifying system apps so network and system services stay healthy.'**
  String get warningFirstItemSubtitle;

  /// No description provided for @warningSecondItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup app data before uninstalling'**
  String get warningSecondItemTitle;

  /// No description provided for @warningSecondItemSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Export important data, accounts, and chats before removing any packages to avoid irreversible data loss.'**
  String get warningSecondItemSubtitle;

  /// No description provided for @warningThirdItemTitle.
  ///
  /// In en, this message translates to:
  /// **'No need to disable all apps'**
  String get warningThirdItemTitle;

  /// No description provided for @warningThirdItemSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Removing every system app will not necessarily result in a huge performance boost and may cause bugs. Stick to Recommended apps.'**
  String get warningThirdItemSubtitle;

  /// No description provided for @warningUadOverridesTitle.
  ///
  /// In en, this message translates to:
  /// **'Open-Source & Live Overrides'**
  String get warningUadOverridesTitle;

  /// No description provided for @warningUadOverridesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We use the open-source Universal Android Debloater (UAD) list as our foundation, and continuously apply live safety overrides if users face any issues on specific ROMs.'**
  String get warningUadOverridesSubtitle;

  /// No description provided for @warningFooterItemTitle.
  ///
  /// In en, this message translates to:
  /// **'You are in full control of your device'**
  String get warningFooterItemTitle;

  /// No description provided for @warningFooterItemSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We provide verified presets and dynamic overrides, but modifying system software requires care. Don\'t be afraid, just be mindful!'**
  String get warningFooterItemSubtitle;

  /// No description provided for @warningGotItButton.
  ///
  /// In en, this message translates to:
  /// **'I Understand'**
  String get warningGotItButton;

  /// No description provided for @warningBadgeMobileData.
  ///
  /// In en, this message translates to:
  /// **'Mobile Data'**
  String get warningBadgeMobileData;

  /// No description provided for @warningBadgeWifi.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi'**
  String get warningBadgeWifi;

  /// No description provided for @warningBadgeBluetooth.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth'**
  String get warningBadgeBluetooth;

  /// No description provided for @warningBadgeHotspot.
  ///
  /// In en, this message translates to:
  /// **'Hotspot'**
  String get warningBadgeHotspot;

  /// No description provided for @warningBadgeLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get warningBadgeLocation;

  /// No description provided for @warningBadgeChats.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get warningBadgeChats;

  /// No description provided for @warningBadgePhotos.
  ///
  /// In en, this message translates to:
  /// **'Media & Files'**
  String get warningBadgePhotos;

  /// No description provided for @warningBadgeAccounts.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get warningBadgeAccounts;

  /// No description provided for @warningBadgeOpenSource.
  ///
  /// In en, this message translates to:
  /// **'Open-Source UAD'**
  String get warningBadgeOpenSource;

  /// No description provided for @warningBadgeLiveOverrides.
  ///
  /// In en, this message translates to:
  /// **'Live Overrides'**
  String get warningBadgeLiveOverrides;

  /// No description provided for @warningBadgeRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended First'**
  String get warningBadgeRecommended;

  /// No description provided for @warningScrollHint.
  ///
  /// In en, this message translates to:
  /// **'Scroll down for more tips'**
  String get warningScrollHint;

  /// No description provided for @warningDontShowAgainTitle.
  ///
  /// In en, this message translates to:
  /// **'Don\'t show this warning on startup'**
  String get warningDontShowAgainTitle;

  /// No description provided for @warningDontShowAgainSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You can always review these safety tips in Settings > Safety tips'**
  String get warningDontShowAgainSubtitle;

  /// No description provided for @nonRecommendedWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Caution: Non-Recommended Apps'**
  String get nonRecommendedWarningTitle;

  /// No description provided for @nonRecommendedWarningMixedMessage.
  ///
  /// In en, this message translates to:
  /// **'You selected {count} app(s) outside the Recommended category alongside recommended apps.'**
  String nonRecommendedWarningMixedMessage(int count);

  /// No description provided for @nonRecommendedWarningOnlyMessage.
  ///
  /// In en, this message translates to:
  /// **'All {count} selected app(s) are outside the Recommended category.'**
  String nonRecommendedWarningOnlyMessage(int count);

  /// No description provided for @nonRecommendedWarningRiskBody.
  ///
  /// In en, this message translates to:
  /// **'Modifying or removing apps outside the Recommended list carries higher risk and may cause device bootloops or system malfunctions. Proceeding is entirely at your own care and responsibility.'**
  String get nonRecommendedWarningRiskBody;

  /// No description provided for @nonRecommendedWarningCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel & Review'**
  String get nonRecommendedWarningCancel;

  /// No description provided for @nonRecommendedWarningProceed.
  ///
  /// In en, this message translates to:
  /// **'I Understand the Risk, Proceed'**
  String get nonRecommendedWarningProceed;

  /// No description provided for @nonRecommendedDontShowAgainTitle.
  ///
  /// In en, this message translates to:
  /// **'Don\'t warn me again for risky apps'**
  String get nonRecommendedDontShowAgainTitle;

  /// No description provided for @nonRecommendedDontShowAgainSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You can re-enable this protection anytime in Settings'**
  String get nonRecommendedDontShowAgainSubtitle;

  /// No description provided for @warnOnNonRecommendedTitle.
  ///
  /// In en, this message translates to:
  /// **'Warn on non-recommended apps'**
  String get warnOnNonRecommendedTitle;

  /// No description provided for @warnOnNonRecommendedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show 5-second countdown warning when selecting apps outside Recommended'**
  String get warnOnNonRecommendedSubtitle;

  /// No description provided for @resetWarningsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset safety warnings'**
  String get resetWarningsTitle;

  /// No description provided for @resetWarningsDone.
  ///
  /// In en, this message translates to:
  /// **'Safety warnings have been re-enabled'**
  String get resetWarningsDone;

  /// No description provided for @homeScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Apps'**
  String get homeScreenTitle;

  /// No description provided for @homeScreenAppsWithUninstalled.
  ///
  /// In en, this message translates to:
  /// **'{appsCount} + {uninstalledCount} uninstalled apps'**
  String homeScreenAppsWithUninstalled(int appsCount, int uninstalledCount);

  /// No description provided for @homeScreenRecommendedTitle.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get homeScreenRecommendedTitle;

  /// No description provided for @homeScreenAdvancedTitle.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get homeScreenAdvancedTitle;

  /// No description provided for @homeScreenExpertTitle.
  ///
  /// In en, this message translates to:
  /// **'Expert'**
  String get homeScreenExpertTitle;

  /// No description provided for @homeScreenUnsafeTitle.
  ///
  /// In en, this message translates to:
  /// **'Unsafe'**
  String get homeScreenUnsafeTitle;

  /// No description provided for @homeScreenWontUninstallTitle.
  ///
  /// In en, this message translates to:
  /// **'Wont Uninstall'**
  String get homeScreenWontUninstallTitle;

  /// No description provided for @homeScreenUnknownTitle.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get homeScreenUnknownTitle;

  /// No description provided for @homeScreenSelected.
  ///
  /// In en, this message translates to:
  /// **'selected'**
  String get homeScreenSelected;

  /// No description provided for @homeScreenAnalyseAction.
  ///
  /// In en, this message translates to:
  /// **'Analyse & Remove'**
  String get homeScreenAnalyseAction;

  /// No description provided for @homeScreenRecommendedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} safe to remove'**
  String homeScreenRecommendedCount(int count);

  /// No description provided for @analyseTitle.
  ///
  /// In en, this message translates to:
  /// **'Analyse'**
  String get analyseTitle;

  /// No description provided for @analyseStillInDeviceTitle.
  ///
  /// In en, this message translates to:
  /// **'Still In Device'**
  String get analyseStillInDeviceTitle;

  /// No description provided for @analyseSelectPrefixHint.
  ///
  /// In en, this message translates to:
  /// **'Select Prefix'**
  String get analyseSelectPrefixHint;

  /// No description provided for @analyseUninstalledAppsTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore Uninstalled Apps'**
  String get analyseUninstalledAppsTitle;

  /// No description provided for @analyseRestoreAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore All'**
  String get analyseRestoreAllTitle;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @noAdsBanner.
  ///
  /// In en, this message translates to:
  /// **'No Ads'**
  String get noAdsBanner;

  /// No description provided for @noAdsTitle1.
  ///
  /// In en, this message translates to:
  /// **'1 Month'**
  String get noAdsTitle1;

  /// No description provided for @noAdsSubTitle1.
  ///
  /// In en, this message translates to:
  /// **'All Ads will be disabled for subscription period'**
  String get noAdsSubTitle1;

  /// No description provided for @noAdsTitle2.
  ///
  /// In en, this message translates to:
  /// **'1 Year'**
  String get noAdsTitle2;

  /// No description provided for @noAdsPurchaseButton.
  ///
  /// In en, this message translates to:
  /// **'Purchase'**
  String get noAdsPurchaseButton;

  /// No description provided for @aboutSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutSectionTitle;

  /// No description provided for @aboutSectionHelpTitle.
  ///
  /// In en, this message translates to:
  /// **'Youtube Tutorial'**
  String get aboutSectionHelpTitle;

  /// No description provided for @aboutSectionHelpSiteTitle.
  ///
  /// In en, this message translates to:
  /// **'Faq site'**
  String get aboutSectionHelpSiteTitle;

  /// No description provided for @aboutSectionSubmitFeedback.
  ///
  /// In en, this message translates to:
  /// **'Submit Feedback'**
  String get aboutSectionSubmitFeedback;

  /// No description provided for @aboutSectionGithubRepository.
  ///
  /// In en, this message translates to:
  /// **'Github Repository'**
  String get aboutSectionGithubRepository;

  /// No description provided for @aboutSectionDiscord.
  ///
  /// In en, this message translates to:
  /// **'Discord'**
  String get aboutSectionDiscord;

  /// No description provided for @aboutSectionNotice.
  ///
  /// In en, this message translates to:
  /// **'If any issues occur within app please report it via the Github repository / Discord support, when submitting an issue, be sure to give logs and optionally screenshots'**
  String get aboutSectionNotice;

  /// No description provided for @generalSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get generalSectionTitle;

  /// No description provided for @generalSectionDisplay.
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get generalSectionDisplay;

  /// No description provided for @generalSectionAppIcon.
  ///
  /// In en, this message translates to:
  /// **'App Icon'**
  String get generalSectionAppIcon;

  /// No description provided for @generalSectionLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get generalSectionLanguage;

  /// version of app without build number
  ///
  /// In en, this message translates to:
  /// **'version {version}'**
  String aboutPageVersion(String version);

  /// No description provided for @aboutPageDevelopersTitle.
  ///
  /// In en, this message translates to:
  /// **'Developers'**
  String get aboutPageDevelopersTitle;

  /// No description provided for @aboutPageSponsorsTitle.
  ///
  /// In en, this message translates to:
  /// **'Sponsors'**
  String get aboutPageSponsorsTitle;

  /// No description provided for @changelogTitle.
  ///
  /// In en, this message translates to:
  /// **'Changelog'**
  String get changelogTitle;

  /// No description provided for @displayTitle.
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get displayTitle;

  /// No description provided for @displayAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get displayAppearance;

  /// No description provided for @displayPureDarkMode.
  ///
  /// In en, this message translates to:
  /// **'Pure Dark Mode'**
  String get displayPureDarkMode;

  /// No description provided for @displaySystemMode.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get displaySystemMode;

  /// No description provided for @displayLightMode.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get displayLightMode;

  /// No description provided for @displayDarkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get displayDarkMode;

  /// No description provided for @donateSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Donations'**
  String get donateSectionTitle;

  /// No description provided for @donateSectionFirstItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Show Your Support'**
  String get donateSectionFirstItemTitle;

  /// No description provided for @donateSectionSecondItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Name in Sponsors Panel'**
  String get donateSectionSecondItemTitle;

  /// No description provided for @donateSectionFirstItemSubTitle.
  ///
  /// In en, this message translates to:
  /// **'Show your support by donating!, if you cant donate, share my app to your friends 😊'**
  String get donateSectionFirstItemSubTitle;

  /// No description provided for @donateSectionSecondItemSubTitle.
  ///
  /// In en, this message translates to:
  /// **'Your name will be displayed in about page as sponsor'**
  String get donateSectionSecondItemSubTitle;

  /// No description provided for @donateButton.
  ///
  /// In en, this message translates to:
  /// **'Donate'**
  String get donateButton;

  /// log count of app
  ///
  /// In en, this message translates to:
  /// **'Logs: {count}'**
  String logSectionTitle(int count);

  /// No description provided for @viewLogsTitle.
  ///
  /// In en, this message translates to:
  /// **'View Logs'**
  String get viewLogsTitle;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Languages'**
  String get languageTitle;

  /// No description provided for @appIconTitle.
  ///
  /// In en, this message translates to:
  /// **'Change App Icon'**
  String get appIconTitle;

  /// No description provided for @appIconNotSupported.
  ///
  /// In en, this message translates to:
  /// **'Changing the icon is not supported on this device'**
  String get appIconNotSupported;

  /// history page title
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyTitle;

  /// No description provided for @noHistoryAvailable.
  ///
  /// In en, this message translates to:
  /// **'No history available'**
  String get noHistoryAvailable;

  /// No description provided for @clearAllHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete All History'**
  String get clearAllHistoryTitle;

  /// No description provided for @clearAllHistoryContent.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete all history?'**
  String get clearAllHistoryContent;

  /// No description provided for @historyReadyToRemove.
  ///
  /// In en, this message translates to:
  /// **'Ready to remove'**
  String get historyReadyToRemove;

  /// Title for notice about future removal of history/uninstalled section
  ///
  /// In en, this message translates to:
  /// **'Notice'**
  String get historyDeprecationNoticeTitle;

  /// Message explaining that the history/uninstalled section may be removed because of the home screen uninstalled filter
  ///
  /// In en, this message translates to:
  /// **'This section might be removed soon as you can now view and restore uninstalled apps directly using the \"Uninstalled\" filter on the Home screen.'**
  String get historyDeprecationNoticeMessage;

  /// Action button to navigate to home screen and try the uninstalled filter
  ///
  /// In en, this message translates to:
  /// **'Try Home Filter'**
  String get historyDeprecationNoticeAction;

  /// No description provided for @shizukuNotInstalledSnackBar.
  ///
  /// In en, this message translates to:
  /// **'Shizuku is not installed'**
  String get shizukuNotInstalledSnackBar;

  /// No description provided for @shizukuNotRunningToast.
  ///
  /// In en, this message translates to:
  /// **'Shizuku not running, opening Shizuku'**
  String get shizukuNotRunningToast;

  /// No description provided for @shizukuPermissionNotGrantedToast.
  ///
  /// In en, this message translates to:
  /// **'Shizuku permission not granted, opening Shizuku'**
  String get shizukuPermissionNotGrantedToast;

  /// No description provided for @finish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get finish;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @tutorialText1.
  ///
  /// In en, this message translates to:
  /// **'- Long Press to select apps\n- You can click Delete (bin icon) to uninstall them'**
  String get tutorialText1;

  /// No description provided for @tutorialText2.
  ///
  /// In en, this message translates to:
  /// **'- Click on right arrow ( → ) to Uninstall that particular app\n- Click Run to Uninstall all Apps you Selected'**
  String get tutorialText2;

  /// No description provided for @tutorialText3.
  ///
  /// In en, this message translates to:
  /// **'- You have 3 Options:\n1. Uninstall:  uninstalls the app\n2. Uninstall while keeping its data: this option deletes the app while keeping the data of app\n3. Disable : some apps wont uninstall, use this to disable it'**
  String get tutorialText3;

  /// No description provided for @tutorialText4.
  ///
  /// In en, this message translates to:
  /// **'- Restore Uninstalled Apps:\n- click on Restore All to restore all uninstalled apps\n- click restore in individual app item to restore that particular app'**
  String get tutorialText4;

  /// No description provided for @tutorialStep1.
  ///
  /// In en, this message translates to:
  /// **'- Tap apps to select them\n- Then tap Review & Remove'**
  String get tutorialStep1;

  /// No description provided for @tutorialStep2.
  ///
  /// In en, this message translates to:
  /// **'- The colored tag shows how safe each app is to remove: Recommended is safe, Expert and Unsafe need care\n- Pick how to remove them, then tap Remove'**
  String get tutorialStep2;

  /// No description provided for @tutorialStep3.
  ///
  /// In en, this message translates to:
  /// **'- You have 3 options:\n1. Uninstall: removes the app\n2. Uninstall while keeping its data: removes the app but keeps its data\n3. Disable: hides and stops the app, the gentlest option'**
  String get tutorialStep3;

  /// No description provided for @tutorialStep4.
  ///
  /// In en, this message translates to:
  /// **'- Changed your mind? Tap Undo right after removing\n- Any removed app can be restored from the Removed tab or from History'**
  String get tutorialStep4;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @searchApps.
  ///
  /// In en, this message translates to:
  /// **'Search apps'**
  String get searchApps;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @unknownError.
  ///
  /// In en, this message translates to:
  /// **'Unknown error'**
  String get unknownError;

  /// No description provided for @restoringApp.
  ///
  /// In en, this message translates to:
  /// **'Restoring {appName}...'**
  String restoringApp(String appName);

  /// No description provided for @successfullyRestored.
  ///
  /// In en, this message translates to:
  /// **'Successfully restored {appName}'**
  String successfullyRestored(String appName);

  /// No description provided for @failedToRestore.
  ///
  /// In en, this message translates to:
  /// **'Failed to restore {appName}'**
  String failedToRestore(String appName);

  /// No description provided for @noUninstalledAppsToRestore.
  ///
  /// In en, this message translates to:
  /// **'No uninstalled apps to restore'**
  String get noUninstalledAppsToRestore;

  /// No description provided for @restoringAppsCount.
  ///
  /// In en, this message translates to:
  /// **'Restoring {count} app(s)...'**
  String restoringAppsCount(int count);

  /// No description provided for @restoreComplete.
  ///
  /// In en, this message translates to:
  /// **'Restore complete - Success: {success}, Failed: {fail}'**
  String restoreComplete(int success, int fail);

  /// No description provided for @noUninstalledAppsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No uninstalled apps available'**
  String get noUninstalledAppsAvailable;

  /// No description provided for @restoreSelected.
  ///
  /// In en, this message translates to:
  /// **'Restore Selected'**
  String get restoreSelected;

  /// No description provided for @noAppsFoundToUninstall.
  ///
  /// In en, this message translates to:
  /// **'No apps found to uninstall'**
  String get noAppsFoundToUninstall;

  /// No description provided for @safelyRestoreDeletedItems.
  ///
  /// In en, this message translates to:
  /// **'Safely restore deleted items'**
  String get safelyRestoreDeletedItems;

  /// No description provided for @noUninstalledAppsFound.
  ///
  /// In en, this message translates to:
  /// **'No uninstalled apps found'**
  String get noUninstalledAppsFound;

  /// No description provided for @aboutAndSupport.
  ///
  /// In en, this message translates to:
  /// **'About & Support'**
  String get aboutAndSupport;

  /// No description provided for @rateAndReview.
  ///
  /// In en, this message translates to:
  /// **'Rate & Review'**
  String get rateAndReview;

  /// No description provided for @developer.
  ///
  /// In en, this message translates to:
  /// **'Developer'**
  String get developer;

  /// No description provided for @removeAdsSub.
  ///
  /// In en, this message translates to:
  /// **'Remove ads & support development'**
  String get removeAdsSub;

  /// No description provided for @debugConfig.
  ///
  /// In en, this message translates to:
  /// **'DEBUG CONFIG'**
  String get debugConfig;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @statusFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get statusFree;

  /// No description provided for @statusPremium.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get statusPremium;

  /// No description provided for @enterDebugUserId.
  ///
  /// In en, this message translates to:
  /// **'Enter Debug User ID'**
  String get enterDebugUserId;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @userId.
  ///
  /// In en, this message translates to:
  /// **'User ID: {id}'**
  String userId(String id);

  /// No description provided for @homeScreenReviewAction.
  ///
  /// In en, this message translates to:
  /// **'Review & Remove'**
  String get homeScreenReviewAction;

  /// No description provided for @reviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review & Remove'**
  String get reviewTitle;

  /// No description provided for @reviewRemovedTab.
  ///
  /// In en, this message translates to:
  /// **'Removed'**
  String get reviewRemovedTab;

  /// No description provided for @reviewMethodTitle.
  ///
  /// In en, this message translates to:
  /// **'How should they be removed?'**
  String get reviewMethodTitle;

  /// No description provided for @methodUninstallDesc.
  ///
  /// In en, this message translates to:
  /// **'Removes the app for your user. You can restore it any time.'**
  String get methodUninstallDesc;

  /// No description provided for @methodKeepDataDesc.
  ///
  /// In en, this message translates to:
  /// **'Same as Uninstall, but keeps the app\'s data so a restore brings its settings back.'**
  String get methodKeepDataDesc;

  /// No description provided for @methodDisableDesc.
  ///
  /// In en, this message translates to:
  /// **'Keeps the app installed but hidden and stopped. The gentlest option, great for trying a removal out.'**
  String get methodDisableDesc;

  /// No description provided for @reviewRiskHint.
  ///
  /// In en, this message translates to:
  /// **'Some of these apps are risky to remove. Consider Disable first, it\'s easy to undo.'**
  String get reviewRiskHint;

  /// No description provided for @removeAppsButton.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Remove 1 app} other{Remove {count} apps}}'**
  String removeAppsButton(int count);

  /// No description provided for @disableAppsButton.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Disable 1 app} other{Disable {count} apps}}'**
  String disableAppsButton(int count);

  /// No description provided for @removingApp.
  ///
  /// In en, this message translates to:
  /// **'Removing {appName}...'**
  String removingApp(String appName);

  /// No description provided for @removeResultSuccess.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 app removed} other{{count} apps removed}}'**
  String removeResultSuccess(int count);

  /// No description provided for @removeResultFailed.
  ///
  /// In en, this message translates to:
  /// **'{count} failed'**
  String removeResultFailed(int count);

  /// No description provided for @removeResultShizukuNotReady.
  ///
  /// In en, this message translates to:
  /// **'Shizuku wasn\'t ready, so nothing was changed.'**
  String get removeResultShizukuNotReady;

  /// No description provided for @undoButton.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undoButton;

  /// No description provided for @unsafeConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove risky apps?'**
  String get unsafeConfirmTitle;

  /// No description provided for @unsafeConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'These apps are marked Unsafe. Removing them can break your phone and may need a factory reset to fix.'**
  String get unsafeConfirmBody;

  /// No description provided for @unsafeConfirmCheckbox.
  ///
  /// In en, this message translates to:
  /// **'I understand the risk'**
  String get unsafeConfirmCheckbox;

  /// No description provided for @removedDisabledLabel.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get removedDisabledLabel;

  /// No description provided for @uninstalledLabel.
  ///
  /// In en, this message translates to:
  /// **'Uninstalled'**
  String get uninstalledLabel;

  /// No description provided for @cantRemoveApp.
  ///
  /// In en, this message translates to:
  /// **'{appName} can\'t be removed'**
  String cantRemoveApp(String appName);

  /// No description provided for @shizukuBannerAction.
  ///
  /// In en, this message translates to:
  /// **'Set up'**
  String get shizukuBannerAction;

  /// No description provided for @howItWorksTitle.
  ///
  /// In en, this message translates to:
  /// **'How it works'**
  String get howItWorksTitle;

  /// No description provided for @safetyTipsTitle.
  ///
  /// In en, this message translates to:
  /// **'Safety tips'**
  String get safetyTipsTitle;

  /// No description provided for @copyDiagnosticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Copy diagnostic info'**
  String get copyDiagnosticsTitle;

  /// No description provided for @copyDiagnosticsDone.
  ///
  /// In en, this message translates to:
  /// **'Copied. Paste it into your bug report.'**
  String get copyDiagnosticsDone;

  /// No description provided for @filterSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter & sort'**
  String get filterSheetTitle;

  /// No description provided for @filterReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get filterReset;

  /// No description provided for @filterSourceTitle.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get filterSourceTitle;

  /// No description provided for @filterSortTitle.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get filterSortTitle;

  /// No description provided for @sortByName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get sortByName;

  /// No description provided for @sortByRisk.
  ///
  /// In en, this message translates to:
  /// **'Safest first'**
  String get sortByRisk;

  /// No description provided for @sourceOem.
  ///
  /// In en, this message translates to:
  /// **'Manufacturer'**
  String get sourceOem;

  /// No description provided for @sourceGoogle.
  ///
  /// In en, this message translates to:
  /// **'Google'**
  String get sourceGoogle;

  /// No description provided for @sourceAosp.
  ///
  /// In en, this message translates to:
  /// **'Android (AOSP)'**
  String get sourceAosp;

  /// No description provided for @sourceCarrier.
  ///
  /// In en, this message translates to:
  /// **'Carrier'**
  String get sourceCarrier;

  /// No description provided for @sourceMisc.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get sourceMisc;

  /// No description provided for @sourcePending.
  ///
  /// In en, this message translates to:
  /// **'Unreviewed'**
  String get sourcePending;

  /// No description provided for @selectAllShown.
  ///
  /// In en, this message translates to:
  /// **'Select all shown'**
  String get selectAllShown;

  /// No description provided for @noAppsMatch.
  ///
  /// In en, this message translates to:
  /// **'No apps match your filters'**
  String get noAppsMatch;

  /// No description provided for @scrollToTop.
  ///
  /// In en, this message translates to:
  /// **'Back to top'**
  String get scrollToTop;

  /// No description provided for @updateAvailableContent.
  ///
  /// In en, this message translates to:
  /// **'Would you like to update the app?\n{current} -> {latest}'**
  String updateAvailableContent(String current, String latest);

  /// No description provided for @toolsUsed.
  ///
  /// In en, this message translates to:
  /// **'Tools Used'**
  String get toolsUsed;

  /// No description provided for @noActivePurchaseFound.
  ///
  /// In en, this message translates to:
  /// **'No active purchase found'**
  String get noActivePurchaseFound;

  /// No description provided for @ignoredString.
  ///
  /// In en, this message translates to:
  /// **'Ignore this string!'**
  String get ignoredString;

  /// No description provided for @clearData.
  ///
  /// In en, this message translates to:
  /// **'Clear Data'**
  String get clearData;

  /// No description provided for @closeBtn.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeBtn;

  /// No description provided for @skipBtn.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skipBtn;

  /// No description provided for @interactiveTutorial.
  ///
  /// In en, this message translates to:
  /// **'Interactive Tutorial'**
  String get interactiveTutorial;

  /// No description provided for @coachSearchAppsTitle.
  ///
  /// In en, this message translates to:
  /// **'Search Apps'**
  String get coachSearchAppsTitle;

  /// No description provided for @coachSearchAppsBody.
  ///
  /// In en, this message translates to:
  /// **'Quickly find apps by name or package.'**
  String get coachSearchAppsBody;

  /// No description provided for @coachRestoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get coachRestoreTitle;

  /// No description provided for @coachRestoreBody.
  ///
  /// In en, this message translates to:
  /// **'View and restore your uninstalled apps here.'**
  String get coachRestoreBody;

  /// No description provided for @coachPreviousBtn.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get coachPreviousBtn;

  /// No description provided for @coachNextBtn.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get coachNextBtn;

  /// No description provided for @coachFinishBtn.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get coachFinishBtn;

  /// No description provided for @coachGotItBtn.
  ///
  /// In en, this message translates to:
  /// **'Got it!'**
  String get coachGotItBtn;

  /// No description provided for @paywallLifetimeTitle.
  ///
  /// In en, this message translates to:
  /// **'Lifetime Pro'**
  String get paywallLifetimeTitle;

  /// No description provided for @paywallLifetimeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'One-time payment. Full access forever.'**
  String get paywallLifetimeSubtitle;

  /// No description provided for @paywallForeverBadge.
  ///
  /// In en, this message translates to:
  /// **'FOREVER'**
  String get paywallForeverBadge;

  /// No description provided for @paywallUnlockLifetime.
  ///
  /// In en, this message translates to:
  /// **'Unlock Lifetime Access'**
  String get paywallUnlockLifetime;

  /// No description provided for @paywallSupportTitle.
  ///
  /// In en, this message translates to:
  /// **'Support the Developer'**
  String get paywallSupportTitle;

  /// No description provided for @paywallSupportBody.
  ///
  /// In en, this message translates to:
  /// **'If you love using Debloater, consider supporting future development with a friendly support tip!'**
  String get paywallSupportBody;

  /// No description provided for @paywallMonthlyTip.
  ///
  /// In en, this message translates to:
  /// **'Monthly Tip'**
  String get paywallMonthlyTip;

  /// No description provided for @paywallSixMonthTip.
  ///
  /// In en, this message translates to:
  /// **'6-Month Tip'**
  String get paywallSixMonthTip;

  /// No description provided for @paywallAnnualTip.
  ///
  /// In en, this message translates to:
  /// **'Annual Tip'**
  String get paywallAnnualTip;

  /// No description provided for @paywallThanksTitle.
  ///
  /// In en, this message translates to:
  /// **'Thank You!'**
  String get paywallThanksTitle;

  /// No description provided for @paywallThanksBody.
  ///
  /// In en, this message translates to:
  /// **'Your generous support helps sustain ongoing development and future updates of Debloater! We truly appreciate you!'**
  String get paywallThanksBody;

  /// No description provided for @paywallYoureWelcome.
  ///
  /// In en, this message translates to:
  /// **'You\'re welcome!'**
  String get paywallYoureWelcome;

  /// No description provided for @manageSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Manage Subscriptions'**
  String get manageSubscriptions;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @notificationUntil.
  ///
  /// In en, this message translates to:
  /// **'Until {date}'**
  String notificationUntil(String date);

  /// No description provided for @notificationCopied.
  ///
  /// In en, this message translates to:
  /// **'Notification copied to clipboard'**
  String get notificationCopied;

  /// No description provided for @notificationCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get notificationCopy;

  /// No description provided for @notificationsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'All caught up!'**
  String get notificationsEmptyTitle;

  /// No description provided for @notificationsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any notifications right now.'**
  String get notificationsEmptyBody;

  /// No description provided for @logsAutoscrollOn.
  ///
  /// In en, this message translates to:
  /// **'Autoscroll on'**
  String get logsAutoscrollOn;

  /// No description provided for @logsAutoscrollOff.
  ///
  /// In en, this message translates to:
  /// **'Autoscroll paused'**
  String get logsAutoscrollOff;

  /// No description provided for @logsCopyTooltip.
  ///
  /// In en, this message translates to:
  /// **'Copy diagnostic report'**
  String get logsCopyTooltip;

  /// No description provided for @logsShareTooltip.
  ///
  /// In en, this message translates to:
  /// **'Share diagnostic report'**
  String get logsShareTooltip;

  /// No description provided for @logsClearTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear logs'**
  String get logsClearTooltip;

  /// No description provided for @logsCopied.
  ///
  /// In en, this message translates to:
  /// **'Diagnostic report copied to clipboard'**
  String get logsCopied;

  /// No description provided for @logsClearTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear logs?'**
  String get logsClearTitle;

  /// No description provided for @logsClearBody.
  ///
  /// In en, this message translates to:
  /// **'This removes all in-memory logs. It can\'t be undone.'**
  String get logsClearBody;

  /// No description provided for @logsClearConfirm.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get logsClearConfirm;

  /// No description provided for @logsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search logs, tags, errors...'**
  String get logsSearchHint;

  /// No description provided for @logsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No logs found'**
  String get logsEmptyTitle;

  /// No description provided for @logsEmptyFiltered.
  ///
  /// In en, this message translates to:
  /// **'Try adjusting your search or level filter'**
  String get logsEmptyFiltered;

  /// No description provided for @logsEmptyIdle.
  ///
  /// In en, this message translates to:
  /// **'Logs appear here as the app does things'**
  String get logsEmptyIdle;

  /// No description provided for @appDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'App information'**
  String get appDetailsTitle;

  /// No description provided for @appDetailsVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get appDetailsVersion;

  /// No description provided for @appDetailsStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get appDetailsStatus;

  /// No description provided for @appDetailsEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get appDetailsEnabled;

  /// No description provided for @appDetailsDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get appDetailsDisabled;

  /// No description provided for @appDetailsRisk.
  ///
  /// In en, this message translates to:
  /// **'UAD category'**
  String get appDetailsRisk;

  /// No description provided for @appDetailsInstalled.
  ///
  /// In en, this message translates to:
  /// **'Installed'**
  String get appDetailsInstalled;

  /// No description provided for @appDetailsUpdated.
  ///
  /// In en, this message translates to:
  /// **'Updated'**
  String get appDetailsUpdated;

  /// No description provided for @appDetailsApkPath.
  ///
  /// In en, this message translates to:
  /// **'APK path'**
  String get appDetailsApkPath;

  /// No description provided for @appDetailsDataDir.
  ///
  /// In en, this message translates to:
  /// **'Data directory'**
  String get appDetailsDataDir;

  /// No description provided for @appDetailsNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Not available'**
  String get appDetailsNotAvailable;

  /// No description provided for @appDetailsOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'App info'**
  String get appDetailsOpenSettings;

  /// No description provided for @appDetailsLaunch.
  ///
  /// In en, this message translates to:
  /// **'Launch app'**
  String get appDetailsLaunch;

  /// No description provided for @appDetailsCantLaunch.
  ///
  /// In en, this message translates to:
  /// **'This app can\'t be launched'**
  String get appDetailsCantLaunch;

  /// No description provided for @appDetailsTooltip.
  ///
  /// In en, this message translates to:
  /// **'App details'**
  String get appDetailsTooltip;

  /// No description provided for @appDetailsRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove…'**
  String get appDetailsRemove;

  /// No description provided for @appDetailsEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get appDetailsEnable;

  /// No description provided for @appDetailsClearData.
  ///
  /// In en, this message translates to:
  /// **'Clear data'**
  String get appDetailsClearData;

  /// No description provided for @appDetailsClearConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear app data?'**
  String get appDetailsClearConfirmTitle;

  /// No description provided for @appDetailsClearConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This erases the settings and stored data of {app}. The app itself stays installed.'**
  String appDetailsClearConfirmBody(String app);

  /// No description provided for @appDetailsClearDone.
  ///
  /// In en, this message translates to:
  /// **'Data cleared for {app}'**
  String appDetailsClearDone(String app);

  /// No description provided for @appDetailsClearFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t clear data for {app}'**
  String appDetailsClearFailed(String app);

  /// No description provided for @tutorialStepTitle1.
  ///
  /// In en, this message translates to:
  /// **'Select apps'**
  String get tutorialStepTitle1;

  /// No description provided for @tutorialStepTitle2.
  ///
  /// In en, this message translates to:
  /// **'Check the risk'**
  String get tutorialStepTitle2;

  /// No description provided for @tutorialStepTitle3.
  ///
  /// In en, this message translates to:
  /// **'Choose how to remove'**
  String get tutorialStepTitle3;

  /// No description provided for @tutorialStepTitle4.
  ///
  /// In en, this message translates to:
  /// **'Undo & restore'**
  String get tutorialStepTitle4;

  /// No description provided for @tourSelectBody.
  ///
  /// In en, this message translates to:
  /// **'Tap an app to select it (long-press works too). Tap the ⓘ icon on a row for its details.'**
  String get tourSelectBody;

  /// No description provided for @tourReviewBody.
  ///
  /// In en, this message translates to:
  /// **'Nothing is removed yet. Review your selection here, pick how to remove the apps, and undo if you change your mind.'**
  String get tourReviewBody;

  /// No description provided for @cantUninstallBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Manufacturer-Protected Apps'**
  String get cantUninstallBannerTitle;

  /// No description provided for @cantUninstallBannerMessage.
  ///
  /// In en, this message translates to:
  /// **'Your device manufacturer (e.g. Vivo, iQOO, Samsung, OPPO) strictly locks these packages in the system firmware. Android denies uninstallation with user-restriction errors (DELETE_FAILED_USER_RESTRICTED). They cannot be deleted or disabled via Shizuku or ADB without root access.'**
  String get cantUninstallBannerMessage;

  /// No description provided for @cantUninstallDetailWarning.
  ///
  /// In en, this message translates to:
  /// **'Protected by device manufacturer. Cannot be uninstalled without root access.'**
  String get cantUninstallDetailWarning;

  /// No description provided for @noCantUninstallAppsFound.
  ///
  /// In en, this message translates to:
  /// **'No manufacturer-restricted apps detected on this device.'**
  String get noCantUninstallAppsFound;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'de',
        'en',
        'es',
        'fr',
        'hi',
        'ja',
        'pt',
        'ru',
        'ta',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'ja':
      return AppLocalizationsJa();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'ta':
      return AppLocalizationsTa();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
