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

  /// No description provided for @quickActionShortSale.
  ///
  /// In ar, this message translates to:
  /// **'بيع'**
  String get quickActionShortSale;

  /// No description provided for @quickActionShortPurchase.
  ///
  /// In ar, this message translates to:
  /// **'شراء'**
  String get quickActionShortPurchase;

  /// No description provided for @quickActionShortCollection.
  ///
  /// In ar, this message translates to:
  /// **'تحصيل'**
  String get quickActionShortCollection;

  /// No description provided for @quickActionShortExpense.
  ///
  /// In ar, this message translates to:
  /// **'مصروف'**
  String get quickActionShortExpense;

  /// No description provided for @quickActionShortReturn.
  ///
  /// In ar, this message translates to:
  /// **'مرتجع'**
  String get quickActionShortReturn;

  /// No description provided for @quickActionShortCount.
  ///
  /// In ar, this message translates to:
  /// **'جرد'**
  String get quickActionShortCount;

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

  /// No description provided for @activationTitle.
  ///
  /// In ar, this message translates to:
  /// **'تفعيل تاجرلي'**
  String get activationTitle;

  /// No description provided for @activationSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'التطبيق يعمل بدون إنترنت. انسخ كود الجهاز وأدخل كود التفعيل لتشغيل حساباتك بأمان.'**
  String get activationSubtitle;

  /// No description provided for @activationDeviceCodeLabel.
  ///
  /// In ar, this message translates to:
  /// **'كود الجهاز'**
  String get activationDeviceCodeLabel;

  /// No description provided for @activationCopyCode.
  ///
  /// In ar, this message translates to:
  /// **'نسخ الكود'**
  String get activationCopyCode;

  /// No description provided for @activationCodeCopied.
  ///
  /// In ar, this message translates to:
  /// **'تم نسخ كود الجهاز'**
  String get activationCodeCopied;

  /// No description provided for @activationTokenLabel.
  ///
  /// In ar, this message translates to:
  /// **'كود التفعيل'**
  String get activationTokenLabel;

  /// No description provided for @activationTokenHint.
  ///
  /// In ar, this message translates to:
  /// **'الصق كود التفعيل هنا'**
  String get activationTokenHint;

  /// No description provided for @activationSubmit.
  ///
  /// In ar, this message translates to:
  /// **'تفعيل التطبيق'**
  String get activationSubmit;

  /// No description provided for @activationPending.
  ///
  /// In ar, this message translates to:
  /// **'جاري التفعيل...'**
  String get activationPending;

  /// No description provided for @activationInvalidToken.
  ///
  /// In ar, this message translates to:
  /// **'كود التفعيل غير صحيح أو لا يخص هذا الجهاز.'**
  String get activationInvalidToken;

  /// No description provided for @activationPublicKeyMissing.
  ///
  /// In ar, this message translates to:
  /// **'مفتاح التحقق غير مُعد في هذه النسخة.'**
  String get activationPublicKeyMissing;

  /// No description provided for @activationStorageUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'تعذر الوصول إلى التخزين الآمن على الهاتف.'**
  String get activationStorageUnavailable;

  /// No description provided for @activationRequiredNotice.
  ///
  /// In ar, this message translates to:
  /// **'التطبيق غير مفعل بعد. أدخل كود التفعيل للمتابعة.'**
  String get activationRequiredNotice;

  /// No description provided for @dashboardCashOnHand.
  ///
  /// In ar, this message translates to:
  /// **'الفلوس اللي معاك'**
  String get dashboardCashOnHand;

  /// No description provided for @dashboardSalesMonth.
  ///
  /// In ar, this message translates to:
  /// **'صافي المبيعات'**
  String get dashboardSalesMonth;

  /// No description provided for @dashboardCollections.
  ///
  /// In ar, this message translates to:
  /// **'التحصيلات'**
  String get dashboardCollections;

  /// No description provided for @dashboardNetProfit.
  ///
  /// In ar, this message translates to:
  /// **'صافي الربح'**
  String get dashboardNetProfit;

  /// No description provided for @dashboardCustomersDue.
  ///
  /// In ar, this message translates to:
  /// **'ليك عند العملاء'**
  String get dashboardCustomersDue;

  /// No description provided for @dashboardSuppliersOwed.
  ///
  /// In ar, this message translates to:
  /// **'عليك للموردين'**
  String get dashboardSuppliersOwed;

  /// No description provided for @dashboardInventoryValue.
  ///
  /// In ar, this message translates to:
  /// **'قيمة البضاعة'**
  String get dashboardInventoryValue;

  /// No description provided for @dashboardQuickActions.
  ///
  /// In ar, this message translates to:
  /// **'إجراءات سريعة'**
  String get dashboardQuickActions;

  /// No description provided for @dashboardAddCashFunding.
  ///
  /// In ar, this message translates to:
  /// **'إضافة رصيد للخزنة'**
  String get dashboardAddCashFunding;

  /// No description provided for @dashboardViewPurchases.
  ///
  /// In ar, this message translates to:
  /// **'سجل المشتريات'**
  String get dashboardViewPurchases;

  /// No description provided for @dashboardProductsManage.
  ///
  /// In ar, this message translates to:
  /// **'الأصناف والأسعار'**
  String get dashboardProductsManage;

  /// No description provided for @dashboardComingSoonBadge.
  ///
  /// In ar, this message translates to:
  /// **'قريباً'**
  String get dashboardComingSoonBadge;

  /// No description provided for @dashboardUnavailableNote.
  ///
  /// In ar, this message translates to:
  /// **'بعض العمليات ستظهر هنا بعد تسجيل أول حركة.'**
  String get dashboardUnavailableNote;

  /// No description provided for @dashboardReports.
  ///
  /// In ar, this message translates to:
  /// **'التقارير'**
  String get dashboardReports;

  /// No description provided for @dashboardSettings.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get dashboardSettings;

  /// No description provided for @dashboardToday.
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get dashboardToday;

  /// No description provided for @dashboardLastCount.
  ///
  /// In ar, this message translates to:
  /// **'آخر جرد'**
  String get dashboardLastCount;

  /// No description provided for @dashboardCountUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'لسه مفيش جرد محفوظ'**
  String get dashboardCountUnavailable;

  /// No description provided for @dashboardCountConfirmed.
  ///
  /// In ar, this message translates to:
  /// **'تم تأكيد الجرد'**
  String get dashboardCountConfirmed;

  /// No description provided for @dashboardCountReview.
  ///
  /// In ar, this message translates to:
  /// **'الجرد محتاج مراجعة'**
  String get dashboardCountReview;

  /// No description provided for @dashboardCountVariance.
  ///
  /// In ar, this message translates to:
  /// **'الفرق: {amount}'**
  String dashboardCountVariance(Object amount);

  /// No description provided for @dashboardCountAction.
  ///
  /// In ar, this message translates to:
  /// **'جرد الفلوس'**
  String get dashboardCountAction;

  /// No description provided for @dashboardRecentActivity.
  ///
  /// In ar, this message translates to:
  /// **'آخر العمليات'**
  String get dashboardRecentActivity;

  /// No description provided for @dashboardViewStock.
  ///
  /// In ar, this message translates to:
  /// **'بضاعة العربية'**
  String get dashboardViewStock;

  /// No description provided for @dashboardViewAll.
  ///
  /// In ar, this message translates to:
  /// **'عرض الكل'**
  String get dashboardViewAll;

  /// No description provided for @dashboardDocumentPurchase.
  ///
  /// In ar, this message translates to:
  /// **'شراء'**
  String get dashboardDocumentPurchase;

  /// No description provided for @dashboardDocumentSale.
  ///
  /// In ar, this message translates to:
  /// **'بيع'**
  String get dashboardDocumentSale;

  /// No description provided for @dashboardDocumentCollection.
  ///
  /// In ar, this message translates to:
  /// **'تحصيل'**
  String get dashboardDocumentCollection;

  /// No description provided for @dashboardDocumentExpense.
  ///
  /// In ar, this message translates to:
  /// **'مصروف'**
  String get dashboardDocumentExpense;

  /// No description provided for @dashboardDocumentPurchaseReturn.
  ///
  /// In ar, this message translates to:
  /// **'مرتجع شراء'**
  String get dashboardDocumentPurchaseReturn;

  /// No description provided for @dashboardDocumentSaleReturn.
  ///
  /// In ar, this message translates to:
  /// **'مرتجع بيع'**
  String get dashboardDocumentSaleReturn;

  /// No description provided for @dashboardDocumentUnknown.
  ///
  /// In ar, this message translates to:
  /// **'عملية'**
  String get dashboardDocumentUnknown;

  /// No description provided for @dashboardExpenseAndSupply.
  ///
  /// In ar, this message translates to:
  /// **'مصروف / توريد'**
  String get dashboardExpenseAndSupply;

  /// No description provided for @dashboardReturnToSupplier.
  ///
  /// In ar, this message translates to:
  /// **'مرتجع للمورد'**
  String get dashboardReturnToSupplier;

  /// No description provided for @dashboardVehicleCount.
  ///
  /// In ar, this message translates to:
  /// **'جرد العربية'**
  String get dashboardVehicleCount;

  /// No description provided for @dashboardSaleSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'فاتورة بيع'**
  String get dashboardSaleSubtitle;

  /// No description provided for @dashboardPurchaseSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'من المورد'**
  String get dashboardPurchaseSubtitle;

  /// No description provided for @dashboardCollectionSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'من عميل'**
  String get dashboardCollectionSubtitle;

  /// No description provided for @dashboardExpenseSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'مصروف أو توريد'**
  String get dashboardExpenseSubtitle;

  /// No description provided for @dashboardReturnSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'بضاعة راجعة'**
  String get dashboardReturnSubtitle;

  /// No description provided for @dashboardCountSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'بضاعة وفلوس'**
  String get dashboardCountSubtitle;

  /// No description provided for @chooseAction.
  ///
  /// In ar, this message translates to:
  /// **'اختيار'**
  String get chooseAction;

  /// No description provided for @changeAction.
  ///
  /// In ar, this message translates to:
  /// **'تغيير'**
  String get changeAction;

  /// No description provided for @quickMoneyResultingBalance.
  ///
  /// In ar, this message translates to:
  /// **'الرصيد بعد العملية'**
  String get quickMoneyResultingBalance;

  /// No description provided for @quickMoneySavedLabel.
  ///
  /// In ar, this message translates to:
  /// **'المبلغ'**
  String get quickMoneySavedLabel;

  /// No description provided for @collectionTitle.
  ///
  /// In ar, this message translates to:
  /// **'تحصيل فلوس'**
  String get collectionTitle;

  /// No description provided for @collectionSelectCustomer.
  ///
  /// In ar, this message translates to:
  /// **'اختار العميل'**
  String get collectionSelectCustomer;

  /// No description provided for @collectionCurrentBalance.
  ///
  /// In ar, this message translates to:
  /// **'عليه دلوقتي'**
  String get collectionCurrentBalance;

  /// No description provided for @collectionAmount.
  ///
  /// In ar, this message translates to:
  /// **'المبلغ اللي اتدفع'**
  String get collectionAmount;

  /// No description provided for @collectionSaveAction.
  ///
  /// In ar, this message translates to:
  /// **'حفظ التحصيل'**
  String get collectionSaveAction;

  /// No description provided for @collectionSavedSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ التحصيل رقم {docId}'**
  String collectionSavedSuccess(Object docId);

  /// No description provided for @supplierPaymentTitle.
  ///
  /// In ar, this message translates to:
  /// **'دفع للمورد'**
  String get supplierPaymentTitle;

  /// No description provided for @supplierPaymentSelectSupplier.
  ///
  /// In ar, this message translates to:
  /// **'اختار المورد'**
  String get supplierPaymentSelectSupplier;

  /// No description provided for @supplierPaymentCurrentBalance.
  ///
  /// In ar, this message translates to:
  /// **'عليك للمورد دلوقتي'**
  String get supplierPaymentCurrentBalance;

  /// No description provided for @supplierPaymentAmount.
  ///
  /// In ar, this message translates to:
  /// **'المبلغ المدفوع'**
  String get supplierPaymentAmount;

  /// No description provided for @supplierPaymentSaveAction.
  ///
  /// In ar, this message translates to:
  /// **'حفظ الدفع'**
  String get supplierPaymentSaveAction;

  /// No description provided for @supplierPaymentSavedSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ دفع المورد رقم {docId}'**
  String supplierPaymentSavedSuccess(Object docId);

  /// No description provided for @accountsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الحسابات'**
  String get accountsTitle;

  /// No description provided for @accountsCustomers.
  ///
  /// In ar, this message translates to:
  /// **'العملاء'**
  String get accountsCustomers;

  /// No description provided for @accountsSuppliers.
  ///
  /// In ar, this message translates to:
  /// **'الموردين'**
  String get accountsSuppliers;

  /// No description provided for @accountsSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث باسم العميل أو المورد...'**
  String get accountsSearchHint;

  /// No description provided for @accountsEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'مفيش حسابات مطابقة'**
  String get accountsEmptyTitle;

  /// No description provided for @accountsEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'أضف عميل أو مورد من خلال العملية المناسبة.'**
  String get accountsEmptyBody;

  /// No description provided for @accountsCustomerBalance.
  ///
  /// In ar, this message translates to:
  /// **'عليه عندك'**
  String get accountsCustomerBalance;

  /// No description provided for @accountsSupplierBalance.
  ///
  /// In ar, this message translates to:
  /// **'عليك للمورد'**
  String get accountsSupplierBalance;

  /// No description provided for @accountsNoBalance.
  ///
  /// In ar, this message translates to:
  /// **'مفيش رصيد مستحق'**
  String get accountsNoBalance;

  /// No description provided for @accountsBalanceAll.
  ///
  /// In ar, this message translates to:
  /// **'كل الأرصدة'**
  String get accountsBalanceAll;

  /// No description provided for @accountsBalanceOutstanding.
  ///
  /// In ar, this message translates to:
  /// **'عليه رصيد'**
  String get accountsBalanceOutstanding;

  /// No description provided for @accountsBalanceZero.
  ///
  /// In ar, this message translates to:
  /// **'من غير رصيد'**
  String get accountsBalanceZero;

  /// No description provided for @accountsAddCustomer.
  ///
  /// In ar, this message translates to:
  /// **'عميل جديد'**
  String get accountsAddCustomer;

  /// No description provided for @accountsAddSupplier.
  ///
  /// In ar, this message translates to:
  /// **'مورد جديد'**
  String get accountsAddSupplier;

  /// No description provided for @accountsEditAction.
  ///
  /// In ar, this message translates to:
  /// **'تعديل البيانات'**
  String get accountsEditAction;

  /// No description provided for @accountsPhoneLabel.
  ///
  /// In ar, this message translates to:
  /// **'رقم التليفون (اختياري)'**
  String get accountsPhoneLabel;

  /// No description provided for @accountsAddressLabel.
  ///
  /// In ar, this message translates to:
  /// **'العنوان (اختياري)'**
  String get accountsAddressLabel;

  /// No description provided for @accountsCodeLabel.
  ///
  /// In ar, this message translates to:
  /// **'الكود'**
  String get accountsCodeLabel;

  /// No description provided for @accountsSaveCustomer.
  ///
  /// In ar, this message translates to:
  /// **'حفظ العميل'**
  String get accountsSaveCustomer;

  /// No description provided for @accountsSaveSupplier.
  ///
  /// In ar, this message translates to:
  /// **'حفظ المورد'**
  String get accountsSaveSupplier;

  /// No description provided for @accountsEditTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعديل بيانات الحساب'**
  String get accountsEditTitle;

  /// No description provided for @accountsCreateTitle.
  ///
  /// In ar, this message translates to:
  /// **'إضافة حساب جديد'**
  String get accountsCreateTitle;

  /// No description provided for @accountsActiveLabel.
  ///
  /// In ar, this message translates to:
  /// **'الحساب نشط'**
  String get accountsActiveLabel;

  /// No description provided for @accountsAddressMissing.
  ///
  /// In ar, this message translates to:
  /// **'من غير عنوان مسجل'**
  String get accountsAddressMissing;

  /// No description provided for @accountsHistoryTitle.
  ///
  /// In ar, this message translates to:
  /// **'آخر الحركات'**
  String get accountsHistoryTitle;

  /// No description provided for @accountsHistoryHint.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل كشف الحساب والعمليات هتظهر هنا مع اختيار الفترة.'**
  String get accountsHistoryHint;

  /// No description provided for @operationsTitle.
  ///
  /// In ar, this message translates to:
  /// **'كل العمليات'**
  String get operationsTitle;

  /// No description provided for @operationsAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get operationsAll;

  /// No description provided for @refreshAction.
  ///
  /// In ar, this message translates to:
  /// **'تحديث'**
  String get refreshAction;

  /// No description provided for @operationsEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'مفيش عمليات لسه'**
  String get operationsEmptyTitle;

  /// No description provided for @operationsEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'أي بيع أو شراء أو تحصيل هتلاقيه هنا.'**
  String get operationsEmptyBody;

  /// No description provided for @operationsSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث برقم الفاتورة أو اسم العميل أو المورد...'**
  String get operationsSearchHint;

  /// No description provided for @operationsToday.
  ///
  /// In ar, this message translates to:
  /// **'النهارده'**
  String get operationsToday;

  /// No description provided for @operationsYesterday.
  ///
  /// In ar, this message translates to:
  /// **'امبارح'**
  String get operationsYesterday;

  /// No description provided for @operationsWeek.
  ///
  /// In ar, this message translates to:
  /// **'الأسبوع'**
  String get operationsWeek;

  /// No description provided for @operationsMonth.
  ///
  /// In ar, this message translates to:
  /// **'الشهر'**
  String get operationsMonth;

  /// No description provided for @operationsCustomPeriod.
  ///
  /// In ar, this message translates to:
  /// **'فترة مخصصة'**
  String get operationsCustomPeriod;

  /// No description provided for @operationsReference.
  ///
  /// In ar, this message translates to:
  /// **'المرجع'**
  String get operationsReference;

  /// No description provided for @operationsDate.
  ///
  /// In ar, this message translates to:
  /// **'التاريخ'**
  String get operationsDate;

  /// No description provided for @operationsAmount.
  ///
  /// In ar, this message translates to:
  /// **'المبلغ'**
  String get operationsAmount;

  /// No description provided for @operationsSupplierPayment.
  ///
  /// In ar, this message translates to:
  /// **'دفع لمورد'**
  String get operationsSupplierPayment;

  /// No description provided for @errorAmountRequired.
  ///
  /// In ar, this message translates to:
  /// **'اختار الطرف واكتب مبلغ أكبر من صفر.'**
  String get errorAmountRequired;

  /// No description provided for @expenseTitle.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل مصروف'**
  String get expenseTitle;

  /// No description provided for @expenseCategoryLabel.
  ///
  /// In ar, this message translates to:
  /// **'نوع المصروف'**
  String get expenseCategoryLabel;

  /// No description provided for @expenseCategoryEmpty.
  ///
  /// In ar, this message translates to:
  /// **'مفيش أنواع مصروف مفعلة'**
  String get expenseCategoryEmpty;

  /// No description provided for @expenseAmountLabel.
  ///
  /// In ar, this message translates to:
  /// **'المبلغ'**
  String get expenseAmountLabel;

  /// No description provided for @expenseNoteLabel.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظة (اختياري)'**
  String get expenseNoteLabel;

  /// No description provided for @expenseSaveAction.
  ///
  /// In ar, this message translates to:
  /// **'حفظ المصروف'**
  String get expenseSaveAction;

  /// No description provided for @expenseSavedSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ المصروف رقم {docId}'**
  String expenseSavedSuccess(Object docId);

  /// No description provided for @reportsTitle.
  ///
  /// In ar, this message translates to:
  /// **'التقارير'**
  String get reportsTitle;

  /// No description provided for @reportsMonthLabel.
  ///
  /// In ar, this message translates to:
  /// **'ملخص الشهر الحالي'**
  String get reportsMonthLabel;

  /// No description provided for @reportsToday.
  ///
  /// In ar, this message translates to:
  /// **'النهارده'**
  String get reportsToday;

  /// No description provided for @reportsWeek.
  ///
  /// In ar, this message translates to:
  /// **'الأسبوع'**
  String get reportsWeek;

  /// No description provided for @reportsMonth.
  ///
  /// In ar, this message translates to:
  /// **'الشهر'**
  String get reportsMonth;

  /// No description provided for @reportsCustom.
  ///
  /// In ar, this message translates to:
  /// **'مخصص'**
  String get reportsCustom;

  /// No description provided for @reportsCollections.
  ///
  /// In ar, this message translates to:
  /// **'تحصيلات العملاء'**
  String get reportsCollections;

  /// No description provided for @reportsNetSales.
  ///
  /// In ar, this message translates to:
  /// **'صافي المبيعات'**
  String get reportsNetSales;

  /// No description provided for @reportsGrossProfit.
  ///
  /// In ar, this message translates to:
  /// **'مجمل الربح'**
  String get reportsGrossProfit;

  /// No description provided for @reportsExpenses.
  ///
  /// In ar, this message translates to:
  /// **'المصروفات'**
  String get reportsExpenses;

  /// No description provided for @reportsNetProfit.
  ///
  /// In ar, this message translates to:
  /// **'صافي الربح'**
  String get reportsNetProfit;

  /// No description provided for @reportsPeriodMetricsTitle.
  ///
  /// In ar, this message translates to:
  /// **'مؤشرات الفترة'**
  String get reportsPeriodMetricsTitle;

  /// No description provided for @reportsOperationalTotalsTitle.
  ///
  /// In ar, this message translates to:
  /// **'إجماليات العمليات في الفترة'**
  String get reportsOperationalTotalsTitle;

  /// No description provided for @reportsCurrentBalancesTitle.
  ///
  /// In ar, this message translates to:
  /// **'الأرصدة الحالية وقيمة المخزون'**
  String get reportsCurrentBalancesTitle;

  /// No description provided for @reportsPurchases.
  ///
  /// In ar, this message translates to:
  /// **'المشتريات'**
  String get reportsPurchases;

  /// No description provided for @reportsReturns.
  ///
  /// In ar, this message translates to:
  /// **'مرتجعات البيع'**
  String get reportsReturns;

  /// No description provided for @reportsCashOnHand.
  ///
  /// In ar, this message translates to:
  /// **'النقدية الحالية'**
  String get reportsCashOnHand;

  /// No description provided for @reportsCustomerDue.
  ///
  /// In ar, this message translates to:
  /// **'المستحق عند العملاء'**
  String get reportsCustomerDue;

  /// No description provided for @reportsSupplierOwed.
  ///
  /// In ar, this message translates to:
  /// **'المستحق للموردين'**
  String get reportsSupplierOwed;

  /// No description provided for @reportsInventoryValue.
  ///
  /// In ar, this message translates to:
  /// **'قيمة المخزون'**
  String get reportsInventoryValue;

  /// No description provided for @reportsProductsTitle.
  ///
  /// In ar, this message translates to:
  /// **'ربحية الأصناف'**
  String get reportsProductsTitle;

  /// No description provided for @reportsNoProducts.
  ///
  /// In ar, this message translates to:
  /// **'مفيش مبيعات أصناف في الفترة دي.'**
  String get reportsNoProducts;

  /// No description provided for @reportsSoldQuantity.
  ///
  /// In ar, this message translates to:
  /// **'الكمية المباعة'**
  String get reportsSoldQuantity;

  /// No description provided for @reportsCostOfGoods.
  ///
  /// In ar, this message translates to:
  /// **'تكلفة البضاعة المباعة'**
  String get reportsCostOfGoods;

  /// No description provided for @reconciliationTitle.
  ///
  /// In ar, this message translates to:
  /// **'المراجعة والجرد'**
  String get reconciliationTitle;

  /// No description provided for @reconciliationStockTitle.
  ///
  /// In ar, this message translates to:
  /// **'جرد البضاعة'**
  String get reconciliationStockTitle;

  /// No description provided for @reconciliationStockHint.
  ///
  /// In ar, this message translates to:
  /// **'سيب الخانة فاضية لو الصنف لسه ما اتعدش.'**
  String get reconciliationStockHint;

  /// No description provided for @reconciliationCashTitle.
  ///
  /// In ar, this message translates to:
  /// **'جرد الخزنة'**
  String get reconciliationCashTitle;

  /// No description provided for @reconciliationExpectedCash.
  ///
  /// In ar, this message translates to:
  /// **'المتوقع في الخزنة'**
  String get reconciliationExpectedCash;

  /// No description provided for @reconciliationActualCash.
  ///
  /// In ar, this message translates to:
  /// **'الموجود فعلاً'**
  String get reconciliationActualCash;

  /// No description provided for @reconciliationSaveStock.
  ///
  /// In ar, this message translates to:
  /// **'حفظ جرد البضاعة'**
  String get reconciliationSaveStock;

  /// No description provided for @reconciliationSaveCash.
  ///
  /// In ar, this message translates to:
  /// **'حفظ جرد الخزنة'**
  String get reconciliationSaveCash;

  /// No description provided for @reconciliationSaved.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ الجرد للمراجعة رقم {docId}'**
  String reconciliationSaved(Object docId);

  /// No description provided for @reconciliationNoStock.
  ///
  /// In ar, this message translates to:
  /// **'مفيش أصناف لها رصيد موجب حالياً.'**
  String get reconciliationNoStock;

  /// No description provided for @reconciliationReviewHint.
  ///
  /// In ar, this message translates to:
  /// **'الحفظ يسجل لقطة للمراجعة ولا يغير الرصيد تلقائياً.'**
  String get reconciliationReviewHint;

  /// No description provided for @reconciliationAddCatalogItem.
  ///
  /// In ar, this message translates to:
  /// **'إضافة صنف من الكتالوج'**
  String get reconciliationAddCatalogItem;

  /// No description provided for @reconciliationCatalogSearch.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن صنف'**
  String get reconciliationCatalogSearch;

  /// No description provided for @reconciliationCatalogSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب اسم الصنف أو الكود لإضافته للجرد.'**
  String get reconciliationCatalogSearchHint;

  /// No description provided for @reconciliationCatalogEmpty.
  ///
  /// In ar, this message translates to:
  /// **'مفيش صنف مطابق.'**
  String get reconciliationCatalogEmpty;

  /// No description provided for @reconciliationReadyToConfirm.
  ///
  /// In ar, this message translates to:
  /// **'اللقطة جاهزة للمراجعة والتسوية.'**
  String get reconciliationReadyToConfirm;

  /// No description provided for @reconciliationConfirm.
  ///
  /// In ar, this message translates to:
  /// **'اعتماد التسوية'**
  String get reconciliationConfirm;

  /// No description provided for @reconciliationConfirmed.
  ///
  /// In ar, this message translates to:
  /// **'تم اعتماد التسوية وتحديث الرصيد.'**
  String get reconciliationConfirmed;

  /// No description provided for @settingsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get settingsTitle;

  /// No description provided for @settingsActivationTitle.
  ///
  /// In ar, this message translates to:
  /// **'حالة التفعيل'**
  String get settingsActivationTitle;

  /// No description provided for @settingsActivationActive.
  ///
  /// In ar, this message translates to:
  /// **'التطبيق مفعل على الجهاز'**
  String get settingsActivationActive;

  /// No description provided for @settingsActivationInactive.
  ///
  /// In ar, this message translates to:
  /// **'التطبيق محتاج تفعيل قبل الاستخدام'**
  String get settingsActivationInactive;

  /// No description provided for @settingsReports.
  ///
  /// In ar, this message translates to:
  /// **'التقارير'**
  String get settingsReports;

  /// No description provided for @settingsReconciliation.
  ///
  /// In ar, this message translates to:
  /// **'المراجعة والجرد'**
  String get settingsReconciliation;

  /// No description provided for @settingsBackupTitle.
  ///
  /// In ar, this message translates to:
  /// **'النسخ الاحتياطي'**
  String get settingsBackupTitle;

  /// No description provided for @settingsBackupBody.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء واستعادة نسخة مشفرة من بياناتك.'**
  String get settingsBackupBody;

  /// No description provided for @settingsBackupSchedule.
  ///
  /// In ar, this message translates to:
  /// **'نسخة تلقائية يومياً على أندرويد'**
  String get settingsBackupSchedule;

  /// No description provided for @settingsLockTitle.
  ///
  /// In ar, this message translates to:
  /// **'حماية التطبيق'**
  String get settingsLockTitle;

  /// No description provided for @settingsLockEnabled.
  ///
  /// In ar, this message translates to:
  /// **'قفل التطبيق مفعل'**
  String get settingsLockEnabled;

  /// No description provided for @settingsLockDisabled.
  ///
  /// In ar, this message translates to:
  /// **'قفل التطبيق غير مفعل'**
  String get settingsLockDisabled;

  /// No description provided for @settingsVersionTitle.
  ///
  /// In ar, this message translates to:
  /// **'إصدار التطبيق'**
  String get settingsVersionTitle;

  /// No description provided for @diagnosticsShareAction.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة تقرير الأعطال'**
  String get diagnosticsShareAction;

  /// No description provided for @diagnosticsShareHint.
  ///
  /// In ar, this message translates to:
  /// **'إرسال ملف تشخيصي للدعم الفني'**
  String get diagnosticsShareHint;

  /// No description provided for @diagnosticsSharedSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم فتح خيارات مشاركة التقرير.'**
  String get diagnosticsSharedSuccess;

  /// No description provided for @diagnosticsAndroidOnly.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة التقرير متاحة من جهاز أندرويد فقط حالياً.'**
  String get diagnosticsAndroidOnly;

  /// No description provided for @diagnosticsExportFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تجهيز تقرير الأعطال. حاول مرة أخرى.'**
  String get diagnosticsExportFailed;

  /// No description provided for @lockSetupTitle.
  ///
  /// In ar, this message translates to:
  /// **'تفعيل قفل التطبيق'**
  String get lockSetupTitle;

  /// No description provided for @lockTitle.
  ///
  /// In ar, this message translates to:
  /// **'التطبيق مقفول'**
  String get lockTitle;

  /// No description provided for @lockPinLabel.
  ///
  /// In ar, this message translates to:
  /// **'الرقم السري'**
  String get lockPinLabel;

  /// No description provided for @lockConfirmPinLabel.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الرقم السري'**
  String get lockConfirmPinLabel;

  /// No description provided for @lockTimeoutLabel.
  ///
  /// In ar, this message translates to:
  /// **'القفل بعد غيابك'**
  String get lockTimeoutLabel;

  /// No description provided for @lockMinutesLabel.
  ///
  /// In ar, this message translates to:
  /// **'دقيقة'**
  String get lockMinutesLabel;

  /// No description provided for @lockUnlockAction.
  ///
  /// In ar, this message translates to:
  /// **'فتح التطبيق'**
  String get lockUnlockAction;

  /// No description provided for @lockSaveAction.
  ///
  /// In ar, this message translates to:
  /// **'حفظ الحماية'**
  String get lockSaveAction;

  /// No description provided for @lockDisableAction.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء القفل'**
  String get lockDisableAction;

  /// No description provided for @lockPinInvalid.
  ///
  /// In ar, this message translates to:
  /// **'الرقم السري غير صحيح'**
  String get lockPinInvalid;

  /// No description provided for @backupTitle.
  ///
  /// In ar, this message translates to:
  /// **'النسخ الاحتياطي'**
  String get backupTitle;

  /// No description provided for @backupSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'النسخة مشفرة وقابلة للاستعادة على جهاز آخر بكلمة الاسترداد.'**
  String get backupSubtitle;

  /// No description provided for @backupCreateAction.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء نسخة احتياطية'**
  String get backupCreateAction;

  /// No description provided for @backupSetRecoverySecretTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعيين كلمة استرداد النسخة'**
  String get backupSetRecoverySecretTitle;

  /// No description provided for @backupRecoverySecretTitle.
  ///
  /// In ar, this message translates to:
  /// **'كلمة استرداد النسخة'**
  String get backupRecoverySecretTitle;

  /// No description provided for @backupSaveSecretAction.
  ///
  /// In ar, this message translates to:
  /// **'حفظ كلمة الاسترداد'**
  String get backupSaveSecretAction;

  /// No description provided for @backupPreviewAction.
  ///
  /// In ar, this message translates to:
  /// **'فحص النسخة'**
  String get backupPreviewAction;

  /// No description provided for @backupSecretLabel.
  ///
  /// In ar, this message translates to:
  /// **'كلمة الاسترداد (12 حرفاً على الأقل)'**
  String get backupSecretLabel;

  /// No description provided for @backupSavedSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ النسخة في المكان الذي اخترته.'**
  String get backupSavedSuccess;

  /// No description provided for @backupShareHint.
  ///
  /// In ar, this message translates to:
  /// **'النسخة اتعملت داخل التطبيق. اختار مشاركة من جهاز أندرويد لحفظها خارج التطبيق.'**
  String get backupShareHint;

  /// No description provided for @backupShareAction.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة آخر نسخة'**
  String get backupShareAction;

  /// No description provided for @backupSharedSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم فتح خيارات المشاركة.'**
  String get backupSharedSuccess;

  /// No description provided for @backupAndroidOnly.
  ///
  /// In ar, this message translates to:
  /// **'اختيار الملفات متاح على جهاز أندرويد فقط حالياً.'**
  String get backupAndroidOnly;

  /// No description provided for @backupHistoryTitle.
  ///
  /// In ar, this message translates to:
  /// **'سجل النسخ'**
  String get backupHistoryTitle;

  /// No description provided for @backupHistoryEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لسه مفيش نسخ احتياطية ناجحة.'**
  String get backupHistoryEmpty;

  /// No description provided for @backupAutomaticLabel.
  ///
  /// In ar, this message translates to:
  /// **'نسخة تلقائية'**
  String get backupAutomaticLabel;

  /// No description provided for @backupManualLabel.
  ///
  /// In ar, this message translates to:
  /// **'نسخة يدوية'**
  String get backupManualLabel;

  /// No description provided for @backupInvalidLabel.
  ///
  /// In ar, this message translates to:
  /// **'النسخة غير صالحة أو كلمة الاسترداد غير متاحة'**
  String get backupInvalidLabel;

  /// No description provided for @backupSizeLabel.
  ///
  /// In ar, this message translates to:
  /// **'حجم النسخة'**
  String get backupSizeLabel;

  /// No description provided for @backupRecoveryNote.
  ///
  /// In ar, this message translates to:
  /// **'احتفظ بكلمة الاسترداد خارج الهاتف. من غيرها لا يمكن فك تشفير النسخة على جهاز جديد.'**
  String get backupRecoveryNote;

  /// No description provided for @restoreAction.
  ///
  /// In ar, this message translates to:
  /// **'استعادة نسخة احتياطية'**
  String get restoreAction;

  /// No description provided for @restoreConfirmTitle.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد استعادة البيانات'**
  String get restoreConfirmTitle;

  /// No description provided for @restoreConfirmBody.
  ///
  /// In ar, this message translates to:
  /// **'سيتم فحص النسخة أولاً، مع الاحتفاظ بنسخة قابلة للاسترجاع من البيانات الحالية قبل الاستبدال.'**
  String get restoreConfirmBody;

  /// No description provided for @restoreConfirmAction.
  ///
  /// In ar, this message translates to:
  /// **'استعادة الآن'**
  String get restoreConfirmAction;

  /// No description provided for @restoreSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تمت استعادة البيانات بعد فحص النسخة.'**
  String get restoreSuccess;

  /// No description provided for @backupSecretTooShort.
  ///
  /// In ar, this message translates to:
  /// **'كلمة الاسترداد لازم تكون 12 حرفاً على الأقل.'**
  String get backupSecretTooShort;

  /// No description provided for @backupRecoverySecretRequired.
  ///
  /// In ar, this message translates to:
  /// **'عيّن كلمة استرداد قبل إنشاء نسخة يدوية.'**
  String get backupRecoverySecretRequired;

  /// No description provided for @backupRecoverySecretAlreadyConfigured.
  ///
  /// In ar, this message translates to:
  /// **'كلمة الاسترداد اتحددت قبل كده.'**
  String get backupRecoverySecretAlreadyConfigured;

  /// No description provided for @backupWrongSecret.
  ///
  /// In ar, this message translates to:
  /// **'كلمة الاسترداد غير صحيحة أو النسخة اتعدلت.'**
  String get backupWrongSecret;

  /// No description provided for @backupCorrupted.
  ///
  /// In ar, this message translates to:
  /// **'ملف النسخة ناقص أو تالف.'**
  String get backupCorrupted;

  /// No description provided for @backupUnsupportedVersion.
  ///
  /// In ar, this message translates to:
  /// **'إصدار ملف النسخة أحدث من التطبيق.'**
  String get backupUnsupportedVersion;

  /// No description provided for @backupNewerSchema.
  ///
  /// In ar, this message translates to:
  /// **'النسخة محتاجة إصدار أحدث من التطبيق.'**
  String get backupNewerSchema;

  /// No description provided for @restoreFailed.
  ///
  /// In ar, this message translates to:
  /// **'الاستعادة فشلت، وبياناتك الحالية لم تتغير.'**
  String get restoreFailed;

  /// No description provided for @lockThrottled.
  ///
  /// In ar, this message translates to:
  /// **'محاولات كثيرة. جرّب بعد 30 ثانية.'**
  String get lockThrottled;

  /// No description provided for @productsTitle.
  ///
  /// In ar, this message translates to:
  /// **'البضاعة والأصناف'**
  String get productsTitle;

  /// No description provided for @productsSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث باسم الصنف أو الكود...'**
  String get productsSearchHint;

  /// No description provided for @productsEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد أصناف بعد'**
  String get productsEmptyTitle;

  /// No description provided for @productsEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'أضف أول صنف لتبدأ تسجيل فواتير الشراء.'**
  String get productsEmptyBody;

  /// No description provided for @productsAddAction.
  ///
  /// In ar, this message translates to:
  /// **'صنف جديد'**
  String get productsAddAction;

  /// No description provided for @productCreateTitle.
  ///
  /// In ar, this message translates to:
  /// **'إضافة صنف جديد'**
  String get productCreateTitle;

  /// No description provided for @productEditTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعديل الصنف'**
  String get productEditTitle;

  /// No description provided for @productCodeLabel.
  ///
  /// In ar, this message translates to:
  /// **'كود الصنف'**
  String get productCodeLabel;

  /// No description provided for @productCodeHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: P-101'**
  String get productCodeHint;

  /// No description provided for @productNameLabel.
  ///
  /// In ar, this message translates to:
  /// **'اسم الصنف'**
  String get productNameLabel;

  /// No description provided for @productNameHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: زيت طعام 1 لتر'**
  String get productNameHint;

  /// No description provided for @productUnitLabel.
  ///
  /// In ar, this message translates to:
  /// **'الوحدة الأساسية'**
  String get productUnitLabel;

  /// No description provided for @productUnitHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: قطعة، كرتونة، كيلو'**
  String get productUnitHint;

  /// No description provided for @productPurchasePriceLabel.
  ///
  /// In ar, this message translates to:
  /// **'سعر الشراء الحالي'**
  String get productPurchasePriceLabel;

  /// No description provided for @productSalePriceLabel.
  ///
  /// In ar, this message translates to:
  /// **'سعر البيع (اختياري)'**
  String get productSalePriceLabel;

  /// No description provided for @productSaveAction.
  ///
  /// In ar, this message translates to:
  /// **'حفظ الصنف'**
  String get productSaveAction;

  /// No description provided for @productSavedMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ الصنف {name}'**
  String productSavedMessage(String name);

  /// No description provided for @productRequiredName.
  ///
  /// In ar, this message translates to:
  /// **'اكتب اسم الصنف'**
  String get productRequiredName;

  /// No description provided for @productRequiredCode.
  ///
  /// In ar, this message translates to:
  /// **'اكتب كود الصنف'**
  String get productRequiredCode;

  /// No description provided for @productRequiredUnit.
  ///
  /// In ar, this message translates to:
  /// **'اكتب الوحدة الأساسية'**
  String get productRequiredUnit;

  /// No description provided for @productLatestPricePrefix.
  ///
  /// In ar, this message translates to:
  /// **'آخر شراء:'**
  String get productLatestPricePrefix;

  /// No description provided for @productNoPriceYet.
  ///
  /// In ar, this message translates to:
  /// **'لم يُحدد سعر شراء'**
  String get productNoPriceYet;

  /// No description provided for @productStockPrefix.
  ///
  /// In ar, this message translates to:
  /// **'المتاح:'**
  String get productStockPrefix;

  /// No description provided for @productUnitsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الوحدات'**
  String get productUnitsTitle;

  /// No description provided for @productBaseUnitLabel.
  ///
  /// In ar, this message translates to:
  /// **'الوحدة الأساسية'**
  String get productBaseUnitLabel;

  /// No description provided for @productPricesTitle.
  ///
  /// In ar, this message translates to:
  /// **'شرائح الأسعار'**
  String get productPricesTitle;

  /// No description provided for @productMovementsTitle.
  ///
  /// In ar, this message translates to:
  /// **'آخر حركات المخزون'**
  String get productMovementsTitle;

  /// No description provided for @productMovementsEmpty.
  ///
  /// In ar, this message translates to:
  /// **'مفيش حركات مخزون مسجلة'**
  String get productMovementsEmpty;

  /// No description provided for @purchaseTitle.
  ///
  /// In ar, this message translates to:
  /// **'فاتورة شراء جديدة'**
  String get purchaseTitle;

  /// No description provided for @purchaseSupplierBalanceLabel.
  ///
  /// In ar, this message translates to:
  /// **'عليه للمورد'**
  String get purchaseSupplierBalanceLabel;

  /// No description provided for @purchaseSelectSupplier.
  ///
  /// In ar, this message translates to:
  /// **'اختر المورد'**
  String get purchaseSelectSupplier;

  /// No description provided for @purchaseChangeSupplier.
  ///
  /// In ar, this message translates to:
  /// **'تغيير المورد'**
  String get purchaseChangeSupplier;

  /// No description provided for @purchaseSupplierRequired.
  ///
  /// In ar, this message translates to:
  /// **'اختر المورد أولاً'**
  String get purchaseSupplierRequired;

  /// No description provided for @purchaseQuickAddSupplier.
  ///
  /// In ar, this message translates to:
  /// **'مورد جديد'**
  String get purchaseQuickAddSupplier;

  /// No description provided for @supplierNameLabel.
  ///
  /// In ar, this message translates to:
  /// **'اسم المورد'**
  String get supplierNameLabel;

  /// No description provided for @supplierPhoneLabel.
  ///
  /// In ar, this message translates to:
  /// **'رقم التليفون (اختياري)'**
  String get supplierPhoneLabel;

  /// No description provided for @supplierSaveAction.
  ///
  /// In ar, this message translates to:
  /// **'حفظ المورد'**
  String get supplierSaveAction;

  /// No description provided for @supplierSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث باسم المورد...'**
  String get supplierSearchHint;

  /// No description provided for @suppliersEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد موردون بعد'**
  String get suppliersEmptyTitle;

  /// No description provided for @suppliersEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'أضف مورداً جديداً لاختياره في الفاتورة.'**
  String get suppliersEmptyBody;

  /// No description provided for @purchaseAddLine.
  ///
  /// In ar, this message translates to:
  /// **'إضافة صنف للفاتورة'**
  String get purchaseAddLine;

  /// No description provided for @purchaseLinesEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لم تُضف أصناف بعد. اضغط لإضافة صنف.'**
  String get purchaseLinesEmpty;

  /// No description provided for @purchaseUnitPriceLabel.
  ///
  /// In ar, this message translates to:
  /// **'سعر الشراء'**
  String get purchaseUnitPriceLabel;

  /// No description provided for @purchaseBonusLabel.
  ///
  /// In ar, this message translates to:
  /// **'بونص (اختياري)'**
  String get purchaseBonusLabel;

  /// No description provided for @purchaseBonusInputLabel.
  ///
  /// In ar, this message translates to:
  /// **'بونص'**
  String get purchaseBonusInputLabel;

  /// No description provided for @purchaseRemoveLineTooltip.
  ///
  /// In ar, this message translates to:
  /// **'حذف الصنف من الفاتورة'**
  String get purchaseRemoveLineTooltip;

  /// No description provided for @purchaseDiscountSection.
  ///
  /// In ar, this message translates to:
  /// **'الخصم على الفاتورة'**
  String get purchaseDiscountSection;

  /// No description provided for @purchaseDiscountNone.
  ///
  /// In ar, this message translates to:
  /// **'بدون خصم'**
  String get purchaseDiscountNone;

  /// No description provided for @purchaseDiscountFixed.
  ///
  /// In ar, this message translates to:
  /// **'مبلغ ثابت'**
  String get purchaseDiscountFixed;

  /// No description provided for @purchaseDiscountPercent.
  ///
  /// In ar, this message translates to:
  /// **'نسبة %'**
  String get purchaseDiscountPercent;

  /// No description provided for @purchaseDiscountValueLabel.
  ///
  /// In ar, this message translates to:
  /// **'قيمة الخصم'**
  String get purchaseDiscountValueLabel;

  /// No description provided for @purchasePaymentSection.
  ///
  /// In ar, this message translates to:
  /// **'طريقة الدفع'**
  String get purchasePaymentSection;

  /// No description provided for @paymentCashFull.
  ///
  /// In ar, this message translates to:
  /// **'كاش بالكامل'**
  String get paymentCashFull;

  /// No description provided for @paymentCreditFull.
  ///
  /// In ar, this message translates to:
  /// **'آجل بالكامل'**
  String get paymentCreditFull;

  /// No description provided for @paymentPartial.
  ///
  /// In ar, this message translates to:
  /// **'دفع جزء'**
  String get paymentPartial;

  /// No description provided for @purchasePaidAmountLabel.
  ///
  /// In ar, this message translates to:
  /// **'المبلغ المدفوع للمورد'**
  String get purchasePaidAmountLabel;

  /// No description provided for @purchaseGrossLabel.
  ///
  /// In ar, this message translates to:
  /// **'الإجمالي قبل الخصم'**
  String get purchaseGrossLabel;

  /// No description provided for @purchaseLineTotalLabel.
  ///
  /// In ar, this message translates to:
  /// **'الإجمالي'**
  String get purchaseLineTotalLabel;

  /// No description provided for @purchaseNetLabel.
  ///
  /// In ar, this message translates to:
  /// **'صافي الفاتورة'**
  String get purchaseNetLabel;

  /// No description provided for @purchaseRemainingLabel.
  ///
  /// In ar, this message translates to:
  /// **'المتبقي للمورد'**
  String get purchaseRemainingLabel;

  /// No description provided for @purchaseSaveAction.
  ///
  /// In ar, this message translates to:
  /// **'حفظ الفاتورة'**
  String get purchaseSaveAction;

  /// No description provided for @purchaseSavedSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ فاتورة الشراء رقم {docId}'**
  String purchaseSavedSuccess(String docId);

  /// No description provided for @purchaseInsufficientCashTitle.
  ///
  /// In ar, this message translates to:
  /// **'الفلوس اللي معاك غير كافية'**
  String get purchaseInsufficientCashTitle;

  /// No description provided for @purchaseInsufficientCashBody.
  ///
  /// In ar, this message translates to:
  /// **'الرصيد المتاح في الخزنة أقل من المبلغ المدفوع. يمكنك إضافة تمويل للخزنة أو الدفع آجلاً / بجزء أقل.'**
  String get purchaseInsufficientCashBody;

  /// No description provided for @cashFundingTitle.
  ///
  /// In ar, this message translates to:
  /// **'إضافة رصيد للخزنة'**
  String get cashFundingTitle;

  /// No description provided for @cashFundingSourceOwner.
  ///
  /// In ar, this message translates to:
  /// **'رأس مال من المالك'**
  String get cashFundingSourceOwner;

  /// No description provided for @cashFundingSourceBorrowing.
  ///
  /// In ar, this message translates to:
  /// **'تمويل / سلفة'**
  String get cashFundingSourceBorrowing;

  /// No description provided for @cashFundingAmountLabel.
  ///
  /// In ar, this message translates to:
  /// **'المبلغ المضاف'**
  String get cashFundingAmountLabel;

  /// No description provided for @cashFundingSaveAction.
  ///
  /// In ar, this message translates to:
  /// **'إضافة للخزنة'**
  String get cashFundingSaveAction;

  /// No description provided for @cashFundingSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تمت إضافة الرصيد للخزنة بنجاح'**
  String get cashFundingSuccess;

  /// No description provided for @saleTitle.
  ///
  /// In ar, this message translates to:
  /// **'بيع جديد'**
  String get saleTitle;

  /// No description provided for @saleDraftLabel.
  ///
  /// In ar, this message translates to:
  /// **'مسودة — اليوم'**
  String get saleDraftLabel;

  /// No description provided for @saleSelectCustomer.
  ///
  /// In ar, this message translates to:
  /// **'عميل نقدي بدون حساب'**
  String get saleSelectCustomer;

  /// No description provided for @saleChangeCustomer.
  ///
  /// In ar, this message translates to:
  /// **'تغيير'**
  String get saleChangeCustomer;

  /// No description provided for @saleQuickAddCustomer.
  ///
  /// In ar, this message translates to:
  /// **'عميل جديد'**
  String get saleQuickAddCustomer;

  /// No description provided for @customerNameLabel.
  ///
  /// In ar, this message translates to:
  /// **'اسم العميل'**
  String get customerNameLabel;

  /// No description provided for @customerPhoneLabel.
  ///
  /// In ar, this message translates to:
  /// **'رقم التليفون (اختياري)'**
  String get customerPhoneLabel;

  /// No description provided for @customerSaveAction.
  ///
  /// In ar, this message translates to:
  /// **'حفظ العميل'**
  String get customerSaveAction;

  /// No description provided for @customerSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث باسم العميل...'**
  String get customerSearchHint;

  /// No description provided for @customersEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد عملاء بعد'**
  String get customersEmptyTitle;

  /// No description provided for @customersEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'أضف عميلاً جديداً لاختياره في الفاتورة.'**
  String get customersEmptyBody;

  /// No description provided for @salePriceListLabel.
  ///
  /// In ar, this message translates to:
  /// **'قائمة الأسعار'**
  String get salePriceListLabel;

  /// No description provided for @salePriceListUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد قائمة أسعار مفعلة'**
  String get salePriceListUnavailable;

  /// No description provided for @saleAddLine.
  ///
  /// In ar, this message translates to:
  /// **'إضافة صنف للفاتورة'**
  String get saleAddLine;

  /// No description provided for @saleSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'أضف صنف بالاسم أو الكود...'**
  String get saleSearchHint;

  /// No description provided for @saleAvailablePrefix.
  ///
  /// In ar, this message translates to:
  /// **'المتاح:'**
  String get saleAvailablePrefix;

  /// No description provided for @saleUnitPriceLabel.
  ///
  /// In ar, this message translates to:
  /// **'السعر'**
  String get saleUnitPriceLabel;

  /// No description provided for @saleLineTotalLabel.
  ///
  /// In ar, this message translates to:
  /// **'المجموع'**
  String get saleLineTotalLabel;

  /// No description provided for @saleDiscountSection.
  ///
  /// In ar, this message translates to:
  /// **'خصم على الفاتورة'**
  String get saleDiscountSection;

  /// No description provided for @saleDiscountNone.
  ///
  /// In ar, this message translates to:
  /// **'بدون خصم'**
  String get saleDiscountNone;

  /// No description provided for @saleDiscountFixed.
  ///
  /// In ar, this message translates to:
  /// **'مبلغ ثابت'**
  String get saleDiscountFixed;

  /// No description provided for @saleDiscountPercent.
  ///
  /// In ar, this message translates to:
  /// **'نسبة %'**
  String get saleDiscountPercent;

  /// No description provided for @saleDiscountValueLabel.
  ///
  /// In ar, this message translates to:
  /// **'قيمة الخصم'**
  String get saleDiscountValueLabel;

  /// No description provided for @salePaymentSection.
  ///
  /// In ar, this message translates to:
  /// **'طريقة الدفع'**
  String get salePaymentSection;

  /// No description provided for @salePaidNowLabel.
  ///
  /// In ar, this message translates to:
  /// **'دفع كام دلوقتي؟'**
  String get salePaidNowLabel;

  /// No description provided for @saleAmountDueLabel.
  ///
  /// In ar, this message translates to:
  /// **'المتبقي من الفاتورة'**
  String get saleAmountDueLabel;

  /// No description provided for @saleNetSummaryLabel.
  ///
  /// In ar, this message translates to:
  /// **'صافي الفاتورة'**
  String get saleNetSummaryLabel;

  /// No description provided for @salePaidSummaryLabel.
  ///
  /// In ar, this message translates to:
  /// **'المدفوع من العميل'**
  String get salePaidSummaryLabel;

  /// No description provided for @saleRemainingSummaryLabel.
  ///
  /// In ar, this message translates to:
  /// **'المتبقي على العميل'**
  String get saleRemainingSummaryLabel;

  /// No description provided for @saleSaveAction.
  ///
  /// In ar, this message translates to:
  /// **'حفظ الفاتورة'**
  String get saleSaveAction;

  /// No description provided for @saleSavedSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ فاتورة البيع رقم {docId}'**
  String saleSavedSuccess(Object docId);

  /// No description provided for @saleCustomerBalanceAfter.
  ///
  /// In ar, this message translates to:
  /// **'إجمالي عليه بعد البيع'**
  String get saleCustomerBalanceAfter;

  /// No description provided for @saleCustomerBalanceBefore.
  ///
  /// In ar, this message translates to:
  /// **'عليه قبل البيع'**
  String get saleCustomerBalanceBefore;

  /// No description provided for @saleNoPriceLists.
  ///
  /// In ar, this message translates to:
  /// **'جهّز قائمة أسعار من الإعدادات أولاً.'**
  String get saleNoPriceLists;

  /// No description provided for @returnTitleSupplier.
  ///
  /// In ar, this message translates to:
  /// **'مرتجع للمورد'**
  String get returnTitleSupplier;

  /// No description provided for @returnTitleCustomer.
  ///
  /// In ar, this message translates to:
  /// **'مرتجع من عميل'**
  String get returnTitleCustomer;

  /// No description provided for @returnSubtitleSupplier.
  ///
  /// In ar, this message translates to:
  /// **'يخصم من البضاعة ومن حساب المورد'**
  String get returnSubtitleSupplier;

  /// No description provided for @returnSubtitleCustomer.
  ///
  /// In ar, this message translates to:
  /// **'يرجع للبضاعة ويُسوى مع حساب العميل'**
  String get returnSubtitleCustomer;

  /// No description provided for @returnSupplierTab.
  ///
  /// In ar, this message translates to:
  /// **'مرتجع للمورد'**
  String get returnSupplierTab;

  /// No description provided for @returnCustomerTab.
  ///
  /// In ar, this message translates to:
  /// **'مرتجع من عميل'**
  String get returnCustomerTab;

  /// No description provided for @returnSelectSource.
  ///
  /// In ar, this message translates to:
  /// **'اختيار الفاتورة الأصلية'**
  String get returnSelectSource;

  /// No description provided for @returnSourceReference.
  ///
  /// In ar, this message translates to:
  /// **'رقم الفاتورة'**
  String get returnSourceReference;

  /// No description provided for @returnPurchaseReference.
  ///
  /// In ar, this message translates to:
  /// **'فاتورة شراء رقم {id}'**
  String returnPurchaseReference(String id);

  /// No description provided for @returnSaleReference.
  ///
  /// In ar, this message translates to:
  /// **'فاتورة بيع رقم {id}'**
  String returnSaleReference(String id);

  /// No description provided for @returnChangeSource.
  ///
  /// In ar, this message translates to:
  /// **'تغيير'**
  String get returnChangeSource;

  /// No description provided for @returnSourceSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث برقم الفاتورة...'**
  String get returnSourceSearchHint;

  /// No description provided for @returnSourcesEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد فواتير مؤهلة للإرجاع'**
  String get returnSourcesEmptyTitle;

  /// No description provided for @returnSourcesEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'سجّل فاتورة شراء أو بيع أولاً.'**
  String get returnSourcesEmptyBody;

  /// No description provided for @returnAllAction.
  ///
  /// In ar, this message translates to:
  /// **'إرجاع كل البضاعة المتاحة'**
  String get returnAllAction;

  /// No description provided for @returnEligibleTitle.
  ///
  /// In ar, this message translates to:
  /// **'البضاعة المتاحة للإرجاع'**
  String get returnEligibleTitle;

  /// No description provided for @returnAvailablePrefix.
  ///
  /// In ar, this message translates to:
  /// **'المتاح:'**
  String get returnAvailablePrefix;

  /// No description provided for @returnUnitCostPrefix.
  ///
  /// In ar, this message translates to:
  /// **'السعر:'**
  String get returnUnitCostPrefix;

  /// No description provided for @returnQuantityLabel.
  ///
  /// In ar, this message translates to:
  /// **'الكمية'**
  String get returnQuantityLabel;

  /// No description provided for @returnCashRefundLabel.
  ///
  /// In ar, this message translates to:
  /// **'استلمت فلوس كاش؟'**
  String get returnCashRefundLabel;

  /// No description provided for @returnCashRefundHint.
  ///
  /// In ar, this message translates to:
  /// **'لو مش معلم، هيتخصم من حساب الطرف الآخر'**
  String get returnCashRefundHint;

  /// No description provided for @returnSupplierSettlementLabel.
  ///
  /// In ar, this message translates to:
  /// **'تسوية المرتجع'**
  String get returnSupplierSettlementLabel;

  /// No description provided for @returnSupplierCredit.
  ///
  /// In ar, this message translates to:
  /// **'على حساب المورد'**
  String get returnSupplierCredit;

  /// No description provided for @returnCashRefund.
  ///
  /// In ar, this message translates to:
  /// **'استرداد كاش'**
  String get returnCashRefund;

  /// No description provided for @returnCustomerCredit.
  ///
  /// In ar, this message translates to:
  /// **'على حساب العميل'**
  String get returnCustomerCredit;

  /// No description provided for @returnSaveAction.
  ///
  /// In ar, this message translates to:
  /// **'حفظ المرتجع'**
  String get returnSaveAction;

  /// No description provided for @returnSavedSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ المرتجع رقم {docId}'**
  String returnSavedSuccess(Object docId);

  /// No description provided for @returnSourceRequired.
  ///
  /// In ar, this message translates to:
  /// **'اختار الفاتورة الأصلية أولاً'**
  String get returnSourceRequired;

  /// No description provided for @returnLineRequired.
  ///
  /// In ar, this message translates to:
  /// **'اكتب كمية واحدة على الأقل للإرجاع'**
  String get returnLineRequired;

  /// No description provided for @returnProductUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'الصنف غير متاح حالياً.'**
  String get returnProductUnavailable;

  /// No description provided for @returnValueSummaryLabel.
  ///
  /// In ar, this message translates to:
  /// **'قيمة المرتجع'**
  String get returnValueSummaryLabel;

  /// No description provided for @returnPaidSummaryLabel.
  ///
  /// In ar, this message translates to:
  /// **'المسترد كاش'**
  String get returnPaidSummaryLabel;

  /// No description provided for @returnRemainingSummaryLabel.
  ///
  /// In ar, this message translates to:
  /// **'على الحساب'**
  String get returnRemainingSummaryLabel;

  /// No description provided for @purchasesHistoryTitle.
  ///
  /// In ar, this message translates to:
  /// **'سجل فواتير الشراء'**
  String get purchasesHistoryTitle;

  /// No description provided for @purchasesEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد فواتير شراء بعد'**
  String get purchasesEmptyTitle;

  /// No description provided for @purchasesEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ بتسجيل أول فاتورة شراء من الزر بالأسفل.'**
  String get purchasesEmptyBody;

  /// No description provided for @purchaseDetailTitle.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل فاتورة الشراء'**
  String get purchaseDetailTitle;

  /// No description provided for @purchaseDetailDocCode.
  ///
  /// In ar, this message translates to:
  /// **'رقم المستند:'**
  String get purchaseDetailDocCode;

  /// No description provided for @purchaseDetailDate.
  ///
  /// In ar, this message translates to:
  /// **'التاريخ:'**
  String get purchaseDetailDate;

  /// No description provided for @purchaseDetailLines.
  ///
  /// In ar, this message translates to:
  /// **'الأصناف'**
  String get purchaseDetailLines;

  /// No description provided for @purchaseDetailQty.
  ///
  /// In ar, this message translates to:
  /// **'الكمية:'**
  String get purchaseDetailQty;

  /// No description provided for @purchaseDetailBonus.
  ///
  /// In ar, this message translates to:
  /// **'بونص:'**
  String get purchaseDetailBonus;

  /// No description provided for @purchaseDetailUnitPrice.
  ///
  /// In ar, this message translates to:
  /// **'السعر:'**
  String get purchaseDetailUnitPrice;

  /// No description provided for @purchaseDetailLineNet.
  ///
  /// In ar, this message translates to:
  /// **'الإجمالي:'**
  String get purchaseDetailLineNet;

  /// No description provided for @errorInsufficientCash.
  ///
  /// In ar, this message translates to:
  /// **'الفلوس اللي معاك غير كافية لإتمام الدفع.'**
  String get errorInsufficientCash;

  /// No description provided for @errorInsufficientStock.
  ///
  /// In ar, this message translates to:
  /// **'الكمية المتاحة في المخزون غير كافية.'**
  String get errorInsufficientStock;

  /// No description provided for @errorIdempotencyConflict.
  ///
  /// In ar, this message translates to:
  /// **'رقم العملية مستخدم ببيانات مختلفة. افتح فاتورة جديدة.'**
  String get errorIdempotencyConflict;

  /// No description provided for @errorSupplierUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'المورد المختار غير متاح حالياً.'**
  String get errorSupplierUnavailable;

  /// No description provided for @errorProductUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'الصنف المختار غير متاح حالياً.'**
  String get errorProductUnavailable;

  /// No description provided for @errorUnitUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'الوحدة المختارة غير معرفة لهذا الصنف.'**
  String get errorUnitUnavailable;

  /// No description provided for @errorLocationUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'موقع المخزون الافتراضي غير متاح.'**
  String get errorLocationUnavailable;

  /// No description provided for @errorPurchaseNetZero.
  ///
  /// In ar, this message translates to:
  /// **'صافي الفاتورة يجب أن يكون أكبر من صفر.'**
  String get errorPurchaseNetZero;

  /// No description provided for @errorPurchasePaidInvalid.
  ///
  /// In ar, this message translates to:
  /// **'المبلغ المدفوع غير صحيح أو أكبر من صافي الفاتورة.'**
  String get errorPurchasePaidInvalid;

  /// No description provided for @errorPurchaseDiscountInvalid.
  ///
  /// In ar, this message translates to:
  /// **'قيمة الخصم غير صالحة.'**
  String get errorPurchaseDiscountInvalid;

  /// No description provided for @errorSaleNetZero.
  ///
  /// In ar, this message translates to:
  /// **'صافي فاتورة البيع يجب أن يكون أكبر من صفر.'**
  String get errorSaleNetZero;

  /// No description provided for @errorSaleDiscountInvalid.
  ///
  /// In ar, this message translates to:
  /// **'قيمة خصم البيع غير صالحة.'**
  String get errorSaleDiscountInvalid;

  /// No description provided for @errorPriceListUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'قائمة الأسعار المطلوبة غير متاحة.'**
  String get errorPriceListUnavailable;

  /// No description provided for @errorReturnSourceRequired.
  ///
  /// In ar, this message translates to:
  /// **'اختار الفاتورة الأصلية الأول.'**
  String get errorReturnSourceRequired;

  /// No description provided for @errorReturnLineRequired.
  ///
  /// In ar, this message translates to:
  /// **'اكتب كمية واحدة على الأقل للإرجاع.'**
  String get errorReturnLineRequired;

  /// No description provided for @errorGenericAction.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تنفيذ العملية. بياناتك محفوظة، حاول مرة أخرى.'**
  String get errorGenericAction;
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
