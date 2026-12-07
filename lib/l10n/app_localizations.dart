import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';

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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('ar')];

  /// No description provided for @appTitle.
  ///
  /// In ar, this message translates to:
  /// **'تاجرلي'**
  String get appTitle;

  /// No description provided for @appSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'مبيعات ومخزون وحسابات بدون إنترنت'**
  String get appSubtitle;

  /// No description provided for @tabHome.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get tabHome;

  /// No description provided for @tabOperations.
  ///
  /// In ar, this message translates to:
  /// **'العمليات'**
  String get tabOperations;

  /// No description provided for @tabInventory.
  ///
  /// In ar, this message translates to:
  /// **'البضاعة'**
  String get tabInventory;

  /// No description provided for @tabAccounts.
  ///
  /// In ar, this message translates to:
  /// **'الحسابات'**
  String get tabAccounts;

  /// No description provided for @currencyEgp.
  ///
  /// In ar, this message translates to:
  /// **'ج.م'**
  String get currencyEgp;

  /// No description provided for @foundationShellBadge.
  ///
  /// In ar, this message translates to:
  /// **'مرحلة التأسيس التنفيذي — بدون عمليات مالية'**
  String get foundationShellBadge;

  /// No description provided for @homePlaceholderTitle.
  ///
  /// In ar, this message translates to:
  /// **'الشاشة الرئيسية'**
  String get homePlaceholderTitle;

  /// No description provided for @homePlaceholderBody.
  ///
  /// In ar, this message translates to:
  /// **'مساحة عمل التأسيس التنفيذي جاهزة. لا توجد عمليات بيع أو شراء أو تحصيل مفعلة في هذه المرحلة.'**
  String get homePlaceholderBody;

  /// No description provided for @operationsPlaceholderTitle.
  ///
  /// In ar, this message translates to:
  /// **'العمليات'**
  String get operationsPlaceholderTitle;

  /// No description provided for @operationsPlaceholderBody.
  ///
  /// In ar, this message translates to:
  /// **'مكان مخصص مستقبلاً لفواتير البيع والشراء والتحصيل والمرتجعات بعد اعتماد السياسات المحاسبية.'**
  String get operationsPlaceholderBody;

  /// No description provided for @inventoryPlaceholderTitle.
  ///
  /// In ar, this message translates to:
  /// **'البضاعة'**
  String get inventoryPlaceholderTitle;

  /// No description provided for @inventoryPlaceholderBody.
  ///
  /// In ar, this message translates to:
  /// **'مكان مخصص مستقبلاً للأصناف والرصيد والجرد الفعلي بعد اعتماد قواعد التكلفة والعجز.'**
  String get inventoryPlaceholderBody;

  /// No description provided for @accountsPlaceholderTitle.
  ///
  /// In ar, this message translates to:
  /// **'الحسابات'**
  String get accountsPlaceholderTitle;

  /// No description provided for @accountsPlaceholderBody.
  ///
  /// In ar, this message translates to:
  /// **'مكان مخصص مستقبلاً لحسابات العملاء والموردين والخزنة والنسخ الاحتياطي.'**
  String get accountsPlaceholderBody;

  /// No description provided for @openComponentShowcase.
  ///
  /// In ar, this message translates to:
  /// **'معرض المكونات (للتطوير)'**
  String get openComponentShowcase;

  /// No description provided for @openDatabaseProof.
  ///
  /// In ar, this message translates to:
  /// **'اختبار قاعدة البيانات المعزول'**
  String get openDatabaseProof;

  /// No description provided for @openEditorScaffoldPreview.
  ///
  /// In ar, this message translates to:
  /// **'معاينة هيكل المحرر'**
  String get openEditorScaffoldPreview;

  /// No description provided for @showcaseTitle.
  ///
  /// In ar, this message translates to:
  /// **'معرض المكونات — تطوير فقط'**
  String get showcaseTitle;

  /// No description provided for @showcaseNotice.
  ///
  /// In ar, this message translates to:
  /// **'بيانات تجريبية ثابتة للتحقق من التصميم والاتجاه العربي فقط — ليست أرصدة أو فواتير حقيقية.'**
  String get showcaseNotice;

  /// No description provided for @showcaseSectionButtons.
  ///
  /// In ar, this message translates to:
  /// **'الأزرار وحالاتها'**
  String get showcaseSectionButtons;

  /// No description provided for @showcaseSectionInputs.
  ///
  /// In ar, this message translates to:
  /// **'حقول الإدخال والأرقام'**
  String get showcaseSectionInputs;

  /// No description provided for @showcaseSectionCardsStatus.
  ///
  /// In ar, this message translates to:
  /// **'البطاقات والحالات'**
  String get showcaseSectionCardsStatus;

  /// No description provided for @showcaseSectionStates.
  ///
  /// In ar, this message translates to:
  /// **'حالات التحميل والفراغ والخطأ'**
  String get showcaseSectionStates;

  /// No description provided for @showcaseSectionPagedList.
  ///
  /// In ar, this message translates to:
  /// **'قائمة مقسمة (Keyset Paging)'**
  String get showcaseSectionPagedList;

  /// No description provided for @actionPrimaryIdle.
  ///
  /// In ar, this message translates to:
  /// **'حفظ الفاتورة'**
  String get actionPrimaryIdle;

  /// No description provided for @actionPrimaryPending.
  ///
  /// In ar, this message translates to:
  /// **'جاري الحفظ...'**
  String get actionPrimaryPending;

  /// No description provided for @actionPrimaryDisabled.
  ///
  /// In ar, this message translates to:
  /// **'زر معطل'**
  String get actionPrimaryDisabled;

  /// No description provided for @actionSecondary.
  ///
  /// In ar, this message translates to:
  /// **'إضافة صنف'**
  String get actionSecondary;

  /// No description provided for @actionDestructive.
  ///
  /// In ar, this message translates to:
  /// **'عكس المستند'**
  String get actionDestructive;

  /// No description provided for @actionTogglePending.
  ///
  /// In ar, this message translates to:
  /// **'تبديل حالة الانتظار'**
  String get actionTogglePending;

  /// No description provided for @actionShowFeedback.
  ///
  /// In ar, this message translates to:
  /// **'عرض إشعار النجاح'**
  String get actionShowFeedback;

  /// No description provided for @actionShowConfirm.
  ///
  /// In ar, this message translates to:
  /// **'معاينة تأكيد الإجراء'**
  String get actionShowConfirm;

  /// No description provided for @feedbackSavedDemo.
  ///
  /// In ar, this message translates to:
  /// **'تمت المعاينة التجريبية بنجاح — مرجع {reference}'**
  String feedbackSavedDemo(String reference);

  /// No description provided for @confirmReversalTitle.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد عكس المستند'**
  String get confirmReversalTitle;

  /// No description provided for @confirmReversalBody.
  ///
  /// In ar, this message translates to:
  /// **'هذا الإجراء التجريبي يعاين حوار التأكيد للإجراءات الحساسة فقط. لن يتم تعديل أي بيانات حقيقية.'**
  String get confirmReversalBody;

  /// No description provided for @confirmActionLabel.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد'**
  String get confirmActionLabel;

  /// No description provided for @cancelActionLabel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get cancelActionLabel;

  /// No description provided for @labelTextField.
  ///
  /// In ar, this message translates to:
  /// **'اسم العميل أو الملاحظة'**
  String get labelTextField;

  /// No description provided for @hintTextField.
  ///
  /// In ar, this message translates to:
  /// **'اكتب الاسم هنا'**
  String get hintTextField;

  /// No description provided for @labelMoneyInput.
  ///
  /// In ar, this message translates to:
  /// **'المبلغ المستلم'**
  String get labelMoneyInput;

  /// No description provided for @labelQuantityInput.
  ///
  /// In ar, this message translates to:
  /// **'الكمية الفعلية'**
  String get labelQuantityInput;

  /// No description provided for @labelSearchInput.
  ///
  /// In ar, this message translates to:
  /// **'ابحث بالاسم أو الكود'**
  String get labelSearchInput;

  /// No description provided for @hintSearchInput.
  ///
  /// In ar, this message translates to:
  /// **'ابحث هنا...'**
  String get hintSearchInput;

  /// No description provided for @clearSearchTooltip.
  ///
  /// In ar, this message translates to:
  /// **'مسح البحث'**
  String get clearSearchTooltip;

  /// No description provided for @increaseQuantityTooltip.
  ///
  /// In ar, this message translates to:
  /// **'زيادة الكمية'**
  String get increaseQuantityTooltip;

  /// No description provided for @decreaseQuantityTooltip.
  ///
  /// In ar, this message translates to:
  /// **'إنقاص الكمية'**
  String get decreaseQuantityTooltip;

  /// No description provided for @errorInvalidNumber.
  ///
  /// In ar, this message translates to:
  /// **'أدخل رقماً صحيحاً'**
  String get errorInvalidNumber;

  /// No description provided for @errorNegativeNotAllowed.
  ///
  /// In ar, this message translates to:
  /// **'القيمة السالبة غير مسموحة'**
  String get errorNegativeNotAllowed;

  /// No description provided for @errorExceedsMax.
  ///
  /// In ar, this message translates to:
  /// **'القيمة أكبر من الحد المسموح'**
  String get errorExceedsMax;

  /// No description provided for @quickActionNewSale.
  ///
  /// In ar, this message translates to:
  /// **'بيع جديد'**
  String get quickActionNewSale;

  /// No description provided for @quickActionNewPurchase.
  ///
  /// In ar, this message translates to:
  /// **'شراء جديد'**
  String get quickActionNewPurchase;

  /// No description provided for @quickActionCollect.
  ///
  /// In ar, this message translates to:
  /// **'تحصيل فلوس'**
  String get quickActionCollect;

  /// No description provided for @quickActionPaySupplier.
  ///
  /// In ar, this message translates to:
  /// **'دفع للمورد'**
  String get quickActionPaySupplier;

  /// No description provided for @moneyCardCashLabel.
  ///
  /// In ar, this message translates to:
  /// **'الفلوس اللي معاك'**
  String get moneyCardCashLabel;

  /// No description provided for @moneyCardReceivableLabel.
  ///
  /// In ar, this message translates to:
  /// **'ليك عند العملاء'**
  String get moneyCardReceivableLabel;

  /// No description provided for @moneyCardPayableLabel.
  ///
  /// In ar, this message translates to:
  /// **'عليك للمورد'**
  String get moneyCardPayableLabel;

  /// No description provided for @statusDraft.
  ///
  /// In ar, this message translates to:
  /// **'مسودة'**
  String get statusDraft;

  /// No description provided for @statusSaved.
  ///
  /// In ar, this message translates to:
  /// **'محفوظة'**
  String get statusSaved;

  /// No description provided for @statusNeedsReview.
  ///
  /// In ar, this message translates to:
  /// **'يحتاج مراجعة'**
  String get statusNeedsReview;

  /// No description provided for @statusReconciled.
  ///
  /// In ar, this message translates to:
  /// **'تمت التسوية'**
  String get statusReconciled;

  /// No description provided for @statusCancelled.
  ///
  /// In ar, this message translates to:
  /// **'ملغاة'**
  String get statusCancelled;

  /// No description provided for @statusNotCounted.
  ///
  /// In ar, this message translates to:
  /// **'لسه متجردش'**
  String get statusNotCounted;

  /// No description provided for @statusShortage.
  ///
  /// In ar, this message translates to:
  /// **'عجز'**
  String get statusShortage;

  /// No description provided for @statusSurplus.
  ///
  /// In ar, this message translates to:
  /// **'زيادة'**
  String get statusSurplus;

  /// No description provided for @emptyStateTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نتائج مطابقة'**
  String get emptyStateTitle;

  /// No description provided for @emptyStateBody.
  ///
  /// In ar, this message translates to:
  /// **'جرّب تغيير كلمة البحث أو امسح الفلاتر الحالية.'**
  String get emptyStateBody;

  /// No description provided for @emptyStateAction.
  ///
  /// In ar, this message translates to:
  /// **'مسح البحث'**
  String get emptyStateAction;

  /// No description provided for @loadingStateLabel.
  ///
  /// In ar, this message translates to:
  /// **'جاري التحميل...'**
  String get loadingStateLabel;

  /// No description provided for @errorBannerTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعذر إتمام الإجراء'**
  String get errorBannerTitle;

  /// No description provided for @errorBannerBody.
  ///
  /// In ar, this message translates to:
  /// **'بياناتك ما زالت موجودة. تحقق وحاول مرة أخرى.'**
  String get errorBannerBody;

  /// No description provided for @retryAction.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get retryAction;

  /// No description provided for @loadMoreAction.
  ///
  /// In ar, this message translates to:
  /// **'عرض المزيد'**
  String get loadMoreAction;

  /// No description provided for @endOfListLabel.
  ///
  /// In ar, this message translates to:
  /// **'تم عرض كل السجلات'**
  String get endOfListLabel;

  /// No description provided for @editorPreviewTitle.
  ///
  /// In ar, this message translates to:
  /// **'معاينة هيكل المحرر'**
  String get editorPreviewTitle;

  /// No description provided for @editorPreviewBody.
  ///
  /// In ar, this message translates to:
  /// **'يتحقق هذا المسار من الحفظ المثبت فوق لوحة المفاتيح وزر الرجوع في أندرويد دون فقدان المسودة.'**
  String get editorPreviewBody;

  /// No description provided for @editorPreviewSave.
  ///
  /// In ar, this message translates to:
  /// **'حفظ تجريبي'**
  String get editorPreviewSave;

  /// No description provided for @databaseProofTitle.
  ///
  /// In ar, this message translates to:
  /// **'إثبات قاعدة البيانات المعزول'**
  String get databaseProofTitle;

  /// No description provided for @databaseProofSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'بيانات اصطناعية معزولة — لا توجد جداول محاسبية نهائية'**
  String get databaseProofSubtitle;

  /// No description provided for @databaseProofRunChecks.
  ///
  /// In ar, this message translates to:
  /// **'تشغيل فحوصات قاعدة البيانات'**
  String get databaseProofRunChecks;

  /// No description provided for @databaseProofRunning.
  ///
  /// In ar, this message translates to:
  /// **'جاري تشغيل الفحوصات...'**
  String get databaseProofRunning;

  /// No description provided for @databaseStatusReady.
  ///
  /// In ar, this message translates to:
  /// **'قاعدة البيانات جاهزة'**
  String get databaseStatusReady;

  /// No description provided for @databaseStatusError.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تهيئة قاعدة البيانات'**
  String get databaseStatusError;

  /// No description provided for @backButtonTooltip.
  ///
  /// In ar, this message translates to:
  /// **'رجوع'**
  String get backButtonTooltip;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
