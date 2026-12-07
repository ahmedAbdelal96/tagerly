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
}
