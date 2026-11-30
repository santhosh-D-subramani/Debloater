// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Debloater';

  @override
  String get devName => 'Сантош Субрамани';

  @override
  String get ok => 'Хорошо';

  @override
  String get cancel => 'Отмена';

  @override
  String get processing => 'Обработка';

  @override
  String get delete => 'Удалить';

  @override
  String get run => 'Бегать';

  @override
  String get continueAction => 'Продолжать';

  @override
  String get restore => 'Восстановить';

  @override
  String get disable => 'Запрещать';

  @override
  String get keepDataUninstall => 'Удалить, сохранив данные';

  @override
  String get uninstall => 'Удалить';

  @override
  String get monthly => 'ежемесячно';

  @override
  String get subscriptions => 'Подписки';

  @override
  String get yearly => 'ежегодно';

  @override
  String get year => 'год';

  @override
  String get months => 'месяцев';

  @override
  String get month => 'месяц';

  @override
  String get termsAndConditions => 'Условия и положения';

  @override
  String get privacyPolicy => 'политика конфиденциальности';

  @override
  String get adBlockTitle => 'Обнаружен блокировщик рекламы';

  @override
  String get adBlockContentTitle => 'Пожалуйста, отключите AdBlocker.';

  @override
  String get adBlockContentSubtitle =>
      'Проверьте, есть ли у вас DNS-блокировщики рекламы в настройках системы -> Сеть и Интернет -> Частные DNS\nУдалите, если найдете что-либо, связанное с блокировкой рекламы';

  @override
  String get premiumUserDialog => 'Вы уже являетесь премиум-пользователем!';

  @override
  String get proTitle => 'Профи';

  @override
  String get benefitOne => 'Никакой рекламы во всем приложении';

  @override
  String get benefitTwo => 'Это очень поддерживает развитие.';

  @override
  String get footerText =>
      'Покупка будет применена к вашей учетной записи после подтверждения выбранной суммы. Подписки будут автоматически продлеваться, если не будут отменены в течение 24 часов после окончания текущего периода. Вы можете отменить подписку в любое время, используя настройки вашей учетной записи.';

  @override
  String get restorePurchases => 'Восстановить покупки';

  @override
  String get firstSubscriptionOne => '1';

  @override
  String get firstSubscriptionYear => 'Год';

  @override
  String get secondSubscriptionOne => '6';

  @override
  String get secondSubscriptionYear => 'месяцев';

  @override
  String get thirdSubscriptionOne => '1';

  @override
  String get thirdSubscriptionYear => 'месяц';

  @override
  String get purchaseTitle => 'Покупка завершена?';

  @override
  String get purchaseSubtitle =>
      'Если покупка завершена, нажмите «ОК», чтобы перезапустить приложение, ОТМЕНИТЬ, если не купили';

  @override
  String get shizukuNotRunningWarning =>
      'Shizuku не работает, запустите его с помощью беспроводной отладки';

  @override
  String get shizukuPermissionNotGrantedWarning =>
      'Разрешение Сидзуку не предоставлено';

  @override
  String get grantShizukuPermissionButton => 'Предоставить разрешение';

  @override
  String get shizukuNotInstalledGuide => 'Пошаговое руководство';

  @override
  String get openShizukuButton => 'Открыть Сидзуку';

  @override
  String get shizukuNotInstalledWarning =>
      'Вы не сможете удалить системные приложения без этого приложения.';

  @override
  String get installShizukuLaterButton => 'установить позже';

  @override
  String get shizukuRequiredSheetTitle => 'Shizuku Needed';

  @override
  String get shizukuRequiredSheetSubtitle =>
      'This action needs Shizuku to run. Set it up, then try again.';

  @override
  String get installShizukuButton => 'Install Shizuku';

  @override
  String get uninstallBloatwareMessage =>
      'Удалите вредоносное ПО с вашего устройства';

  @override
  String get removeBloatwaresTitle => 'Удалить вредоносные программы';

  @override
  String get removeBloatwaresSubtitle =>
      'Удалите ненужное ПО и нежелательные приложения с помощью работающего обходного решения.';

  @override
  String get noComputerNeededTitle => 'Компьютер не нужен';

  @override
  String get noComputerNeededSubtitle =>
      'Все операции выполняются непосредственно на вашем телефоне. Если у вас Android 11+.';

  @override
  String get noRootRequiredTitle => 'Не требуется рут';

  @override
  String get noRootRequiredSubtitle =>
      'Безопасно и просто в использовании без рутирования устройства';

  @override
  String get trustedHelperAppTitle => 'Приложение Trusted Helper';

  @override
  String get trustedHelperAppSubtitle =>
      'Использует Shizuku, надежное приложение-помощник из Google Play.';

  @override
  String get getStartedButton => 'Начать';

  @override
  String get whyShizukuWorksTitle => 'Почему Сидзуку работает';

  @override
  String get safeWorkaroundTitle => 'Безопасный обходной путь';

  @override
  String get safeWorkaroundSubtitle =>
      'Shizuku позволяет нам удалять ненужное ПО без рискованного получения прав root.';

  @override
  String get fullControlTitle => 'Полный контроль';

  @override
  String get fullControlSubtitle =>
      'Вы полностью контролируете разрешения и можете отозвать их в любое время.';

  @override
  String get openSourceTitle => 'Открытый исходный код';

  @override
  String get openSourceSubtitle =>
      'Shizuku имеет открытый исходный код и пользуется доверием сообщества.';

  @override
  String get understoodLetsGoButton => 'Понял, поехали.';

  @override
  String get warningTitle => 'Предупреждение';

  @override
  String get warningSubtitle =>
      'Важные советы перед управлением системными приложениями';

  @override
  String get warningFirstItemTitle =>
      'ВКЛЮЧИТЕ мобильные данные, Bluetooth, точку доступа, местоположение ПЕРЕД УДАЛЕНИЕМ ЛЮБЫХ СИСТЕМНЫХ ПРИЛОЖЕНИЙ';

  @override
  String get warningFirstItemSubtitle =>
      'некоторые приложения, которые вы удаляете, не являясь рекомендуемыми, могут привести к сбоям в работе системных функций';

  @override
  String get warningSecondItemTitle =>
      'РЕЗЕРВНОЕ КОПИРОВАНИЕ данных приложений перед их удалением';

  @override
  String get warningSecondItemSubtitle =>
      'Создавайте резервные копии важных данных из приложений перед их удалением.';

  @override
  String get warningThirdItemTitle =>
      'Не нужно удалять все системные приложения, братан.';

  @override
  String get warningThirdItemSubtitle =>
      'На вашем устройстве может быть много системных приложений, но удаление всех из них не приведет к повышению производительности.';

  @override
  String get warningUadOverridesTitle =>
      'Открытый исходный код и онлайн-правила';

  @override
  String get warningUadOverridesSubtitle =>
      'Мы используем базу Universal Android Debloater (UAD) с открытым исходным кодом и оперативно обновляем правила безопасности при обнаружении любых проблем.';

  @override
  String get warningFooterItemTitle =>
      'Я не несу ответственности за потерю ваших данных/вы сломаете свою ОС, удалив какие-либо важные системные приложения.';

  @override
  String get warningFooterItemSubtitle =>
      'Не пугайтесь, просто будьте осторожны!!';

  @override
  String get warningGotItButton => 'Понятно';

  @override
  String get warningBadgeMobileData => 'Мобильные данные';

  @override
  String get warningBadgeWifi => 'Wi-Fi';

  @override
  String get warningBadgeBluetooth => 'Bluetooth';

  @override
  String get warningBadgeHotspot => 'Точка доступа';

  @override
  String get warningBadgeLocation => 'Местоположение';

  @override
  String get warningBadgeChats => 'Чаты';

  @override
  String get warningBadgePhotos => 'Медиа и файлы';

  @override
  String get warningBadgeAccounts => 'Аккаунты';

  @override
  String get warningBadgeOpenSource => 'Open-Source UAD';

  @override
  String get warningBadgeLiveOverrides => 'Онлайн-правила';

  @override
  String get warningBadgeRecommended => 'Сначала рекомендуемые';

  @override
  String get warningScrollHint => 'Прокрутите вниз для просмотра всех советов';

  @override
  String get warningDontShowAgainTitle =>
      'Не показывать это предупреждение при запуске';

  @override
  String get warningDontShowAgainSubtitle =>
      'Вы всегда можете просмотреть эти советы в Настройки > Советы по безопасности';

  @override
  String get nonRecommendedWarningTitle =>
      'Внимание: Выбраны нерекомендуемые приложения';

  @override
  String nonRecommendedWarningMixedMessage(int count) {
    return 'Вы выбрали $count прил. вне рекомендуемой категории.';
  }

  @override
  String nonRecommendedWarningOnlyMessage(int count) {
    return 'Все выбранные $count прил. находятся вне рекомендуемой категории.';
  }

  @override
  String get nonRecommendedWarningRiskBody =>
      'Изменение или удаление пакетов вне рекомендуемого списка сопряжено с высоким риском и может привести к бесконечной перезагрузке (bootloop) или сбоям системы. Продолжение выполняется исключительно под вашу ответственность.';

  @override
  String get nonRecommendedWarningCancel => 'Отмена и проверка';

  @override
  String get nonRecommendedWarningProceed => 'Я понимаю риск, продолжить';

  @override
  String get nonRecommendedDontShowAgainTitle =>
      'Больше не предупреждать о рискованных приложениях';

  @override
  String get nonRecommendedDontShowAgainSubtitle =>
      'Вы можете снова включить эту защиту в любое время в Настройках';

  @override
  String get warnOnNonRecommendedTitle =>
      'Предупреждать о нерекомендуемых приложениях';

  @override
  String get warnOnNonRecommendedSubtitle =>
      'Показывать 5-секундный таймер при выборе приложений вне списка рекомендуемых';

  @override
  String get resetWarningsTitle => 'Сбросить предупреждения безопасности';

  @override
  String get resetWarningsDone => 'Предупреждения безопасности снова включены';

  @override
  String get homeScreenTitle => 'Приложения';

  @override
  String homeScreenAppsWithUninstalled(int appsCount, int uninstalledCount) {
    return '$appsCount + $uninstalledCount uninstalled apps';
  }

  @override
  String get homeScreenRecommendedTitle => 'Рекомендовано';

  @override
  String get homeScreenAdvancedTitle => 'Передовой';

  @override
  String get homeScreenExpertTitle => 'Эксперт';

  @override
  String get homeScreenUnsafeTitle => 'Небезопасно';

  @override
  String get homeScreenWontUninstallTitle => 'Не удаляется';

  @override
  String get homeScreenUnknownTitle => 'Неизвестный';

  @override
  String get homeScreenSelected => 'выбрано';

  @override
  String get homeScreenAnalyseAction => 'Analyse & Remove';

  @override
  String homeScreenRecommendedCount(int count) {
    return '$count safe to remove';
  }

  @override
  String get analyseTitle => 'Анализировать';

  @override
  String get analyseStillInDeviceTitle => 'Все еще в устройстве';

  @override
  String get analyseSelectPrefixHint => 'Выберите префикс';

  @override
  String get analyseUninstalledAppsTitle => 'Восстановить удаленные приложения';

  @override
  String get analyseRestoreAllTitle => 'Восстановить все';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get noAdsBanner => 'Без рекламы';

  @override
  String get noAdsTitle1 => '1 месяц';

  @override
  String get noAdsSubTitle1 =>
      'Вся реклама будет отключена на период подписки.';

  @override
  String get noAdsTitle2 => '1 год';

  @override
  String get noAdsPurchaseButton => 'Покупка';

  @override
  String get aboutSectionTitle => 'О';

  @override
  String get aboutSectionHelpTitle => 'Учебник на YouTube';

  @override
  String get aboutSectionHelpSiteTitle => 'Часто задаваемые вопросы сайт';

  @override
  String get aboutSectionSubmitFeedback => 'Отправить отзыв';

  @override
  String get aboutSectionGithubRepository => 'Репозиторий Github';

  @override
  String get aboutSectionDiscord => 'Раздор';

  @override
  String get aboutSectionNotice =>
      'Если в приложении возникнут какие-либо проблемы, сообщите об этом через репозиторий Github или службу поддержки Discord. При сообщении о проблеме обязательно предоставьте логи и, при желании, скриншоты.';

  @override
  String get generalSectionTitle => 'Общий';

  @override
  String get generalSectionDisplay => 'Отображать';

  @override
  String get generalSectionAppIcon => 'Значок приложения';

  @override
  String get generalSectionLanguage => 'Язык';

  @override
  String aboutPageVersion(String version) {
    return 'версия $version';
  }

  @override
  String get aboutPageDevelopersTitle => 'Разработчики';

  @override
  String get aboutPageSponsorsTitle => 'Спонсоры';

  @override
  String get changelogTitle => 'Журнал изменений';

  @override
  String get displayTitle => 'Отображать';

  @override
  String get displayAppearance => 'Появление';

  @override
  String get displayPureDarkMode => 'Чистый темный режим';

  @override
  String get displaySystemMode => 'Система';

  @override
  String get displayLightMode => 'Свет';

  @override
  String get displayDarkMode => 'Темный';

  @override
  String get donateSectionTitle => 'Пожертвования';

  @override
  String get donateSectionFirstItemTitle => 'Покажите свою поддержку';

  @override
  String get donateSectionSecondItemTitle => 'Имя в панели спонсоров';

  @override
  String get donateSectionFirstItemSubTitle =>
      'Покажите свою поддержку, сделав пожертвование! Если вы не можете сделать пожертвование, поделитесь моим приложением со своими друзьями 😊';

  @override
  String get donateSectionSecondItemSubTitle =>
      'Ваше имя будет отображаться на странице «О нас» как спонсор';

  @override
  String get donateButton => 'Пожертвовать';

  @override
  String logSectionTitle(int count) {
    return 'Журналы:$count';
  }

  @override
  String get viewLogsTitle => 'Просмотр журналов';

  @override
  String get languageTitle => 'Языки';

  @override
  String get appIconTitle => 'Изменить значок приложения';

  @override
  String get appIconNotSupported =>
      'Изменение значка не поддерживается на этом устройстве.';

  @override
  String get historyTitle => 'История';

  @override
  String get noHistoryAvailable => 'История отсутствует';

  @override
  String get clearAllHistoryTitle => 'Удалить всю историю';

  @override
  String get clearAllHistoryContent =>
      'Вы уверены, что хотите удалить всю историю?';

  @override
  String get historyReadyToRemove => 'Готово к удалению';

  @override
  String get historyDeprecationNoticeTitle => 'Notice';

  @override
  String get historyDeprecationNoticeMessage =>
      'This section might be removed soon as you can now view and restore uninstalled apps directly using the \"Uninstalled\" filter on the Home screen.';

  @override
  String get historyDeprecationNoticeAction => 'Try Home Filter';

  @override
  String get shizukuNotInstalledSnackBar => 'Сидзуку не установлен';

  @override
  String get shizukuNotRunningToast => 'Шизуку не бежит, открывая Шизуку';

  @override
  String get shizukuPermissionNotGrantedToast =>
      'Разрешение Сидзуку не получено, открытие Сидзуку.';

  @override
  String get finish => 'Заканчивать';

  @override
  String get next => 'Следующий';

  @override
  String get tutorialText1 =>
      '- Нажмите и удерживайте, чтобы выбрать приложения.\n- Вы можете нажать «Удалить» (значок корзины), чтобы удалить их.';

  @override
  String get tutorialText2 =>
      '- Нажмите на стрелку вправо ( → ), чтобы удалить это приложение.\n- Нажмите «Выполнить», чтобы удалить все выбранные приложения.';

  @override
  String get tutorialText3 =>
      '- У вас есть 3 варианта:\n1. Удалить: удаляет приложение\n2. Удалить, сохранив данные: этот вариант удаляет приложение, сохраняя при этом его данные\n3. Отключить: некоторые приложения не удаляются, используйте этот вариант, чтобы отключить их.';

  @override
  String get tutorialText4 =>
      '- Восстановление удаленных приложений:\n- нажмите «Восстановить все», чтобы восстановить все удаленные приложения.\n- нажмите «Восстановить» в отдельном элементе приложения, чтобы восстановить именно это приложение.';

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
  String get home => 'Дом';

  @override
  String get all => 'Все';

  @override
  String get searchApps => 'Поиск приложений';

  @override
  String get error => 'Ошибка';

  @override
  String get unknownError => 'Неизвестная ошибка';

  @override
  String restoringApp(String appName) {
    return 'Восстановление $appName...';
  }

  @override
  String successfullyRestored(String appName) {
    return 'Успешно восстановлено $appName';
  }

  @override
  String failedToRestore(String appName) {
    return 'Не удалось восстановить $appName';
  }

  @override
  String get noUninstalledAppsToRestore =>
      'Нет удаленных приложений для восстановления.';

  @override
  String restoringAppsCount(int count) {
    return 'Восстановление приложения(й) $count...';
  }

  @override
  String restoreComplete(int success, int fail) {
    return 'Восстановление завершено - Успех: $success, Неудача: $fail';
  }

  @override
  String get noUninstalledAppsAvailable =>
      'Нет доступных для удаления приложений.';

  @override
  String get restoreSelected => 'Восстановить выбранные';

  @override
  String get noAppsFoundToUninstall => 'Приложений для удаления не найдено.';

  @override
  String get safelyRestoreDeletedItems =>
      'Безопасное восстановление удаленных элементов';

  @override
  String get noUninstalledAppsFound =>
      'Приложения, удаленные с сайта, не найдены.';

  @override
  String get aboutAndSupport => 'О нас и поддержка';

  @override
  String get rateAndReview => 'Оцените и оставьте отзыв';

  @override
  String get developer => 'Разработчик';

  @override
  String get removeAdsSub => 'Удалите рекламу и поддержите разработку.';

  @override
  String get debugConfig => 'КОНФИГУРАЦИЯ ОТЛАДКИ';

  @override
  String get status => 'Статус';

  @override
  String get statusFree => 'Бесплатно';

  @override
  String get statusPremium => 'Премиум';

  @override
  String get enterDebugUserId => 'Введите идентификатор пользователя отладки';

  @override
  String get logout => 'Выйти';

  @override
  String userId(String id) {
    return 'Идентификатор пользователя: $id';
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
  String get toolsUsed => 'Используемые инструменты';

  @override
  String get noActivePurchaseFound => 'Активных покупок не найдено.';

  @override
  String get ignoredString => 'Ignore this string!';

  @override
  String get clearData => 'Очистить данные';

  @override
  String get closeBtn => 'Закрыть';

  @override
  String get skipBtn => 'Пропустить';

  @override
  String get interactiveTutorial => 'Интерактивное руководство';

  @override
  String get coachSearchAppsTitle => 'Поиск приложений';

  @override
  String get coachSearchAppsBody =>
      'Быстрый поиск приложений по имени или пакету.';

  @override
  String get coachRestoreTitle => 'Восстановить';

  @override
  String get coachRestoreBody =>
      'Просматривайте и восстанавливайте удаленные приложения здесь.';

  @override
  String get coachPreviousBtn => 'Назад';

  @override
  String get coachNextBtn => 'Далее';

  @override
  String get coachFinishBtn => 'Готово';

  @override
  String get coachGotItBtn => 'Понятно!';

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
