// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'تاجرلي';

  @override
  String get appSubtitle => 'مبيعات ومخزون وحسابات بدون إنترنت';

  @override
  String get tabHome => 'الرئيسية';

  @override
  String get tabOperations => 'العمليات';

  @override
  String get tabInventory => 'البضاعة';

  @override
  String get tabAccounts => 'الحسابات';

  @override
  String get currencyEgp => 'ج.م';

  @override
  String get foundationShellBadge =>
      'مرحلة التأسيس التنفيذي — بدون عمليات مالية';

  @override
  String get homePlaceholderTitle => 'الشاشة الرئيسية';

  @override
  String get homePlaceholderBody =>
      'مساحة عمل التأسيس التنفيذي جاهزة. لا توجد عمليات بيع أو شراء أو تحصيل مفعلة في هذه المرحلة.';

  @override
  String get operationsPlaceholderTitle => 'العمليات';

  @override
  String get operationsPlaceholderBody =>
      'مكان مخصص مستقبلاً لفواتير البيع والشراء والتحصيل والمرتجعات بعد اعتماد السياسات المحاسبية.';

  @override
  String get inventoryPlaceholderTitle => 'البضاعة';

  @override
  String get inventoryPlaceholderBody =>
      'مكان مخصص مستقبلاً للأصناف والرصيد والجرد الفعلي بعد اعتماد قواعد التكلفة والعجز.';

  @override
  String get accountsPlaceholderTitle => 'الحسابات';

  @override
  String get accountsPlaceholderBody =>
      'مكان مخصص مستقبلاً لحسابات العملاء والموردين والخزنة والنسخ الاحتياطي.';

  @override
  String get openComponentShowcase => 'معرض المكونات (للتطوير)';

  @override
  String get openDatabaseProof => 'اختبار قاعدة البيانات المعزول';

  @override
  String get openEditorScaffoldPreview => 'معاينة هيكل المحرر';

  @override
  String get showcaseTitle => 'معرض المكونات — تطوير فقط';

  @override
  String get showcaseNotice =>
      'بيانات تجريبية ثابتة للتحقق من التصميم والاتجاه العربي فقط — ليست أرصدة أو فواتير حقيقية.';

  @override
  String get showcaseSectionButtons => 'الأزرار وحالاتها';

  @override
  String get showcaseSectionInputs => 'حقول الإدخال والأرقام';

  @override
  String get showcaseSectionCardsStatus => 'البطاقات والحالات';

  @override
  String get showcaseSectionStates => 'حالات التحميل والفراغ والخطأ';

  @override
  String get showcaseSectionPagedList => 'قائمة مقسمة (Keyset Paging)';

  @override
  String get actionPrimaryIdle => 'حفظ الفاتورة';

  @override
  String get actionPrimaryPending => 'جاري الحفظ...';

  @override
  String get actionPrimaryDisabled => 'زر معطل';

  @override
  String get actionSecondary => 'إضافة صنف';

  @override
  String get actionDestructive => 'عكس المستند';

  @override
  String get actionTogglePending => 'تبديل حالة الانتظار';

  @override
  String get actionShowFeedback => 'عرض إشعار النجاح';

  @override
  String get actionShowConfirm => 'معاينة تأكيد الإجراء';

  @override
  String feedbackSavedDemo(String reference) {
    return 'تمت المعاينة التجريبية بنجاح — مرجع $reference';
  }

  @override
  String get confirmReversalTitle => 'تأكيد عكس المستند';

  @override
  String get confirmReversalBody =>
      'هذا الإجراء التجريبي يعاين حوار التأكيد للإجراءات الحساسة فقط. لن يتم تعديل أي بيانات حقيقية.';

  @override
  String get confirmActionLabel => 'تأكيد';

  @override
  String get cancelActionLabel => 'إلغاء';

  @override
  String get labelTextField => 'اسم العميل أو الملاحظة';

  @override
  String get hintTextField => 'اكتب الاسم هنا';

  @override
  String get labelMoneyInput => 'المبلغ المستلم';

  @override
  String get labelQuantityInput => 'الكمية الفعلية';

  @override
  String get labelSearchInput => 'ابحث بالاسم أو الكود';

  @override
  String get hintSearchInput => 'ابحث هنا...';

  @override
  String get clearSearchTooltip => 'مسح البحث';

  @override
  String get increaseQuantityTooltip => 'زيادة الكمية';

  @override
  String get decreaseQuantityTooltip => 'إنقاص الكمية';

  @override
  String get errorInvalidNumber => 'أدخل رقماً صحيحاً';

  @override
  String get errorNegativeNotAllowed => 'القيمة السالبة غير مسموحة';

  @override
  String get errorExceedsMax => 'القيمة أكبر من الحد المسموح';

  @override
  String get quickActionNewSale => 'بيع جديد';

  @override
  String get quickActionNewPurchase => 'شراء جديد';

  @override
  String get quickActionCollect => 'تحصيل فلوس';

  @override
  String get quickActionShortSale => 'بيع';

  @override
  String get quickActionShortPurchase => 'شراء';

  @override
  String get quickActionShortCollection => 'تحصيل';

  @override
  String get quickActionShortExpense => 'مصروف';

  @override
  String get quickActionShortReturn => 'مرتجع';

  @override
  String get quickActionShortCount => 'جرد';

  @override
  String get quickActionPaySupplier => 'دفع للمورد';

  @override
  String get moneyCardCashLabel => 'الفلوس اللي معاك';

  @override
  String get moneyCardReceivableLabel => 'ليك عند العملاء';

  @override
  String get moneyCardPayableLabel => 'عليك للمورد';

  @override
  String get statusDraft => 'مسودة';

  @override
  String get statusSaved => 'محفوظة';

  @override
  String get statusNeedsReview => 'يحتاج مراجعة';

  @override
  String get statusReconciled => 'تمت التسوية';

  @override
  String get statusCancelled => 'ملغاة';

  @override
  String get statusNotCounted => 'لسه متجردش';

  @override
  String get statusShortage => 'عجز';

  @override
  String get statusSurplus => 'زيادة';

  @override
  String get emptyStateTitle => 'لا توجد نتائج مطابقة';

  @override
  String get emptyStateBody => 'جرّب تغيير كلمة البحث أو امسح الفلاتر الحالية.';

  @override
  String get emptyStateAction => 'مسح البحث';

  @override
  String get loadingStateLabel => 'جاري التحميل...';

  @override
  String get errorBannerTitle => 'تعذر إتمام الإجراء';

  @override
  String get errorBannerBody => 'بياناتك ما زالت موجودة. تحقق وحاول مرة أخرى.';

  @override
  String get retryAction => 'إعادة المحاولة';

  @override
  String get loadMoreAction => 'عرض المزيد';

  @override
  String get endOfListLabel => 'تم عرض كل السجلات';

  @override
  String get editorPreviewTitle => 'معاينة هيكل المحرر';

  @override
  String get editorPreviewBody =>
      'يتحقق هذا المسار من الحفظ المثبت فوق لوحة المفاتيح وزر الرجوع في أندرويد دون فقدان المسودة.';

  @override
  String get editorPreviewSave => 'حفظ تجريبي';

  @override
  String get databaseProofTitle => 'إثبات قاعدة البيانات المعزول';

  @override
  String get databaseProofSubtitle =>
      'بيانات اصطناعية معزولة — لا توجد جداول محاسبية نهائية';

  @override
  String get databaseProofRunChecks => 'تشغيل فحوصات قاعدة البيانات';

  @override
  String get databaseProofRunning => 'جاري تشغيل الفحوصات...';

  @override
  String get databaseStatusReady => 'قاعدة البيانات جاهزة';

  @override
  String get databaseStatusError => 'تعذر تهيئة قاعدة البيانات';

  @override
  String get backButtonTooltip => 'رجوع';

  @override
  String get activationTitle => 'تفعيل تاجرلي';

  @override
  String get activationSubtitle =>
      'التطبيق يعمل بدون إنترنت. انسخ كود الجهاز وأدخل كود التفعيل لتشغيل حساباتك بأمان.';

  @override
  String get activationDeviceCodeLabel => 'كود الجهاز';

  @override
  String get activationCopyCode => 'نسخ الكود';

  @override
  String get activationCodeCopied => 'تم نسخ كود الجهاز';

  @override
  String get activationTokenLabel => 'كود التفعيل';

  @override
  String get activationTokenHint => 'الصق كود التفعيل هنا';

  @override
  String get activationSubmit => 'تفعيل التطبيق';

  @override
  String get activationPending => 'جاري التفعيل...';

  @override
  String get activationInvalidToken =>
      'كود التفعيل غير صحيح أو لا يخص هذا الجهاز.';

  @override
  String get activationPublicKeyMissing =>
      'مفتاح التحقق غير مُعد في هذه النسخة.';

  @override
  String get activationStorageUnavailable =>
      'تعذر الوصول إلى التخزين الآمن على الهاتف.';

  @override
  String get activationRequiredNotice =>
      'التطبيق غير مفعل بعد. أدخل كود التفعيل للمتابعة.';

  @override
  String get dashboardCashOnHand => 'الفلوس اللي معاك';

  @override
  String get dashboardSalesMonth => 'صافي المبيعات';

  @override
  String get dashboardCollections => 'التحصيلات';

  @override
  String get dashboardNetProfit => 'صافي الربح';

  @override
  String get dashboardCustomersDue => 'ليك عند العملاء';

  @override
  String get dashboardSuppliersOwed => 'عليك للموردين';

  @override
  String get dashboardInventoryValue => 'قيمة البضاعة';

  @override
  String get dashboardQuickActions => 'إجراءات سريعة';

  @override
  String get dashboardAddCashFunding => 'إضافة رصيد للخزنة';

  @override
  String get dashboardViewPurchases => 'سجل المشتريات';

  @override
  String get dashboardProductsManage => 'الأصناف والأسعار';

  @override
  String get dashboardComingSoonBadge => 'قريباً';

  @override
  String get dashboardUnavailableNote =>
      'بعض العمليات ستظهر هنا بعد تسجيل أول حركة.';

  @override
  String get dashboardReports => 'التقارير';

  @override
  String get dashboardSettings => 'الإعدادات';

  @override
  String get dashboardToday => 'اليوم';

  @override
  String get dashboardLastCount => 'آخر جرد';

  @override
  String get dashboardCountUnavailable => 'لسه مفيش جرد محفوظ';

  @override
  String get dashboardCountConfirmed => 'تم تأكيد الجرد';

  @override
  String get dashboardCountReview => 'الجرد محتاج مراجعة';

  @override
  String dashboardCountVariance(Object amount) {
    return 'الفرق: $amount';
  }

  @override
  String get dashboardCountAction => 'جرد الفلوس';

  @override
  String get dashboardRecentActivity => 'آخر العمليات';

  @override
  String get dashboardViewStock => 'بضاعة العربية';

  @override
  String get dashboardViewAll => 'عرض الكل';

  @override
  String get dashboardDocumentPurchase => 'شراء';

  @override
  String get dashboardDocumentSale => 'بيع';

  @override
  String get dashboardDocumentCollection => 'تحصيل';

  @override
  String get dashboardDocumentExpense => 'مصروف';

  @override
  String get dashboardDocumentPurchaseReturn => 'مرتجع شراء';

  @override
  String get dashboardDocumentSaleReturn => 'مرتجع بيع';

  @override
  String get dashboardDocumentUnknown => 'عملية';

  @override
  String get dashboardExpenseAndSupply => 'مصروف / توريد';

  @override
  String get dashboardReturnToSupplier => 'مرتجع للمورد';

  @override
  String get dashboardVehicleCount => 'جرد العربية';

  @override
  String get dashboardSaleSubtitle => 'فاتورة بيع';

  @override
  String get dashboardPurchaseSubtitle => 'من المورد';

  @override
  String get dashboardCollectionSubtitle => 'من عميل';

  @override
  String get dashboardExpenseSubtitle => 'مصروف أو توريد';

  @override
  String get dashboardReturnSubtitle => 'بضاعة راجعة';

  @override
  String get dashboardCountSubtitle => 'بضاعة وفلوس';

  @override
  String get chooseAction => 'اختيار';

  @override
  String get changeAction => 'تغيير';

  @override
  String get quickMoneyResultingBalance => 'الرصيد بعد العملية';

  @override
  String get quickMoneySavedLabel => 'المبلغ';

  @override
  String get collectionTitle => 'تحصيل فلوس';

  @override
  String get collectionSelectCustomer => 'اختار العميل';

  @override
  String get collectionCurrentBalance => 'عليه دلوقتي';

  @override
  String get collectionAmount => 'المبلغ اللي اتدفع';

  @override
  String get collectionSaveAction => 'حفظ التحصيل';

  @override
  String collectionSavedSuccess(Object docId) {
    return 'تم حفظ التحصيل رقم $docId';
  }

  @override
  String get supplierPaymentTitle => 'دفع للمورد';

  @override
  String get supplierPaymentSelectSupplier => 'اختار المورد';

  @override
  String get supplierPaymentCurrentBalance => 'عليك للمورد دلوقتي';

  @override
  String get supplierPaymentAmount => 'المبلغ المدفوع';

  @override
  String get supplierPaymentSaveAction => 'حفظ الدفع';

  @override
  String supplierPaymentSavedSuccess(Object docId) {
    return 'تم حفظ دفع المورد رقم $docId';
  }

  @override
  String get accountsTitle => 'الحسابات';

  @override
  String get accountsCustomers => 'العملاء';

  @override
  String get accountsSuppliers => 'الموردين';

  @override
  String get accountsSearchHint => 'ابحث باسم العميل أو المورد...';

  @override
  String get accountsEmptyTitle => 'مفيش حسابات مطابقة';

  @override
  String get accountsEmptyBody => 'أضف عميل أو مورد من خلال العملية المناسبة.';

  @override
  String get accountsCustomerBalance => 'عليه عندك';

  @override
  String get accountsSupplierBalance => 'عليك للمورد';

  @override
  String get accountsNoBalance => 'مفيش رصيد مستحق';

  @override
  String get accountsBalanceAll => 'كل الأرصدة';

  @override
  String get accountsBalanceOutstanding => 'عليه رصيد';

  @override
  String get accountsBalanceZero => 'من غير رصيد';

  @override
  String get accountsAddCustomer => 'عميل جديد';

  @override
  String get accountsAddSupplier => 'مورد جديد';

  @override
  String get accountsEditAction => 'تعديل البيانات';

  @override
  String get accountsPhoneLabel => 'رقم التليفون (اختياري)';

  @override
  String get accountsAddressLabel => 'العنوان (اختياري)';

  @override
  String get accountsCodeLabel => 'الكود';

  @override
  String get accountsSaveCustomer => 'حفظ العميل';

  @override
  String get accountsSaveSupplier => 'حفظ المورد';

  @override
  String get accountsEditTitle => 'تعديل بيانات الحساب';

  @override
  String get accountsCreateTitle => 'إضافة حساب جديد';

  @override
  String get accountsActiveLabel => 'الحساب نشط';

  @override
  String get accountsAddressMissing => 'من غير عنوان مسجل';

  @override
  String get accountsHistoryTitle => 'آخر الحركات';

  @override
  String get accountsHistoryHint =>
      'تفاصيل كشف الحساب والعمليات هتظهر هنا مع اختيار الفترة.';

  @override
  String get operationsTitle => 'كل العمليات';

  @override
  String get operationsAll => 'الكل';

  @override
  String get refreshAction => 'تحديث';

  @override
  String get operationsEmptyTitle => 'مفيش عمليات لسه';

  @override
  String get operationsEmptyBody => 'أي بيع أو شراء أو تحصيل هتلاقيه هنا.';

  @override
  String get operationsSearchHint =>
      'ابحث برقم الفاتورة أو اسم العميل أو المورد...';

  @override
  String get operationsToday => 'النهارده';

  @override
  String get operationsYesterday => 'امبارح';

  @override
  String get operationsWeek => 'الأسبوع';

  @override
  String get operationsMonth => 'الشهر';

  @override
  String get operationsCustomPeriod => 'فترة مخصصة';

  @override
  String get operationsReference => 'المرجع';

  @override
  String get operationsDate => 'التاريخ';

  @override
  String get operationsAmount => 'المبلغ';

  @override
  String get operationsSupplierPayment => 'دفع لمورد';

  @override
  String get errorAmountRequired => 'اختار الطرف واكتب مبلغ أكبر من صفر.';

  @override
  String get expenseTitle => 'تسجيل مصروف';

  @override
  String get expenseCategoryLabel => 'نوع المصروف';

  @override
  String get expenseCategoryEmpty => 'مفيش أنواع مصروف مفعلة';

  @override
  String get expenseAmountLabel => 'المبلغ';

  @override
  String get expenseNoteLabel => 'ملاحظة (اختياري)';

  @override
  String get expenseSaveAction => 'حفظ المصروف';

  @override
  String expenseSavedSuccess(Object docId) {
    return 'تم حفظ المصروف رقم $docId';
  }

  @override
  String get reportsTitle => 'التقارير';

  @override
  String get reportsMonthLabel => 'ملخص الشهر الحالي';

  @override
  String get reportsToday => 'النهارده';

  @override
  String get reportsWeek => 'الأسبوع';

  @override
  String get reportsMonth => 'الشهر';

  @override
  String get reportsCustom => 'مخصص';

  @override
  String get reportsCollections => 'تحصيلات العملاء';

  @override
  String get reportsNetSales => 'صافي المبيعات';

  @override
  String get reportsGrossProfit => 'مجمل الربح';

  @override
  String get reportsExpenses => 'المصروفات';

  @override
  String get reportsNetProfit => 'صافي الربح';

  @override
  String get reportsPeriodMetricsTitle => 'مؤشرات الفترة';

  @override
  String get reportsOperationalTotalsTitle => 'إجماليات العمليات في الفترة';

  @override
  String get reportsCurrentBalancesTitle => 'الأرصدة الحالية وقيمة المخزون';

  @override
  String get reportsPurchases => 'المشتريات';

  @override
  String get reportsReturns => 'مرتجعات البيع';

  @override
  String get reportsCashOnHand => 'النقدية الحالية';

  @override
  String get reportsCustomerDue => 'المستحق عند العملاء';

  @override
  String get reportsSupplierOwed => 'المستحق للموردين';

  @override
  String get reportsInventoryValue => 'قيمة المخزون';

  @override
  String get reportsProductsTitle => 'ربحية الأصناف';

  @override
  String get reportsNoProducts => 'مفيش مبيعات أصناف في الفترة دي.';

  @override
  String get reportsSoldQuantity => 'الكمية المباعة';

  @override
  String get reportsCostOfGoods => 'تكلفة البضاعة المباعة';

  @override
  String get reconciliationTitle => 'المراجعة والجرد';

  @override
  String get reconciliationStockTitle => 'جرد البضاعة';

  @override
  String get reconciliationStockHint =>
      'سيب الخانة فاضية لو الصنف لسه ما اتعدش.';

  @override
  String get reconciliationCashTitle => 'جرد الخزنة';

  @override
  String get reconciliationExpectedCash => 'المتوقع في الخزنة';

  @override
  String get reconciliationActualCash => 'الموجود فعلاً';

  @override
  String get reconciliationSaveStock => 'حفظ جرد البضاعة';

  @override
  String get reconciliationSaveCash => 'حفظ جرد الخزنة';

  @override
  String reconciliationSaved(Object docId) {
    return 'تم حفظ الجرد للمراجعة رقم $docId';
  }

  @override
  String get reconciliationNoStock => 'مفيش أصناف لها رصيد موجب حالياً.';

  @override
  String get reconciliationReviewHint =>
      'الحفظ يسجل لقطة للمراجعة ولا يغير الرصيد تلقائياً.';

  @override
  String get reconciliationAddCatalogItem => 'إضافة صنف من الكتالوج';

  @override
  String get reconciliationCatalogSearch => 'ابحث عن صنف';

  @override
  String get reconciliationCatalogSearchHint =>
      'اكتب اسم الصنف أو الكود لإضافته للجرد.';

  @override
  String get reconciliationCatalogEmpty => 'مفيش صنف مطابق.';

  @override
  String get reconciliationReadyToConfirm => 'اللقطة جاهزة للمراجعة والتسوية.';

  @override
  String get reconciliationConfirm => 'اعتماد التسوية';

  @override
  String get reconciliationConfirmed => 'تم اعتماد التسوية وتحديث الرصيد.';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsActivationTitle => 'حالة التفعيل';

  @override
  String get settingsActivationActive => 'التطبيق مفعل على الجهاز';

  @override
  String get settingsActivationInactive => 'التطبيق محتاج تفعيل قبل الاستخدام';

  @override
  String get settingsReports => 'التقارير';

  @override
  String get settingsReconciliation => 'المراجعة والجرد';

  @override
  String get settingsBackupTitle => 'النسخ الاحتياطي';

  @override
  String get settingsBackupBody => 'إنشاء واستعادة نسخة مشفرة من بياناتك.';

  @override
  String get settingsBackupSchedule => 'نسخة تلقائية يومياً على أندرويد';

  @override
  String get settingsLockTitle => 'حماية التطبيق';

  @override
  String get settingsLockEnabled => 'قفل التطبيق مفعل';

  @override
  String get settingsLockDisabled => 'قفل التطبيق غير مفعل';

  @override
  String get settingsVersionTitle => 'إصدار التطبيق';

  @override
  String get diagnosticsShareAction => 'مشاركة تقرير الأعطال';

  @override
  String get diagnosticsShareHint => 'إرسال ملف تشخيصي للدعم الفني';

  @override
  String get diagnosticsSharedSuccess => 'تم فتح خيارات مشاركة التقرير.';

  @override
  String get diagnosticsAndroidOnly =>
      'مشاركة التقرير متاحة من جهاز أندرويد فقط حالياً.';

  @override
  String get diagnosticsExportFailed =>
      'تعذر تجهيز تقرير الأعطال. حاول مرة أخرى.';

  @override
  String get lockSetupTitle => 'تفعيل قفل التطبيق';

  @override
  String get lockTitle => 'التطبيق مقفول';

  @override
  String get lockPinLabel => 'الرقم السري';

  @override
  String get lockConfirmPinLabel => 'تأكيد الرقم السري';

  @override
  String get lockTimeoutLabel => 'القفل بعد غيابك';

  @override
  String get lockMinutesLabel => 'دقيقة';

  @override
  String get lockUnlockAction => 'فتح التطبيق';

  @override
  String get lockSaveAction => 'حفظ الحماية';

  @override
  String get lockDisableAction => 'إلغاء القفل';

  @override
  String get lockPinInvalid => 'الرقم السري غير صحيح';

  @override
  String get backupTitle => 'النسخ الاحتياطي';

  @override
  String get backupSubtitle =>
      'النسخة مشفرة وقابلة للاستعادة على جهاز آخر بكلمة الاسترداد.';

  @override
  String get backupCreateAction => 'إنشاء نسخة احتياطية';

  @override
  String get backupSetRecoverySecretTitle => 'تعيين كلمة استرداد النسخة';

  @override
  String get backupRecoverySecretTitle => 'كلمة استرداد النسخة';

  @override
  String get backupSaveSecretAction => 'حفظ كلمة الاسترداد';

  @override
  String get backupPreviewAction => 'فحص النسخة';

  @override
  String get backupSecretLabel => 'كلمة الاسترداد (12 حرفاً على الأقل)';

  @override
  String get backupSavedSuccess => 'تم حفظ النسخة في المكان الذي اخترته.';

  @override
  String get backupShareHint =>
      'النسخة اتعملت داخل التطبيق. اختار مشاركة من جهاز أندرويد لحفظها خارج التطبيق.';

  @override
  String get backupShareAction => 'مشاركة آخر نسخة';

  @override
  String get backupSharedSuccess => 'تم فتح خيارات المشاركة.';

  @override
  String get backupAndroidOnly =>
      'اختيار الملفات متاح على جهاز أندرويد فقط حالياً.';

  @override
  String get backupHistoryTitle => 'سجل النسخ';

  @override
  String get backupHistoryEmpty => 'لسه مفيش نسخ احتياطية ناجحة.';

  @override
  String get backupAutomaticLabel => 'نسخة تلقائية';

  @override
  String get backupManualLabel => 'نسخة يدوية';

  @override
  String get backupInvalidLabel =>
      'النسخة غير صالحة أو كلمة الاسترداد غير متاحة';

  @override
  String get backupSizeLabel => 'حجم النسخة';

  @override
  String get backupRecoveryNote =>
      'احتفظ بكلمة الاسترداد خارج الهاتف. من غيرها لا يمكن فك تشفير النسخة على جهاز جديد.';

  @override
  String get restoreAction => 'استعادة نسخة احتياطية';

  @override
  String get restoreConfirmTitle => 'تأكيد استعادة البيانات';

  @override
  String get restoreConfirmBody =>
      'سيتم فحص النسخة أولاً، مع الاحتفاظ بنسخة قابلة للاسترجاع من البيانات الحالية قبل الاستبدال.';

  @override
  String get restoreConfirmAction => 'استعادة الآن';

  @override
  String get restoreSuccess => 'تمت استعادة البيانات بعد فحص النسخة.';

  @override
  String get backupSecretTooShort =>
      'كلمة الاسترداد لازم تكون 12 حرفاً على الأقل.';

  @override
  String get backupRecoverySecretRequired =>
      'عيّن كلمة استرداد قبل إنشاء نسخة يدوية.';

  @override
  String get backupRecoverySecretAlreadyConfigured =>
      'كلمة الاسترداد اتحددت قبل كده.';

  @override
  String get backupWrongSecret => 'كلمة الاسترداد غير صحيحة أو النسخة اتعدلت.';

  @override
  String get backupCorrupted => 'ملف النسخة ناقص أو تالف.';

  @override
  String get backupUnsupportedVersion => 'إصدار ملف النسخة أحدث من التطبيق.';

  @override
  String get backupNewerSchema => 'النسخة محتاجة إصدار أحدث من التطبيق.';

  @override
  String get restoreFailed => 'الاستعادة فشلت، وبياناتك الحالية لم تتغير.';

  @override
  String get lockThrottled => 'محاولات كثيرة. جرّب بعد 30 ثانية.';

  @override
  String get productsTitle => 'البضاعة والأصناف';

  @override
  String get productsSearchHint => 'ابحث باسم الصنف أو الكود...';

  @override
  String get productsEmptyTitle => 'لا توجد أصناف بعد';

  @override
  String get productsEmptyBody => 'أضف أول صنف لتبدأ تسجيل فواتير الشراء.';

  @override
  String get productsAddAction => 'صنف جديد';

  @override
  String get productCreateTitle => 'إضافة صنف جديد';

  @override
  String get productEditTitle => 'تعديل الصنف';

  @override
  String get productCodeLabel => 'كود الصنف';

  @override
  String get productCodeHint => 'مثال: P-101';

  @override
  String get productNameLabel => 'اسم الصنف';

  @override
  String get productNameHint => 'مثال: زيت طعام 1 لتر';

  @override
  String get productUnitLabel => 'الوحدة الأساسية';

  @override
  String get productUnitHint => 'مثال: قطعة، كرتونة، كيلو';

  @override
  String get productPurchasePriceLabel => 'سعر الشراء الحالي';

  @override
  String get productSalePriceLabel => 'سعر البيع (اختياري)';

  @override
  String get productSaveAction => 'حفظ الصنف';

  @override
  String productSavedMessage(String name) {
    return 'تم حفظ الصنف $name';
  }

  @override
  String get productRequiredName => 'اكتب اسم الصنف';

  @override
  String get productRequiredCode => 'اكتب كود الصنف';

  @override
  String get productRequiredUnit => 'اكتب الوحدة الأساسية';

  @override
  String get productLatestPricePrefix => 'آخر شراء:';

  @override
  String get productNoPriceYet => 'لم يُحدد سعر شراء';

  @override
  String get productStockPrefix => 'المتاح:';

  @override
  String get productUnitsTitle => 'الوحدات';

  @override
  String get productBaseUnitLabel => 'الوحدة الأساسية';

  @override
  String get productPricesTitle => 'شرائح الأسعار';

  @override
  String get productMovementsTitle => 'آخر حركات المخزون';

  @override
  String get productMovementsEmpty => 'مفيش حركات مخزون مسجلة';

  @override
  String get purchaseTitle => 'فاتورة شراء جديدة';

  @override
  String get purchaseSupplierBalanceLabel => 'عليه للمورد';

  @override
  String get purchaseSelectSupplier => 'اختر المورد';

  @override
  String get purchaseChangeSupplier => 'تغيير المورد';

  @override
  String get purchaseSupplierRequired => 'اختر المورد أولاً';

  @override
  String get purchaseQuickAddSupplier => 'مورد جديد';

  @override
  String get supplierNameLabel => 'اسم المورد';

  @override
  String get supplierPhoneLabel => 'رقم التليفون (اختياري)';

  @override
  String get supplierSaveAction => 'حفظ المورد';

  @override
  String get supplierSearchHint => 'ابحث باسم المورد...';

  @override
  String get suppliersEmptyTitle => 'لا يوجد موردون بعد';

  @override
  String get suppliersEmptyBody => 'أضف مورداً جديداً لاختياره في الفاتورة.';

  @override
  String get purchaseAddLine => 'إضافة صنف للفاتورة';

  @override
  String get purchaseLinesEmpty => 'لم تُضف أصناف بعد. اضغط لإضافة صنف.';

  @override
  String get purchaseUnitPriceLabel => 'سعر الشراء';

  @override
  String get purchaseBonusLabel => 'بونص (اختياري)';

  @override
  String get purchaseBonusInputLabel => 'بونص';

  @override
  String get purchaseRemoveLineTooltip => 'حذف الصنف من الفاتورة';

  @override
  String get purchaseDiscountSection => 'الخصم على الفاتورة';

  @override
  String get purchaseDiscountNone => 'بدون خصم';

  @override
  String get purchaseDiscountFixed => 'مبلغ ثابت';

  @override
  String get purchaseDiscountPercent => 'نسبة %';

  @override
  String get purchaseDiscountValueLabel => 'قيمة الخصم';

  @override
  String get purchasePaymentSection => 'طريقة الدفع';

  @override
  String get paymentCashFull => 'كاش بالكامل';

  @override
  String get paymentCreditFull => 'آجل بالكامل';

  @override
  String get paymentPartial => 'دفع جزء';

  @override
  String get purchasePaidAmountLabel => 'المبلغ المدفوع للمورد';

  @override
  String get purchaseGrossLabel => 'الإجمالي قبل الخصم';

  @override
  String get purchaseLineTotalLabel => 'الإجمالي';

  @override
  String get purchaseNetLabel => 'صافي الفاتورة';

  @override
  String get purchaseRemainingLabel => 'المتبقي للمورد';

  @override
  String get purchaseSaveAction => 'حفظ الفاتورة';

  @override
  String purchaseSavedSuccess(String docId) {
    return 'تم حفظ فاتورة الشراء رقم $docId';
  }

  @override
  String get purchaseInsufficientCashTitle => 'الفلوس اللي معاك غير كافية';

  @override
  String get purchaseInsufficientCashBody =>
      'الرصيد المتاح في الخزنة أقل من المبلغ المدفوع. يمكنك إضافة تمويل للخزنة أو الدفع آجلاً / بجزء أقل.';

  @override
  String get cashFundingTitle => 'إضافة رصيد للخزنة';

  @override
  String get cashFundingSourceOwner => 'رأس مال من المالك';

  @override
  String get cashFundingSourceBorrowing => 'تمويل / سلفة';

  @override
  String get cashFundingAmountLabel => 'المبلغ المضاف';

  @override
  String get cashFundingSaveAction => 'إضافة للخزنة';

  @override
  String get cashFundingSuccess => 'تمت إضافة الرصيد للخزنة بنجاح';

  @override
  String get saleTitle => 'بيع جديد';

  @override
  String get saleDraftLabel => 'مسودة — اليوم';

  @override
  String get saleSelectCustomer => 'عميل نقدي بدون حساب';

  @override
  String get saleChangeCustomer => 'تغيير';

  @override
  String get saleQuickAddCustomer => 'عميل جديد';

  @override
  String get customerNameLabel => 'اسم العميل';

  @override
  String get customerPhoneLabel => 'رقم التليفون (اختياري)';

  @override
  String get customerSaveAction => 'حفظ العميل';

  @override
  String get customerSearchHint => 'ابحث باسم العميل...';

  @override
  String get customersEmptyTitle => 'لا يوجد عملاء بعد';

  @override
  String get customersEmptyBody => 'أضف عميلاً جديداً لاختياره في الفاتورة.';

  @override
  String get salePriceListLabel => 'قائمة الأسعار';

  @override
  String get salePriceListUnavailable => 'لا توجد قائمة أسعار مفعلة';

  @override
  String get saleAddLine => 'إضافة صنف للفاتورة';

  @override
  String get saleSearchHint => 'أضف صنف بالاسم أو الكود...';

  @override
  String get saleAvailablePrefix => 'المتاح:';

  @override
  String get saleUnitPriceLabel => 'السعر';

  @override
  String get saleLineTotalLabel => 'المجموع';

  @override
  String get saleDiscountSection => 'خصم على الفاتورة';

  @override
  String get saleDiscountNone => 'بدون خصم';

  @override
  String get saleDiscountFixed => 'مبلغ ثابت';

  @override
  String get saleDiscountPercent => 'نسبة %';

  @override
  String get saleDiscountValueLabel => 'قيمة الخصم';

  @override
  String get salePaymentSection => 'طريقة الدفع';

  @override
  String get salePaidNowLabel => 'دفع كام دلوقتي؟';

  @override
  String get saleAmountDueLabel => 'المتبقي من الفاتورة';

  @override
  String get saleNetSummaryLabel => 'صافي الفاتورة';

  @override
  String get salePaidSummaryLabel => 'المدفوع من العميل';

  @override
  String get saleRemainingSummaryLabel => 'المتبقي على العميل';

  @override
  String get saleSaveAction => 'حفظ الفاتورة';

  @override
  String saleSavedSuccess(Object docId) {
    return 'تم حفظ فاتورة البيع رقم $docId';
  }

  @override
  String get saleCustomerBalanceAfter => 'إجمالي عليه بعد البيع';

  @override
  String get saleCustomerBalanceBefore => 'عليه قبل البيع';

  @override
  String get saleNoPriceLists => 'جهّز قائمة أسعار من الإعدادات أولاً.';

  @override
  String get returnTitleSupplier => 'مرتجع للمورد';

  @override
  String get returnTitleCustomer => 'مرتجع من عميل';

  @override
  String get returnSubtitleSupplier => 'يخصم من البضاعة ومن حساب المورد';

  @override
  String get returnSubtitleCustomer => 'يرجع للبضاعة ويُسوى مع حساب العميل';

  @override
  String get returnSupplierTab => 'مرتجع للمورد';

  @override
  String get returnCustomerTab => 'مرتجع من عميل';

  @override
  String get returnSelectSource => 'اختيار الفاتورة الأصلية';

  @override
  String get returnSourceReference => 'رقم الفاتورة';

  @override
  String returnPurchaseReference(String id) {
    return 'فاتورة شراء رقم $id';
  }

  @override
  String returnSaleReference(String id) {
    return 'فاتورة بيع رقم $id';
  }

  @override
  String get returnChangeSource => 'تغيير';

  @override
  String get returnSourceSearchHint => 'ابحث برقم الفاتورة...';

  @override
  String get returnSourcesEmptyTitle => 'لا توجد فواتير مؤهلة للإرجاع';

  @override
  String get returnSourcesEmptyBody => 'سجّل فاتورة شراء أو بيع أولاً.';

  @override
  String get returnAllAction => 'إرجاع كل البضاعة المتاحة';

  @override
  String get returnEligibleTitle => 'البضاعة المتاحة للإرجاع';

  @override
  String get returnAvailablePrefix => 'المتاح:';

  @override
  String get returnUnitCostPrefix => 'السعر:';

  @override
  String get returnQuantityLabel => 'الكمية';

  @override
  String get returnCashRefundLabel => 'استلمت فلوس كاش؟';

  @override
  String get returnCashRefundHint => 'لو مش معلم، هيتخصم من حساب الطرف الآخر';

  @override
  String get returnSupplierSettlementLabel => 'تسوية المرتجع';

  @override
  String get returnSupplierCredit => 'على حساب المورد';

  @override
  String get returnCashRefund => 'استرداد كاش';

  @override
  String get returnCustomerCredit => 'على حساب العميل';

  @override
  String get returnSaveAction => 'حفظ المرتجع';

  @override
  String returnSavedSuccess(Object docId) {
    return 'تم حفظ المرتجع رقم $docId';
  }

  @override
  String get returnSourceRequired => 'اختار الفاتورة الأصلية أولاً';

  @override
  String get returnLineRequired => 'اكتب كمية واحدة على الأقل للإرجاع';

  @override
  String get returnProductUnavailable => 'الصنف غير متاح حالياً.';

  @override
  String get returnValueSummaryLabel => 'قيمة المرتجع';

  @override
  String get returnPaidSummaryLabel => 'المسترد كاش';

  @override
  String get returnRemainingSummaryLabel => 'على الحساب';

  @override
  String get purchasesHistoryTitle => 'سجل فواتير الشراء';

  @override
  String get purchasesEmptyTitle => 'لا توجد فواتير شراء بعد';

  @override
  String get purchasesEmptyBody =>
      'ابدأ بتسجيل أول فاتورة شراء من الزر بالأسفل.';

  @override
  String get purchaseDetailTitle => 'تفاصيل فاتورة الشراء';

  @override
  String get purchaseDetailDocCode => 'رقم المستند:';

  @override
  String get purchaseDetailDate => 'التاريخ:';

  @override
  String get purchaseDetailLines => 'الأصناف';

  @override
  String get purchaseDetailQty => 'الكمية:';

  @override
  String get purchaseDetailBonus => 'بونص:';

  @override
  String get purchaseDetailUnitPrice => 'السعر:';

  @override
  String get purchaseDetailLineNet => 'الإجمالي:';

  @override
  String get errorInsufficientCash =>
      'الفلوس اللي معاك غير كافية لإتمام الدفع.';

  @override
  String get errorInsufficientStock => 'الكمية المتاحة في المخزون غير كافية.';

  @override
  String get errorIdempotencyConflict =>
      'رقم العملية مستخدم ببيانات مختلفة. افتح فاتورة جديدة.';

  @override
  String get errorSupplierUnavailable => 'المورد المختار غير متاح حالياً.';

  @override
  String get errorProductUnavailable => 'الصنف المختار غير متاح حالياً.';

  @override
  String get errorUnitUnavailable => 'الوحدة المختارة غير معرفة لهذا الصنف.';

  @override
  String get errorLocationUnavailable => 'موقع المخزون الافتراضي غير متاح.';

  @override
  String get errorPurchaseNetZero => 'صافي الفاتورة يجب أن يكون أكبر من صفر.';

  @override
  String get errorPurchasePaidInvalid =>
      'المبلغ المدفوع غير صحيح أو أكبر من صافي الفاتورة.';

  @override
  String get errorPurchaseDiscountInvalid => 'قيمة الخصم غير صالحة.';

  @override
  String get errorSaleNetZero => 'صافي فاتورة البيع يجب أن يكون أكبر من صفر.';

  @override
  String get errorSaleDiscountInvalid => 'قيمة خصم البيع غير صالحة.';

  @override
  String get errorPriceListUnavailable => 'قائمة الأسعار المطلوبة غير متاحة.';

  @override
  String get errorReturnSourceRequired => 'اختار الفاتورة الأصلية الأول.';

  @override
  String get errorReturnLineRequired => 'اكتب كمية واحدة على الأقل للإرجاع.';

  @override
  String get errorGenericAction =>
      'تعذر تنفيذ العملية. بياناتك محفوظة، حاول مرة أخرى.';
}
