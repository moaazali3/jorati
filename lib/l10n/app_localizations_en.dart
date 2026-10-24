// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Medication Reminder';

  @override
  String get today => 'Today';

  @override
  String get medications => 'Medications';

  @override
  String get inventory => 'Inventory';

  @override
  String get settings => 'Settings';

  @override
  String get myMedications => 'My Medications';

  @override
  String get addMedication => 'Add Medication';

  @override
  String get editMedication => 'Edit Medication';

  @override
  String get saveMedication => 'Save Medication';

  @override
  String get updateMedication => 'Update Medication';

  @override
  String get medicationName => 'Medication Name';

  @override
  String get medicationNameRequired => 'Medication name is required';

  @override
  String get form => 'Form';

  @override
  String get strength => 'Strength';

  @override
  String get doseAmount => 'Dose Amount';

  @override
  String get doseUnit => 'Dose Unit';

  @override
  String get scheduleBuilder => 'Schedule Builder';

  @override
  String get scheduleType => 'Schedule Type';

  @override
  String get selectedDatesSchedule => 'Specific dates and times';

  @override
  String get recurringSchedule => 'Repeating schedule';

  @override
  String get selectedOccurrences => 'Selected doses';

  @override
  String get additionalOccurrences => 'Extra dates';

  @override
  String get addOccurrence => 'Add a date and time';

  @override
  String get noSelectedOccurrences => 'No dates added yet';

  @override
  String get removeOccurrence => 'Remove date';

  @override
  String get upcomingDosesHeading => 'Today\'s doses';

  @override
  String get noMedicationsYet => 'No medications added yet';

  @override
  String get noSearchResults => 'No matching medications';

  @override
  String get searchMedications => 'Search medications';

  @override
  String get deleteMedication => 'Delete medication';

  @override
  String get deleteMedicationConfirmation =>
      'Delete this medication and its recorded schedule?';

  @override
  String get retry => 'Try again';

  @override
  String get medicationUnavailable => 'Medication unavailable';

  @override
  String get previousDay => 'Previous day';

  @override
  String get nextDay => 'Next day';

  @override
  String get invalidDoseAmount => 'Enter a dose amount greater than zero.';

  @override
  String get reminderScheduleUpdateFailed =>
      'Medication saved, but reminder times could not be updated.';

  @override
  String get todayRegister => 'Today\'s dose register';

  @override
  String doseTakenCount(Object taken, Object total) {
    return '$taken of $total doses taken';
  }

  @override
  String get dailyTimes => 'Every Day (Specific Times)';

  @override
  String get specificWeekdays => 'Specific Days of Week';

  @override
  String get everyXHours => 'Every X Hours';

  @override
  String get everyXDays => 'Every X Days';

  @override
  String get cyclePattern => 'Cycle (X Days On / Y Days Off)';

  @override
  String get asNeeded => 'As Needed (PRN - No Alarm)';

  @override
  String get doseTimes => 'Dose Times';

  @override
  String get addTime => 'Add Time';

  @override
  String get firstDoseTime => 'First Dose Time';

  @override
  String get repeatEvery => 'Repeat every';

  @override
  String get hours => 'hours';

  @override
  String get days => 'days';

  @override
  String get daysOn => 'Days On';

  @override
  String get daysOff => 'Days Off';

  @override
  String get minHoursBetweenDoses => 'Min hours between doses';

  @override
  String get startDate => 'Start Date';

  @override
  String get endDate => 'End Date (Optional)';

  @override
  String get noEndDate => 'No end date (ongoing)';

  @override
  String get livePreview => 'Live Preview: Next 5 Doses';

  @override
  String get asNeededNote =>
      'As Needed (PRN): No scheduled alarms. Taken manually when needed.';

  @override
  String get noUpcomingDoses => 'No upcoming doses in preview window.';

  @override
  String get optionalConfig => 'Optional Configuration';

  @override
  String get criticalMedication => 'Critical Medication';

  @override
  String get criticalMedicationSub =>
      'Uses maximum priority alarm channels to bypass silent mode';

  @override
  String get currentStock => 'Current Stock Quantity';

  @override
  String get lowStockThreshold => 'Low Stock Alert Level';

  @override
  String get notes => 'Notes / Special Instructions';

  @override
  String get photoPath => 'Photo Path / URL';

  @override
  String get savedSuccessfully => 'Medication saved successfully!';

  @override
  String get saveFailed => 'Save failed';

  @override
  String get inventoryAndStock => 'Inventory & Stock';

  @override
  String get editStock => 'Edit Stock';

  @override
  String get saveStock => 'Save Stock';

  @override
  String get cancel => 'Cancel';

  @override
  String get noInventory => 'No inventory tracked yet.';

  @override
  String get noInventorySub =>
      'Add stock details when creating or editing medications.';

  @override
  String get appPreferences => 'App Preferences';

  @override
  String get language => 'Language';

  @override
  String get useArabicDigits => 'Use Arabic-Indic Digits (١٢٣)';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get alarmsAndReliability => 'Alarms & Reliability';

  @override
  String get alarmSound => 'Alarm sound';

  @override
  String get alarmSoundDefault => 'Device alarm sound';

  @override
  String get alarmSoundUpdated => 'Alarm sound updated';

  @override
  String get editDoseTime => 'Tap to change this dose time';

  @override
  String get removeDoseTime => 'Remove dose time';

  @override
  String get timeAlreadyAdded => 'That dose time is already on the schedule';

  @override
  String get reliabilityChecklist => 'Reliability Checklist';

  @override
  String get reliabilityChecklistSub =>
      'Check background permissions & test alarms';

  @override
  String get lockScreenPrivacy => 'Lock Screen Privacy';

  @override
  String get lockScreenPrivacySub =>
      'Hide drug names on lock screen notifications';

  @override
  String get reportsAndExport => 'Reports & Export';

  @override
  String get adherenceReports => 'Adherence Reports';

  @override
  String get adherenceReportsSub => 'View stats & export PDF report for doctor';

  @override
  String get cloudSync => 'Cloud Sync & Caregivers';

  @override
  String get cloudSyncSub => 'Sync with doctor / caregiver monitoring';

  @override
  String get medicalDisclaimer => 'Medical Disclaimer & About';

  @override
  String get disclaimerText =>
      'DISCLAIMER: This application is a reminder tool only and does not provide medical advice. Always consult your healthcare provider regarding medication choices and dosages.';

  @override
  String get taken => 'Taken';

  @override
  String get skip => 'Skip';

  @override
  String get snooze => 'Snooze';

  @override
  String get missed => 'Missed';

  @override
  String get pending => 'Pending';

  @override
  String get nextDose => 'Next Dose';

  @override
  String get dailyProgress => 'Daily Progress';

  @override
  String get noDosesToday => 'No doses scheduled for today.';

  @override
  String get greetingMorning => 'Good Morning';

  @override
  String get greetingAfternoon => 'Good Afternoon';

  @override
  String get greetingEvening => 'Good Evening';

  @override
  String get remindersDelayed => 'Reminders May Be Delayed';

  @override
  String get batterySettingsAttention =>
      'Battery or alarm settings need attention.';

  @override
  String get notificationsNeedAttention =>
      'Allow notifications to receive reminders.';

  @override
  String get exactAlarmsNeedAttention =>
      'Allow exact alarms for on-time reminders.';

  @override
  String get batteryOptimizationNeedAttention =>
      'Allow background activity to reduce delays.';

  @override
  String get notificationsAllowed => 'Notifications allowed';

  @override
  String get notificationsPermissionDescription =>
      'Needed to show and play medication reminders.';

  @override
  String get exactAlarmsAllowed => 'Exact alarms allowed';

  @override
  String get exactAlarmsPermissionDescription =>
      'Needed to deliver reminders at their scheduled times.';

  @override
  String get fullScreenAlarmsAllowed => 'Full-screen alarms allowed';

  @override
  String get fullScreenAlarmsDescription =>
      'Lets a due alarm open the medication screen over your lock screen.';

  @override
  String get backgroundActivityAllowed => 'Background activity allowed';

  @override
  String get backgroundActivityDescription =>
      'Helps Android deliver reminders while the app is closed.';

  @override
  String get reliabilityCheckFailed =>
      'Could not check reminder settings. Check your device settings and try again.';

  @override
  String get refreshStatus => 'Refresh status';

  @override
  String get testReminderTitle => 'Test reminder';

  @override
  String get testReminderBody => 'Your test alarm is scheduled.';

  @override
  String get testAlarmScheduled =>
      'Test alarm scheduled in 10 seconds. Lock your screen to try it.';

  @override
  String get chooseLanguage => 'Choose your language';

  @override
  String get chooseLanguageDescription =>
      'You can change this later in Settings.';

  @override
  String get onboardingAlarmTitle => 'Your reminder can ring like an alarm';

  @override
  String get onboardingAlarmDescription =>
      'When Android allows it, a full-screen reminder can wake the screen and show the medicine and dose.';

  @override
  String get onboardingScheduleTitle => 'Set a schedule that fits';

  @override
  String get onboardingScheduleDescription =>
      'Choose daily times, selected weekdays, intervals, or individual dates for each medicine.';

  @override
  String get onboardingTrackTitle => 'See what is due today';

  @override
  String get onboardingTrackDescription =>
      'Mark each dose as taken, snooze it, or skip it. Your schedule stays on this device.';

  @override
  String get getStarted => 'Get started';

  @override
  String get next => 'Next';

  @override
  String get continueLabel => 'Continue';

  @override
  String get alarmSetupTitle => 'Set up medication alarms';

  @override
  String get alarmSetupExplanation =>
      'Android will ask to allow notifications, exact alarms, and full-screen alarms. Allow these so reminders can arrive on time and open over the lock screen when supported.';

  @override
  String get alarmSetupIncomplete =>
      'Setup could not finish. You can review alarm access in Settings.';

  @override
  String get doseAlertTitle => 'Medication dose';

  @override
  String doseAtTime(String time) {
    return 'Scheduled for $time';
  }

  @override
  String get alarmDoseUnavailable =>
      'Dose details are unavailable. Return to the app and check your schedule.';

  @override
  String get doseTakenConfirmation => 'Dose marked as taken.';

  @override
  String get doseSnoozedConfirmation => 'Reminder snoozed.';

  @override
  String get alarmActionFailed =>
      'Could not update this dose. Please try again.';

  @override
  String get todaySummaryHeading => 'Today\'s doses';

  @override
  String get fix => 'Fix';

  @override
  String get ok => 'OK';

  @override
  String get appFullyReliable => 'App is Fully Reliable';

  @override
  String get allPermissionsConfigured =>
      'All necessary system permissions are properly configured.';

  @override
  String get reliabilityActionRequired => 'Reliability Action Required';

  @override
  String get permissionsMissing =>
      'Some permissions are missing. Alarms may be silenced by Android.';

  @override
  String get testAlarm => 'Test Alarm (10s)';

  @override
  String get backgroundSettingsGuide => 'Background Settings Guide';

  @override
  String get detectedManufacturer => 'Detected Device Manufacturer';

  @override
  String get manufacturerInstructions => 'Manufacturer Specific Instructions';
}
