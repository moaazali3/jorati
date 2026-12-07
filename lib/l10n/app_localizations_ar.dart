// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'جرعتي';

  @override
  String get today => 'اليوم';

  @override
  String get appointments => 'المواعيد';

  @override
  String get caregivers => 'المرافقون';

  @override
  String get viewAll => 'عرض الكل';

  @override
  String get nextStep => 'متابعة';

  @override
  String get medicationDetailsStep => 'بيانات الدواء';

  @override
  String get scheduleStep => 'المواعيد والتنبيهات';

  @override
  String get caregiverPageTitle => 'المرافقون';

  @override
  String get caregiverImageDescription =>
      'مرافق يساعد شخصًا أكبر سنًا في تنظيم أدويته';

  @override
  String get doseImageDescription => 'علبة تنظيم الحبوب ومستلزمات الدواء';

  @override
  String get syncNow => 'مزامنة الآن';

  @override
  String get inviteCaregiver => 'دعوة مرافق';

  @override
  String get caregiverInviteDescription =>
      'أنشئ رمز دعوة للتواصل مع شخص يساعدك في متابعة روتين أدويتك.';

  @override
  String get inviteCode => 'رمز الدعوة';

  @override
  String get generateInviteCode => 'إنشاء رمز دعوة';

  @override
  String get generatingInviteCode => 'جارٍ إنشاء الرمز…';

  @override
  String get codeCopied => 'تم نسخ رمز الدعوة';

  @override
  String get noLinkedCaregivers => 'لا يوجد مرافقون مرتبطون بعد';

  @override
  String get caregiverConnectionHelp => 'سيظهر المرافقون هنا عند توفر الخدمة.';

  @override
  String get recentCaregiverAlerts => 'تنبيهات المرافقين الأخيرة';

  @override
  String get noCaregiverAlerts => 'لا توجد تنبيهات للمرافقين بعد';

  @override
  String get caregiverAlertsHelp =>
      'ستظهر التنبيهات هنا عند توفر إشعارات المرافقين.';

  @override
  String get inviteGenerationFailed => 'تعذّر إنشاء رمز الدعوة';

  @override
  String get cloudSyncComplete => 'اكتملت المزامنة';

  @override
  String get cloudSyncFailed => 'تعذّرت المزامنة';

  @override
  String get medications => 'أدويتي';

  @override
  String get inventory => 'المخزون';

  @override
  String get editStock => 'تعديل الكمية';

  @override
  String get settings => 'الإعدادات';

  @override
  String get myMedications => 'قائمة أدويتي';

  @override
  String get addMedication => 'إضافة دواء جديد';

  @override
  String get editMedication => 'تعديل بيانات الدواء';

  @override
  String get save => 'حفظ';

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
  String get medicationFormPrompt => 'اختَر شكل الدواء';

  @override
  String get doseUnitPrompt => 'اختَر وحدة قياس الجرعة';

  @override
  String get formTablet => 'قرص';

  @override
  String get formCapsule => 'كبسولة';

  @override
  String get formSyrup => 'شراب';

  @override
  String get formDrops => 'نقط';

  @override
  String get formInhaler => 'بخاخ';

  @override
  String get formInjection => 'حقن';

  @override
  String get formCream => 'كريم';

  @override
  String get formOther => 'شكل آخر';

  @override
  String get unitTablets => 'أقراص';

  @override
  String get unitCapsules => 'كبسولات';

  @override
  String get unitMilliliters => 'مل';

  @override
  String get unitDrops => 'نقط';

  @override
  String get unitPuffs => 'بخات';

  @override
  String get unitApplications => 'مرات استخدام';

  @override
  String get scheduleBuilder => 'تحديد مواعيد التنبيه';

  @override
  String get scheduleType => 'نظام المواعيد';

  @override
  String get scheduleGuideTitle => 'معنى نظام المواعيد';

  @override
  String get scheduleHelpDaily => 'يتكرر الدواء كل يوم في الأوقات التي تحددها.';

  @override
  String get scheduleHelpWeekdays =>
      'يتكرر الدواء في أيام الأسبوع التي تختارها فقط.';

  @override
  String get scheduleHelpEveryHours =>
      'تتكرر الجرعة بعد عدد ثابت من الساعات، بدءاً من موعد الجرعة الأولى.';

  @override
  String get scheduleHelpEveryDays =>
      'يتكرر الدواء بعد عدد الأيام الذي تحدده، وفي الأوقات المختارة.';

  @override
  String get scheduleHelpCycle =>
      'يتناوب الجدول بين أيام تناول الدواء وأيام التوقف، ثم يبدأ من جديد.';

  @override
  String get scheduleHelpAsNeeded =>
      'لا توجد منبهات تلقائية. سجّل الجرعة عند الحاجة واترك الفاصل الأدنى بين الجرعات.';

  @override
  String get scheduleHelpSelectedDates =>
      'ستُجدول المواعيد والتواريخ التي تضيفها أدناه فقط.';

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
  String get listScheduleLabel => 'المواعيد';

  @override
  String get listScheduleUnavailable => 'تعذّر تحميل المواعيد';

  @override
  String get listNoSchedule => 'لا يوجد جدول محدد';

  @override
  String get listStockLabel => 'المخزون';

  @override
  String get listStockUnavailable => 'تعذّر تحميل حالة المخزون';

  @override
  String get listInventoryNotTracked => 'لم تتم متابعة المخزون';

  @override
  String get listLowStock => 'المخزون منخفض';

  @override
  String get listStockAvailable => 'المخزون متوفر';

  @override
  String get stockUpdated => 'تم تحديث المخزون';

  @override
  String get invalidStockValue => 'أدخل كمية صحيحة تساوي صفراً أو أكثر';

  @override
  String listScheduleDaily(String times) {
    return 'يومياً · $times';
  }

  @override
  String listScheduleWeekdays(String days, String times) {
    return '$days · $times';
  }

  @override
  String listScheduleEveryHours(int hours) {
    return 'كل $hours ساعات';
  }

  @override
  String listScheduleEveryDays(int days, String times) {
    return 'كل $days أيام · $times';
  }

  @override
  String listScheduleCycle(int onDays, int offDays, String times) {
    return 'تناول $onDays يوم · توقف $offDays يوم · $times';
  }

  @override
  String listScheduleAsNeeded(int hours) {
    return 'عند الحاجة · فاصل $hours ساعات بين الجرعات';
  }

  @override
  String listScheduleSelectedDates(int count) {
    return '$count جرعات بموعد محدد';
  }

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
  String get dashboardLowStockTitle => 'المخزون يوشك على النفاد';

  @override
  String get dashboardLowStockDescription =>
      'وصلت كمية هذه الأدوية إلى حد إعادة التزويد أو أقل.';

  @override
  String dashboardStockAmount(String quantity, String unit, String threshold) {
    return 'المتبقي $quantity $unit · التنبيه عند $threshold';
  }

  @override
  String get dashboardManageStock => 'إدارة المخزون';

  @override
  String get dashboardStockCheckUnavailable => 'تعذّر التحقق من مخزون الأدوية.';

  @override
  String get dashboardRetryStockCheck => 'إعادة فحص المخزون';

  @override
  String dashboardMoreLowStock(int count) {
    return '+$count أخرى';
  }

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
  String get doseAlreadyRecorded => 'تم تسجيل هذه الجرعة بالفعل.';

  @override
  String get doseTakenConfirmation => 'تم تسجيل الجرعة كمأخوذة.';

  @override
  String doseSnoozedConfirmation(int minutes) {
    return 'تم تأجيل التذكير لمدة $minutes دقائق.';
  }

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
  String get manufacturerInstructions => 'تعليمات خاصة بنوع جهازك';

  @override
  String get medCabinetTitle => 'خزانة الأدوية';

  @override
  String get medCabinetSubtitle => 'الأدوية والمخزون';

  @override
  String medsRegisteredCount(int count) {
    return '$count أدوية مسجلة';
  }

  @override
  String stockAlertCount(int count) {
    return 'تنبيه مخزون ($count)';
  }

  @override
  String get searchMedicineHint => 'ابحث عن اسم الدواء...';

  @override
  String get voiceSearch => 'البحث الصوتي';

  @override
  String get filterAll => 'الكل';

  @override
  String get filterDaily => 'يومي';

  @override
  String get filterAsNeeded => 'عند اللزوم';

  @override
  String get filterLowStock => 'أوشك على الانتهاء';

  @override
  String get scheduledTime => 'الموعد المحدد';

  @override
  String get medType => 'نوع الدواء';

  @override
  String get stockStatus => 'حالة المخزون';

  @override
  String get stockStable => 'متوفر ومستقر';

  @override
  String get refillRequest => 'طلب إعادة صرف الدواء';

  @override
  String get refillSent => 'تم إرسال طلب إعادة الصرف للصيدلية الشريكة بنجاح';

  @override
  String remainingPillsOnly(String count) {
    return 'المتبقي: $count حبات فقط';
  }

  @override
  String get remainingDaysAlert => 'يكفي لمدة يومين فقط! يُرجى إعادة الطلب';

  @override
  String get monthlyDeliveryTitle => 'خدمة التوصيل الشهري للأدوية';

  @override
  String get monthlyDeliveryDesc =>
      'يمكن لمرافقك الصحي ترتيب وصول أدوية الأمراض المزمنة إلى باب المنزل قبل نفادها تلقائياً.';

  @override
  String get addNewMedicationButton => 'إضافة دواء جديد';

  @override
  String get recordDose => 'تسجيل جرعة';

  @override
  String get doseRecordedSuccess => 'تم تسجيل الجرعة بنجاح';

  @override
  String get seniorGreetingDefault => 'صباح الخير، يا عم أبو أحمد 🌸';

  @override
  String get seniorGreetingAfternoon => 'مساء الخير، يا عم أبو أحمد 🌸';

  @override
  String get worksOffline => 'يعمل بدون إنترنت';

  @override
  String heroNextDoseHeader(int minutes, String time) {
    return 'الجرعة القادمة بعد $minutes دقيقة • $time';
  }

  @override
  String heroNextDoseDue(String time) {
    return 'الجرعة المستحقة الآن • $time';
  }

  @override
  String get takeDoseNow => 'أخذت الجرعة';

  @override
  String snoozeMinutes(int minutes) {
    return 'تأجيل $minutes دقيقة';
  }

  @override
  String get skipDose => 'تخطي';

  @override
  String get skipDoseConfirmTitle => 'تخطي هذه الجرعة؟';

  @override
  String get skipDoseConfirmBody =>
      'هل أنت متأكد؟ لن يتم تسجيل هذه الجرعة.';

  @override
  String todayProgressCount(int taken, int total) {
    return 'أخذت $taken من $total جرعات اليوم';
  }

  @override
  String get todayProgressPraiseAll =>
      'ما شاء الله! أتممت جميع جرعات اليوم بنجاح وسلامة 🌟';

  @override
  String todayProgressPraisePart(String remaining) {
    return 'بداية ممتازة، متبقي $remaining ليكتمل يومك بصحة وعافية!';
  }

  @override
  String get caregiverSyncBar => 'مشارك مع ابنك أحمد (المرافق) • تم التحقق';

  @override
  String get caregiverSyncOffline =>
      'البيانات محفوظة على جهازك وتتم المزامنة تلقائياً';

  @override
  String get instructionMealAfter => 'بعد الأكل مباشرة';

  @override
  String get instructionMealBefore => 'قبل الأكل بـ 30 دقيقة';

  @override
  String get instructionMealWith => 'مع الأكل';

  @override
  String get instructionNone => 'مع كأس ماء';

  @override
  String get doseCategoryDiabetes => 'تنظيم السكري';

  @override
  String get doseCategoryHypertension => 'ضغط الدم';

  @override
  String get doseCategoryHeart => 'صحة القلب';

  @override
  String get doseCategoryGeneral => 'علاج أساسي';

  @override
  String get userName => 'الاسم';

  @override
  String get enterYourName => 'أهلاً بك، ما اسمك؟';

  @override
  String get enterYourNameHint => 'اكتب اسمك هنا...';

  @override
  String get enterYourNameSubtitle =>
      'لنتمكن من الترحيب بك وتخصيص تذكيراتك اليومية';

  @override
  String get notSet => 'لم يتم التحديد';

  @override
  String get saveName => 'حفظ الاسم';

  @override
  String greetingWithName(String name) {
    return 'صباح الخير، $name 🌸';
  }

  @override
  String greetingWithNameAfternoon(String name) {
    return 'مساء الخير، $name 🌸';
  }

  @override
  String get noCaregiversLinked => 'أضف مرافقاً لمتابعة أدويتك والاطمئنان عليك';

  @override
  String get addCaregiverAction => 'إضافة مرافق';

  @override
  String get waterGuidance => 'مع كأس ماء';

  @override
  String get localDataSecure => 'البيانات محفوظة على هذا الجهاز بأمان 🔒';

  @override
  String get quickSuggestions => 'أدوية شائعة للاختيار السريع:';

  @override
  String get mealTimingPrompt => 'توقيت الجرعة مع الطعام';

  @override
  String get decrementDose => 'تقليل الجرعة';

  @override
  String get incrementDose => 'زيادة الجرعة';

  @override
  String get alarmSoundActive => 'صوت التنبيه يعمل 🔔';

  @override
  String get alarmVibrateActive => 'الاهتزاز مفعل 📳';

  @override
  String get alarmDueNow => 'حان موعد دوائك الآن';

  @override
  String get alarmCaregiverReassurance =>
      'في حال عدم الرد خلال 30 دقيقة، سيتم إشعار المرافق تلقائياً';

  @override
  String get alarmCaregiverEscalationTitle => 'حماية إضافية لك ولعائلتك';

  @override
  String get alarmRecordAndStop => 'تسجيل الجرعة وإيقاف التنبيه';

  @override
  String alarmSnoozeSub(int minutes) {
    return 'سيتم تذكيرك بعد $minutes دقائق';
  }

  @override
  String get alarmDelightTakenTitle => 'عافية وصحة دائمة!';

  @override
  String get alarmDelightTakenBody => 'تم تسجيل الجرعة بنجاح وإيقاف التنبيه.';

  @override
  String get alarmDelightDone => 'حسناً، تم';

  @override
  String get alarmLeaveTitle => 'مغادرة دون اختيار؟';

  @override
  String get alarmLeaveBody =>
      'لم تختر إجراءً بعد. ستبقى الجرعة غير مسجلة.';

  @override
  String get leave => 'مغادرة';

  @override
  String get homeLocationGuidance => 'ملاحظات';

  @override
  String doseOfToday(int current, int total) {
    return 'الجرعة $current من $total اليوم';
  }

  @override
  String stockRemaining(String amount, String unit) {
    return 'المتبقي: $amount $unit';
  }

  @override
  String get linkPatientOrCaregiver => 'ربط مريض أو مرافق';

  @override
  String get enterInviteCodeHelp =>
      'أدخل رمز الدعوة المكون من 6 إلى 8 أحرف وأرقام:';

  @override
  String get linkNow => 'ربط الآن';

  @override
  String get accountLinkedSuccess => 'تم ربط الحساب بنجاح عبر رمز الدعوة!';

  @override
  String get linkFailed => 'فشل ربط الدعوة';

  @override
  String get serverSettings => 'إعدادات الخادم';

  @override
  String get serverUrl => 'عنوان السيرفر (Server URL)';

  @override
  String get serverUrlNote =>
      'ملاحظة: للأندرويد إيموليتور استخدم http://10.0.2.2:5000 وللأجهزة الحقيقية استخدم عنوان IP جهازك المحلي.';

  @override
  String get serverUrlUpdated => 'تم تحديث عنوان الخادم بنجاح!';

  @override
  String get linkPatientEnterCode => 'ربط مريض (إدخال رمز)';

  @override
  String get previewCaregiverDashboard =>
      'معاينة لوحة متابعة المريض (وضع المرافق)';

  @override
  String get followDoses => 'متابعة الجرعات';

  @override
  String get caregiverDashboardTitle => 'لوحة متابعة المريض';

  @override
  String get caregiverRole => 'مرافق';

  @override
  String get connectedPatient => 'مريض مرتبط';

  @override
  String get dosesTaken => 'أُخذت';

  @override
  String get dosesMissed => 'فائتة';

  @override
  String get dosesPending => 'قادمة';

  @override
  String get reassureWhatsApp => 'اطمئنان (واتساب/مشاركة)';

  @override
  String get caregiverAdministeredDose => 'أعطيته الجرعة بنفسي';

  @override
  String get patientAdherenceHigh => 'التزام ممتاز';

  @override
  String get patientAdherenceNeedsAttention => 'يحتاج إلى متابعة';

  @override
  String get chooseRoleTitle => 'كيف ستستخدم تطبيق جرعتي؟';

  @override
  String get chooseRoleSubtitle =>
      'اختر دورك الآن، ويمكنك التغيير في أي وقت من الإعدادات.';

  @override
  String get rolePatientTitle => 'شخص عادي / مريض';

  @override
  String get rolePatientDescription =>
      'أتابع مواعيد أدويتي وتنبيهاتي اليومية بنفسي.';

  @override
  String get roleCaregiverTitle => 'مرافق / فرد من العائلة';

  @override
  String get roleCaregiverDescription =>
      'أطمئن على التزام شخص عزيز بأدويته وأتابع جرعاته.';

  @override
  String get accountRole => 'نوع الحساب';

  @override
  String get switchAccountRole => 'تغيير نوع الحساب';

  @override
  String get adherenceAndReportsTitle => 'الالتزام والتقارير';

  @override
  String streakDaysTitle(int days) {
    return 'سلسلة التزام $days أيام';
  }

  @override
  String get streakEncouragement => 'عمل رائع في الانتظام بمواعيد أدويتك.';

  @override
  String get streakEmptyEncouragement =>
      'ابدأ بتسجيل جرعاتك اليوم لبناء سلسلة التزام.';

  @override
  String get adherenceRateLabel => 'نسبة الالتزام';

  @override
  String get weeklyOverviewHeading => 'نظرة عامة خلال الأسبوع';

  @override
  String get reportPeriodLast7Days => 'آخر 7 أيام';

  @override
  String get reportPeriodLast30Days => 'آخر 30 يومًا';

  @override
  String get reportTemplatesHeading => 'قوالب التقارير (PDF)';

  @override
  String get reportTemplatesSubtitle =>
      'اختر القالب المناسب للطبيب أو للمتابعة العائلية.';

  @override
  String get reportTemplateDoctorTitle => 'ملخص طبيب (Adherence Summary)';

  @override
  String get reportTemplateDoctorDesc =>
      'نسبة الالتزام، الجرعات المأخوذة والفائتة، قائمة الأدوية، ومربع لملاحظات الطبيب.';

  @override
  String get reportTemplateScheduleTitle =>
      'جدول الأدوية الحالي (للثلاجة/الصيدلي)';

  @override
  String get reportTemplateScheduleDesc =>
      'قائمة مرتبة بالأدوية النشطة والجرعات والتعليمات والأدوية الحرجة.';

  @override
  String get reportTemplateLogTitle => 'سجل الجرعات التفصيلي';

  @override
  String get reportTemplateLogDesc =>
      'سجل زمني بحالة كل جرعة (تم التناول، فائتة، متخطاة، مؤجلة) للمراجعة.';

  @override
  String get exportSelectedPdfReport => 'تصدير ومشاركة التقرير (PDF)';

  @override
  String get exportBackupJsonButton => 'تصدير نسخة احتياطية (JSON)';

  @override
  String get reportExportSuccess => 'تم تجهيز التقرير بنجاح.';

  @override
  String get reportExportFailed => 'تعذر تصدير التقرير';

  @override
  String get noDataForReportPeriod =>
      'لا توجد جرعات مسجّلة خلال هذه الفترة بعد.';

  @override
  String get monitoringTab => 'المتابعة';

  @override
  String get caregiverSignInTitle => 'تسجيل حساب المرافق';

  @override
  String get caregiverSignInSubtitle =>
      'للاطمئنان على أدوية شخص عزيز عن بُعد، سجّل الدخول أو أنشئ حسابًا جديدًا.';

  @override
  String get createAccountLabel => 'إنشاء حساب جديد';

  @override
  String get signInLabel => 'تسجيل الدخول';

  @override
  String get fullNameLabel => 'الاسم الكامل';

  @override
  String get emailLabel => 'البريد الإلكتروني';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get haveAccountSignIn => 'لديك حساب بالفعل؟ تسجيل الدخول';

  @override
  String get noAccountCreate => 'ليس لديك حساب؟ إنشاء حساب جديد';

  @override
  String get caregiverInviteStepTitle => 'اربط حساب المريض الآن';

  @override
  String get caregiverInviteStepSubtitle =>
      'اطلب كود الدعوة من تطبيق المريض (من تبويب المرافقون) وأدخله هنا للبدء في المتابعة.';

  @override
  String get skipForNow => 'تخطّي الآن';

  @override
  String get caregiverHomeTitle => 'متابعة المرضى';

  @override
  String get linkedPatientsHeading => 'الأشخاص الذين تتابعهم';

  @override
  String get noLinkedPatientsYet => 'لم تقم بربط أي مريض بعد';

  @override
  String get caregiverEmptyInstructions =>
      'اطلب كود الدعوة من المريض داخل تطبيقه، ثم اضغط على «إدخال كود الدعوة» للربط والبدء بالمتابعة المباشرة.';

  @override
  String get signInRequiredForCaregiver =>
      'سجّل الدخول لتفعيل المتابعة السحابية';

  @override
  String get signInToContinue => 'تسجيل الدخول / إنشاء حساب';

  @override
  String get signInToGenerateInvite =>
      'لتوليد كود دعوة ومشاركة التزامك مع عائلتك، سجّل الدخول أولًا بحساب سحابي.';

  @override
  String get authWelcomeBackTitle => 'مرحبًا بعودتك';

  @override
  String get authWelcomeBackSubtitle =>
      'سجّل الدخول لمزامنة أدويتك ومتابعة عائلتك بأمان.';

  @override
  String get authCreateAccountSubtitle =>
      'أنشئ حسابًا سحابيًا لربط المرافقين وحفظ بياناتك.';

  @override
  String get phoneOptionalLabel => 'رقم الهاتف (اختياري)';

  @override
  String get validationNameRequired => 'يرجى إدخال الاسم الكامل';

  @override
  String get validationEmailInvalid => 'يرجى إدخال بريد إلكتروني صحيح';

  @override
  String get validationPasswordTooShort =>
      'كلمة المرور يجب أن تكون 6 أحرف على الأقل';

  @override
  String get authSuccessMessage => 'تم تسجيل الدخول بنجاح!';

  @override
  String get signedInAccountTitle => 'الحساب المسجّل';

  @override
  String get signOutLabel => 'تسجيل الخروج';

  @override
  String get signedOutMessage => 'تم تسجيل الخروج بنجاح';

  @override
  String get cloudAccountVerified => 'الحساب السحابي الموثّق';

  @override
  String get accountAndSyncTitle => 'الحساب والمزامنة';

  @override
  String get localAccountTapToSignIn =>
      'حساب محلي • اضغط لتسجيل الدخول أو إنشاء حساب';
}
