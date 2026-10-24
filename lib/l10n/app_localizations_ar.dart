// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'منبه الأدوية';

  @override
  String get today => 'اليوم';

  @override
  String get medications => 'أدويتي';

  @override
  String get inventory => 'المخزون';

  @override
  String get settings => 'الإعدادات';

  @override
  String get myMedications => 'قائمة أدويتي';

  @override
  String get addMedication => 'إضافة دواء جديد';

  @override
  String get editMedication => 'تعديل بيانات الدواء';

  @override
  String get saveMedication => 'حفظ الدواء';

  @override
  String get updateMedication => 'تحديث الدواء';

  @override
  String get medicationName => 'اسم الدواء';

  @override
  String get medicationNameRequired => 'برجاء كتابة اسم الدواء';

  @override
  String get form => 'الشكل المفهوم (قرص، شراب...)';

  @override
  String get strength => 'التركيز (مثلاً 500 ملجم)';

  @override
  String get doseAmount => 'مقدار الجرعة';

  @override
  String get doseUnit => 'وحدة الجرعة (قرص، مل...)';

  @override
  String get scheduleBuilder => 'تحديد مواعيد التنبيه';

  @override
  String get scheduleType => 'نظام المواعيد';

  @override
  String get selectedDatesSchedule => 'مواعيد بتاريخ ووقت محددين';

  @override
  String get recurringSchedule => 'نظام متكرر';

  @override
  String get selectedOccurrences => 'المواعيد المحددة';

  @override
  String get additionalOccurrences => 'مواعيد إضافية';

  @override
  String get addOccurrence => 'إضافة موعد';

  @override
  String get noSelectedOccurrences => 'لم تتم إضافة مواعيد بعد';

  @override
  String get removeOccurrence => 'حذف الموعد';

  @override
  String get upcomingDosesHeading => 'جرعات اليوم';

  @override
  String get noMedicationsYet => 'لم تضف أي دواء بعد';

  @override
  String get noSearchResults => 'لا توجد نتائج مطابقة';

  @override
  String get searchMedications => 'ابحث عن دواء';

  @override
  String get deleteMedication => 'حذف الدواء';

  @override
  String get deleteMedicationConfirmation =>
      'هل تريد حذف هذا الدواء وكل مواعيده المسجلة؟';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get medicationUnavailable => 'دواء غير متاح';

  @override
  String get previousDay => 'اليوم السابق';

  @override
  String get nextDay => 'اليوم التالي';

  @override
  String get invalidDoseAmount => 'أدخل مقدار جرعة صحيحاً أكبر من صفر';

  @override
  String get reminderScheduleUpdateFailed =>
      'تم حفظ الدواء، لكن تعذّر تحديث مواعيد التنبيه';

  @override
  String get todayRegister => 'دفتر جرعات اليوم';

  @override
  String doseTakenCount(Object taken, Object total) {
    return '$taken من $total جرعات تم تناولها';
  }

  @override
  String get dailyTimes => 'يومياً في أوقات محددة';

  @override
  String get specificWeekdays => 'أيام محددة في الأسبوع';

  @override
  String get everyXHours => 'كل عدد ساعات محدد';

  @override
  String get everyXDays => 'كل عدد أيام محدد';

  @override
  String get cyclePattern => 'نظام دوري (أيام أخذ وأيام توقف)';

  @override
  String get asNeeded => 'عند الحاجة فقط (بدون منبه)';

  @override
  String get doseTimes => 'أوقات الجرعات';

  @override
  String get addTime => 'إضافة موعد';

  @override
  String get firstDoseTime => 'موعد أول جرعة';

  @override
  String get repeatEvery => 'تكرار كل';

  @override
  String get hours => 'ساعات';

  @override
  String get days => 'أيام';

  @override
  String get daysOn => 'أيام التناول';

  @override
  String get daysOff => 'أيام التوقف';

  @override
  String get minHoursBetweenDoses => 'أقل عدد ساعات بين الجرعات';

  @override
  String get startDate => 'تاريخ البداية';

  @override
  String get endDate => 'تاريخ النهاية (اختياري)';

  @override
  String get noEndDate => 'مستمر (بدون تاريخ نهاية)';

  @override
  String get livePreview => 'معاينة الجرعات الـ 5 القادمة';

  @override
  String get asNeededNote =>
      'عند الحاجة: لا يوجد منبه تلقائي، يتم تسجيل الجرعة عند تناولها.';

  @override
  String get noUpcomingDoses => 'لا توجد جرعات قادمة في النطاق الحالي.';

  @override
  String get optionalConfig => 'إعدادات إضافية (اختيارية)';

  @override
  String get criticalMedication => 'دواء هام جداً (حرج)';

  @override
  String get criticalMedicationSub =>
      'يستخدم أعلى درجة تنبيه لضمان سماع المنبه حتى في الوضع الصامت';

  @override
  String get currentStock => 'الكمية المتوفرة حالياً';

  @override
  String get lowStockThreshold => 'حد التنبيه عند نقص الكمية';

  @override
  String get notes => 'ملاحظات أو تعليمات خاصة';

  @override
  String get photoPath => 'مسار أو رابط صورة الدواء';

  @override
  String get savedSuccessfully => 'تم حفظ الدواء بنجاح!';

  @override
  String get saveFailed => 'فشل الحفظ';

  @override
  String get inventoryAndStock => 'مخزون الأدوية';

  @override
  String get editStock => 'تعديل الكمية';

  @override
  String get saveStock => 'حفظ الكمية';

  @override
  String get cancel => 'إلغاء';

  @override
  String get noInventory => 'لا توجد أدوية في المخزون حالياً.';

  @override
  String get noInventorySub => 'يمكنك إضافة كمية الدواء عند إضافته أو تعديله.';

  @override
  String get appPreferences => 'تفضيلات التطبيق';

  @override
  String get language => 'اللغة';

  @override
  String get useArabicDigits => 'استخدام الأرقام العربية (١٢٣)';

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get alarmsAndReliability => 'المنبه وضمان التنبيه';

  @override
  String get alarmSound => 'صوت المنبه';

  @override
  String get alarmSoundDefault => 'صوت المنبه الافتراضي للجهاز';

  @override
  String get alarmSoundUpdated => 'تم تحديث صوت المنبه';

  @override
  String get editDoseTime => 'اضغط لتغيير وقت الجرعة';

  @override
  String get removeDoseTime => 'حذف وقت الجرعة';

  @override
  String get timeAlreadyAdded => 'وقت الجرعة ده مضاف بالفعل';

  @override
  String get reliabilityChecklist => 'فحص سلامة المنبه';

  @override
  String get reliabilityChecklistSub =>
      'التأكد من إعدادات البطارية وصلاحيات الأندرويد';

  @override
  String get lockScreenPrivacy => 'الخصوصية على شاشة القفل';

  @override
  String get lockScreenPrivacySub =>
      'إخفاء أسماء الأدوية في إشعارات شاشة القفل';

  @override
  String get reportsAndExport => 'التقارير والتصدير';

  @override
  String get adherenceReports => 'تقرير الالتزام بالجرعات';

  @override
  String get adherenceReportsSub => 'عرض الإحصائيات وتصدير تقرير PDF للطبيب';

  @override
  String get cloudSync => 'المزامنة ومتابعة المريض';

  @override
  String get cloudSyncSub => 'مزامنة البيانات مع الطبيب أو مقدم الرعاية';

  @override
  String get medicalDisclaimer => 'إخلاء المسؤولية الطبية';

  @override
  String get disclaimerText =>
      'تنبيه هام: هذا التطبيق هو أداة للتذكير فقط ولا يقدم استشارات طبية. يرجى دائماً مراجعة طبيبك المعالج بخصوص جرعات وأوقات الأدوية.';

  @override
  String get taken => 'تم التناول';

  @override
  String get skip => 'تخطي';

  @override
  String get snooze => 'غفوة';

  @override
  String get missed => 'فائتة';

  @override
  String get pending => 'قادمة';

  @override
  String get nextDose => 'الجرعة القادمة';

  @override
  String get dailyProgress => 'نسبة الالتزام اليوم';

  @override
  String get noDosesToday => 'لا توجد جرعات مجدولة اليوم.';

  @override
  String get greetingMorning => 'صباح الخير';

  @override
  String get greetingAfternoon => 'مساء الخير';

  @override
  String get greetingEvening => 'مساء الخير';

  @override
  String get remindersDelayed => 'قد تتأخر الإشعارات';

  @override
  String get batterySettingsAttention =>
      'تحتاج إعدادات البطارية أو المنبه إلى ضبط.';

  @override
  String get notificationsNeedAttention =>
      'اسمح بالإشعارات حتى تصلك التذكيرات.';

  @override
  String get exactAlarmsNeedAttention =>
      'اسمح بالمنبهات الدقيقة لتصلك التذكيرات في موعدها.';

  @override
  String get batteryOptimizationNeedAttention =>
      'اسمح بعمل التطبيق في الخلفية لتقليل التأخير.';

  @override
  String get notificationsAllowed => 'السماح بالإشعارات';

  @override
  String get notificationsPermissionDescription =>
      'مطلوبة لعرض تذكيرات الدواء وتشغيل صوتها.';

  @override
  String get exactAlarmsAllowed => 'السماح بالمنبهات الدقيقة';

  @override
  String get exactAlarmsPermissionDescription =>
      'مطلوبة لوصول التذكيرات في مواعيدها المحددة.';

  @override
  String get fullScreenAlarmsAllowed => 'السماح بظهور المنبه بملء الشاشة';

  @override
  String get fullScreenAlarmsDescription =>
      'تسمح للتنبيه بعرض شاشة الجرعة فوق شاشة القفل.';

  @override
  String get backgroundActivityAllowed => 'السماح بالعمل في الخلفية';

  @override
  String get backgroundActivityDescription =>
      'تساعد Android على إرسال التذكيرات والتطبيق مغلق.';

  @override
  String get reliabilityCheckFailed =>
      'تعذر فحص إعدادات التذكير. راجع إعدادات الجهاز وحاول مرة أخرى.';

  @override
  String get refreshStatus => 'تحديث الحالة';

  @override
  String get testReminderTitle => 'تذكير تجريبي';

  @override
  String get testReminderBody => 'تم إعداد المنبه التجريبي.';

  @override
  String get testAlarmScheduled =>
      'تم ضبط منبه تجريبي بعد 10 ثوانٍ. اقفل الشاشة لتجربته.';

  @override
  String get chooseLanguage => 'اختر لغة التطبيق';

  @override
  String get chooseLanguageDescription =>
      'يمكنك تغيير اللغة لاحقًا من الإعدادات.';

  @override
  String get onboardingAlarmTitle => 'يمكن أن يرن التذكير كمنبّه';

  @override
  String get onboardingAlarmDescription =>
      'عندما يسمح Android بذلك، يمكن للتذكير فتح الشاشة وإظهار اسم الدواء والجرعة.';

  @override
  String get onboardingScheduleTitle => 'اختر مواعيد تناسبك';

  @override
  String get onboardingScheduleDescription =>
      'حدد أوقاتًا يومية أو أيامًا معينة أو فترات أو تواريخ مستقلة لكل دواء.';

  @override
  String get onboardingTrackTitle => 'اعرف جرعاتك المستحقة اليوم';

  @override
  String get onboardingTrackDescription =>
      'سجّل الجرعة كمأخوذة أو أجّلها أو تخطّها. يظل جدولك محفوظًا على هذا الجهاز.';

  @override
  String get getStarted => 'ابدأ الاستخدام';

  @override
  String get next => 'التالي';

  @override
  String get continueLabel => 'متابعة';

  @override
  String get alarmSetupTitle => 'إعداد منبهات الدواء';

  @override
  String get alarmSetupExplanation =>
      'سيطلب Android السماح بالإشعارات والمنبهات الدقيقة وفتح التنبيه بملء الشاشة. اسمح بها لتصل التذكيرات في موعدها وتظهر فوق شاشة القفل عندما يدعم الجهاز ذلك.';

  @override
  String get alarmSetupIncomplete =>
      'لم يكتمل الإعداد. يمكنك مراجعة صلاحيات المنبه من الإعدادات.';

  @override
  String get doseAlertTitle => 'موعد جرعة الدواء';

  @override
  String doseAtTime(String time) {
    return 'موعدها $time';
  }

  @override
  String get alarmDoseUnavailable =>
      'تعذر تحميل تفاصيل الجرعة. ارجع إلى التطبيق وراجع جدولك.';

  @override
  String get doseTakenConfirmation => 'تم تسجيل الجرعة كمأخوذة.';

  @override
  String get doseSnoozedConfirmation => 'تم تأجيل التذكير.';

  @override
  String get alarmActionFailed => 'تعذر تحديث الجرعة. حاول مرة أخرى.';

  @override
  String get todaySummaryHeading => 'جرعات اليوم';

  @override
  String get fix => 'إصلاح';

  @override
  String get ok => 'جيد';

  @override
  String get appFullyReliable => 'التطبيق يعمل بكفاءة عالية';

  @override
  String get allPermissionsConfigured =>
      'جميع الصلاحيات والإعدادات مضبوطة بشكل صحيح.';

  @override
  String get reliabilityActionRequired => 'مطلوب ضبط بعض الصلاحيات';

  @override
  String get permissionsMissing =>
      'بعض الصلاحيات مفقودة، قد يقوم النظام بكتم المنبه.';

  @override
  String get testAlarm => 'تجربة المنبه (بعد 10 ثوانٍ)';

  @override
  String get backgroundSettingsGuide => 'دليل ضبط إعدادات الجهاز';

  @override
  String get detectedManufacturer => 'نوع جهازك المسجل';

  @override
  String get manufacturerInstructions => 'تعليمات خاصة بنوع جهازك';
}
