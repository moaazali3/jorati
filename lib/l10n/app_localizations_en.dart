// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Jor\'ati';

  @override
  String get today => 'Today';

  @override
  String get appointments => 'Schedule';

  @override
  String get caregivers => 'Caregivers';

  @override
  String get viewAll => 'View all';

  @override
  String get nextStep => 'Continue';

  @override
  String get medicationDetailsStep => 'Medication details';

  @override
  String get scheduleStep => 'Schedule and reminders';

  @override
  String get caregiverPageTitle => 'Caregivers';

  @override
  String get caregiverImageDescription =>
      'A caregiver helping an older adult organize medication';

  @override
  String get doseImageDescription =>
      'A pill organizer and medication essentials';

  @override
  String get syncNow => 'Sync now';

  @override
  String get inviteCaregiver => 'Invite a caregiver';

  @override
  String get caregiverInviteDescription =>
      'Create an invite code to connect with someone who helps manage your medication routine.';

  @override
  String get inviteCode => 'Invite code';

  @override
  String get generateInviteCode => 'Generate invite code';

  @override
  String get generatingInviteCode => 'Generating code…';

  @override
  String get codeCopied => 'Invite code copied';

  @override
  String get noLinkedCaregivers => 'No caregivers connected yet';

  @override
  String get caregiverConnectionHelp =>
      'Connected caregivers will appear here when the service is available.';

  @override
  String get recentCaregiverAlerts => 'Recent caregiver alerts';

  @override
  String get noCaregiverAlerts => 'No caregiver alerts yet';

  @override
  String get caregiverAlertsHelp =>
      'Alerts will appear here when caregiver notifications are available.';

  @override
  String get inviteGenerationFailed => 'Could not create an invite code';

  @override
  String get cloudSyncComplete => 'Sync completed';

  @override
  String get cloudSyncFailed => 'Sync could not be completed';

  @override
  String get medications => 'Medications';

  @override
  String get inventory => 'Inventory';

  @override
  String get editStock => 'Edit Stock';

  @override
  String get settings => 'Settings';

  @override
  String get myMedications => 'My Medications';

  @override
  String get addMedication => 'Add Medication';

  @override
  String get editMedication => 'Edit Medication';

  @override
  String get save => 'Save';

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
  String get medicationFormPrompt => 'Choose the medicine form';

  @override
  String get doseUnitPrompt => 'Choose how the dose is measured';

  @override
  String get formTablet => 'Tablet';

  @override
  String get formCapsule => 'Capsule';

  @override
  String get formSyrup => 'Syrup';

  @override
  String get formDrops => 'Drops';

  @override
  String get formInhaler => 'Inhaler';

  @override
  String get formInjection => 'Injection';

  @override
  String get formCream => 'Cream';

  @override
  String get formOther => 'Other';

  @override
  String get unitTablets => 'Tablets';

  @override
  String get unitCapsules => 'Capsules';

  @override
  String get unitMilliliters => 'mL';

  @override
  String get unitDrops => 'Drops';

  @override
  String get unitPuffs => 'Puffs';

  @override
  String get unitApplications => 'Applications';

  @override
  String get scheduleBuilder => 'Schedule Builder';

  @override
  String get scheduleType => 'Schedule Type';

  @override
  String get scheduleGuideTitle => 'What this schedule means';

  @override
  String get scheduleHelpDaily => 'Repeats at every selected time, every day.';

  @override
  String get scheduleHelpWeekdays => 'Repeats only on the weekdays you select.';

  @override
  String get scheduleHelpEveryHours =>
      'Repeats after a fixed number of hours, starting from the first dose time.';

  @override
  String get scheduleHelpEveryDays =>
      'Repeats on a chosen number of days, at the selected times.';

  @override
  String get scheduleHelpCycle =>
      'Alternates between treatment days and break days, then starts again.';

  @override
  String get scheduleHelpAsNeeded =>
      'No automatic alarms. Record each dose when needed and keep the minimum gap between doses.';

  @override
  String get scheduleHelpSelectedDates =>
      'Only the dates and times you add below will be scheduled.';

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
  String get listScheduleLabel => 'Schedule';

  @override
  String get listScheduleUnavailable => 'Schedule unavailable';

  @override
  String get listNoSchedule => 'No schedule set';

  @override
  String get listStockLabel => 'Stock';

  @override
  String get listStockUnavailable => 'Stock status unavailable';

  @override
  String get listInventoryNotTracked => 'Stock not tracked';

  @override
  String get listLowStock => 'Low stock';

  @override
  String get listStockAvailable => 'In stock';

  @override
  String get stockUpdated => 'Stock updated';

  @override
  String get invalidStockValue => 'Enter a valid stock amount (zero or more).';

  @override
  String listScheduleDaily(String times) {
    return 'Daily · $times';
  }

  @override
  String listScheduleWeekdays(String days, String times) {
    return '$days · $times';
  }

  @override
  String listScheduleEveryHours(int hours) {
    return 'Every $hours hours';
  }

  @override
  String listScheduleEveryDays(int days, String times) {
    return 'Every $days days · $times';
  }

  @override
  String listScheduleCycle(int onDays, int offDays, String times) {
    return '$onDays days on · $offDays days off · $times';
  }

  @override
  String listScheduleAsNeeded(int hours) {
    return 'As needed · ${hours}h between doses';
  }

  @override
  String listScheduleSelectedDates(int count) {
    return '$count scheduled doses';
  }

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
  String get dashboardLowStockTitle => 'Running low';

  @override
  String get dashboardLowStockDescription =>
      'These medicines are at or below their refill threshold.';

  @override
  String dashboardStockAmount(String quantity, String unit, String threshold) {
    return '$quantity $unit left · alert at $threshold';
  }

  @override
  String get dashboardManageStock => 'Manage stock';

  @override
  String get dashboardStockCheckUnavailable =>
      'Medication stock could not be checked.';

  @override
  String get dashboardRetryStockCheck => 'Retry stock check';

  @override
  String dashboardMoreLowStock(int count) {
    return '+$count more';
  }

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
  String get doseAlertTitle => 'Time for your dose';

  @override
  String doseAtTime(String time) {
    return 'Scheduled for $time';
  }

  @override
  String get alarmDoseUnavailable =>
      'Dose details are unavailable. Return to the app and check your schedule.';

  @override
  String get doseAlreadyRecorded => 'This dose was already recorded.';

  @override
  String get doseTakenConfirmation => 'Dose marked as taken.';

  @override
  String doseSnoozedConfirmation(int minutes) {
    return 'Reminder snoozed for $minutes minutes.';
  }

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
  String get manufacturerInstructions => 'Manufacturer Specific Instructions';

  @override
  String get medCabinetTitle => 'Medication Cabinet';

  @override
  String get medCabinetSubtitle => 'Medicines & Inventory';

  @override
  String medsRegisteredCount(int count) {
    return '$count registered medications';
  }

  @override
  String stockAlertCount(int count) {
    return 'Stock alert ($count)';
  }

  @override
  String get searchMedicineHint => 'Search medicine name...';

  @override
  String get voiceSearch => 'Voice search';

  @override
  String get filterAll => 'All';

  @override
  String get filterDaily => 'Daily';

  @override
  String get filterAsNeeded => 'As Needed';

  @override
  String get filterLowStock => 'Low Stock';

  @override
  String get scheduledTime => 'Scheduled Time';

  @override
  String get medType => 'Medication Type';

  @override
  String get stockStatus => 'Stock Status';

  @override
  String get stockStable => 'Available & Stable';

  @override
  String get refillRequest => 'Request Refill';

  @override
  String get refillSent => 'Refill request sent to partner pharmacy';

  @override
  String remainingPillsOnly(String count) {
    return 'Remaining: $count only';
  }

  @override
  String get remainingDaysAlert => 'Low supply! Please reorder soon';

  @override
  String get monthlyDeliveryTitle => 'Monthly Medication Delivery';

  @override
  String get monthlyDeliveryDesc =>
      'Your health caregiver can arrange home delivery for chronic condition medicines before they run out.';

  @override
  String get addNewMedicationButton => 'Add New Medication';

  @override
  String get recordDose => 'Record Dose';

  @override
  String get doseRecordedSuccess => 'Dose recorded successfully';

  @override
  String get seniorGreetingDefault => 'Good morning, Uncle Abu Ahmed 🌸';

  @override
  String get seniorGreetingAfternoon => 'Good afternoon, Uncle Abu Ahmed 🌸';

  @override
  String get worksOffline => 'Works offline';

  @override
  String heroNextDoseHeader(int minutes, String time) {
    return 'Next dose in $minutes min • $time';
  }

  @override
  String heroNextDoseDue(String time) {
    return 'Dose due now • $time';
  }

  @override
  String get takeDoseNow => 'I took it';

  @override
  String snoozeMinutes(int minutes) {
    return 'Snooze $minutes min';
  }

  @override
  String get skipDose => 'Skip';

  @override
  String get skipDoseConfirmTitle => 'Skip this dose?';

  @override
  String get skipDoseConfirmBody =>
      'Are you sure? This dose will not be recorded.';

  @override
  String todayProgressCount(int taken, int total) {
    return 'Taken $taken of $total doses today';
  }

  @override
  String get todayProgressPraiseAll =>
      'Great job! All today\'s doses completed 🌟';

  @override
  String todayProgressPraisePart(String remaining) {
    return 'Great start, $remaining doses remaining for today!';
  }

  @override
  String get caregiverSyncBar => 'Shared with your caregiver Ahmed • Verified';

  @override
  String get caregiverSyncOffline =>
      'Data saved on your device and syncs automatically';

  @override
  String get instructionMealAfter => 'Right after meal';

  @override
  String get instructionMealBefore => '30 min before meal';

  @override
  String get instructionMealWith => 'With food';

  @override
  String get instructionNone => 'With a glass of water';

  @override
  String get doseCategoryDiabetes => 'Diabetes Management';

  @override
  String get doseCategoryHypertension => 'Blood Pressure';

  @override
  String get doseCategoryHeart => 'Heart Health';

  @override
  String get doseCategoryGeneral => 'Essential Care';

  @override
  String get userName => 'User Name';

  @override
  String get enterYourName => 'What is your name?';

  @override
  String get enterYourNameHint => 'Enter your name...';

  @override
  String get enterYourNameSubtitle =>
      'So we can personalize your reminders and greeting';

  @override
  String get notSet => 'Not set';

  @override
  String get saveName => 'Save Name';

  @override
  String greetingWithName(String name) {
    return 'Good morning, $name 🌸';
  }

  @override
  String greetingWithNameAfternoon(String name) {
    return 'Good afternoon, $name 🌸';
  }

  @override
  String get noCaregiversLinked =>
      'Link a caregiver to keep your family updated';

  @override
  String get addCaregiverAction => 'Add Caregiver';

  @override
  String get waterGuidance => 'With a glass of water';

  @override
  String get localDataSecure => 'Data is securely stored on this device 🔒';

  @override
  String get quickSuggestions => 'Common medications:';

  @override
  String get mealTimingPrompt => 'Meal timing';

  @override
  String get decrementDose => 'Decrease dose';

  @override
  String get incrementDose => 'Increase dose';

  @override
  String get alarmSoundActive => 'Alarm sound active 🔔';

  @override
  String get alarmVibrateActive => 'Vibration active 📳';

  @override
  String get alarmDueNow => 'Time to take your medication';

  @override
  String get alarmCaregiverReassurance =>
      'Caregiver will be notified if no response in 30 min';

  @override
  String get alarmCaregiverEscalationTitle =>
      'Extra protection for you and family';

  @override
  String get alarmRecordAndStop => 'Record dose & stop alarm';

  @override
  String alarmSnoozeSub(int minutes) {
    return 'Remind me again in $minutes min';
  }

  @override
  String get alarmDelightTakenTitle => 'Good health & wellness!';

  @override
  String get alarmDelightTakenBody =>
      'Dose recorded successfully and alarm silenced.';

  @override
  String get alarmDelightDone => 'All done';

  @override
  String get alarmLeaveTitle => 'Leave without choosing?';

  @override
  String get alarmLeaveBody =>
      'You haven\'t chosen an action yet. The dose will stay unrecorded.';

  @override
  String get leave => 'Leave';

  @override
  String get homeLocationGuidance => 'Notes';

  @override
  String doseOfToday(int current, int total) {
    return 'Dose $current of $total today';
  }

  @override
  String stockRemaining(String amount, String unit) {
    return 'Remaining: $amount $unit';
  }

  @override
  String get linkPatientOrCaregiver => 'Link Patient or Caregiver';

  @override
  String get enterInviteCodeHelp => 'Enter the 6 to 8 character invite code:';

  @override
  String get linkNow => 'Link Now';

  @override
  String get accountLinkedSuccess =>
      'Account linked successfully via invite code!';

  @override
  String get linkFailed => 'Failed to link invite';

  @override
  String get serverSettings => 'Server Settings';

  @override
  String get serverUrl => 'Server URL';

  @override
  String get serverUrlNote =>
      'Note: For Android emulator use http://10.0.2.2:5000, for real devices use your local IP.';

  @override
  String get serverUrlUpdated => 'Server URL updated successfully!';

  @override
  String get linkPatientEnterCode => 'Link Patient (Enter Code)';

  @override
  String get previewCaregiverDashboard =>
      'Preview Patient Care Dashboard (Caregiver Mode)';

  @override
  String get followDoses => 'View Doses';

  @override
  String get caregiverDashboardTitle => 'Patient Care Dashboard';

  @override
  String get caregiverRole => 'Caregiver';

  @override
  String get connectedPatient => 'Linked Patient';

  @override
  String get dosesTaken => 'Taken';

  @override
  String get dosesMissed => 'Missed';

  @override
  String get dosesPending => 'Upcoming';

  @override
  String get reassureWhatsApp => 'Check in (WhatsApp/Share)';

  @override
  String get caregiverAdministeredDose => 'I gave the dose myself';

  @override
  String get patientAdherenceHigh => 'Excellent Adherence';

  @override
  String get patientAdherenceNeedsAttention => 'Needs Attention';

  @override
  String get chooseRoleTitle => 'How will you use Jor\'ati?';

  @override
  String get chooseRoleSubtitle =>
      'Choose your role now — you can switch anytime in Settings.';

  @override
  String get rolePatientTitle => 'Patient / Personal Use';

  @override
  String get rolePatientDescription =>
      'I manage my own medication schedule and daily alarms.';

  @override
  String get roleCaregiverTitle => 'Caregiver / Family Member';

  @override
  String get roleCaregiverDescription =>
      'I check in on a loved one\'s doses and adherence.';

  @override
  String get accountRole => 'Account Role';

  @override
  String get switchAccountRole => 'Switch Account Role';

  @override
  String get adherenceAndReportsTitle => 'Adherence & Reports';

  @override
  String streakDaysTitle(int days) {
    return '$days-Day Streak!';
  }

  @override
  String get streakEncouragement =>
      'Great job taking your medications consistently.';

  @override
  String get streakEmptyEncouragement =>
      'Log your doses today to start building your streak.';

  @override
  String get adherenceRateLabel => 'Adherence';

  @override
  String get weeklyOverviewHeading => 'Weekly Overview';

  @override
  String get reportPeriodLast7Days => 'Last 7 days';

  @override
  String get reportPeriodLast30Days => 'Last 30 days';

  @override
  String get reportTemplatesHeading => 'Report Templates (PDF)';

  @override
  String get reportTemplatesSubtitle =>
      'Pick the format that best fits your doctor visit or family follow-up.';

  @override
  String get reportTemplateDoctorTitle => 'Doctor Adherence Summary';

  @override
  String get reportTemplateDoctorDesc =>
      'Adherence rate, taken vs. missed doses, active medications, and doctor notes box.';

  @override
  String get reportTemplateScheduleTitle => 'Current Medication Sheet';

  @override
  String get reportTemplateScheduleDesc =>
      'Clean printable list of active medications, doses, instructions, and critical flags.';

  @override
  String get reportTemplateLogTitle => 'Detailed Dose History';

  @override
  String get reportTemplateLogDesc =>
      'Chronological log of each dose status (taken, missed, skipped, snoozed).';

  @override
  String get exportSelectedPdfReport => 'Export & Share PDF Report';

  @override
  String get exportBackupJsonButton => 'Export Backup (JSON)';

  @override
  String get reportExportSuccess => 'Report generated successfully.';

  @override
  String get reportExportFailed => 'Could not export report';

  @override
  String get noDataForReportPeriod => 'No recorded doses in this period yet.';

  @override
  String get monitoringTab => 'Monitoring';

  @override
  String get caregiverSignInTitle => 'Caregiver Account';

  @override
  String get caregiverSignInSubtitle =>
      'To check in on a loved one\'s medications remotely, sign in or create an account.';

  @override
  String get createAccountLabel => 'Create Account';

  @override
  String get signInLabel => 'Sign In';

  @override
  String get fullNameLabel => 'Full Name';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get haveAccountSignIn => 'Already have an account? Sign in';

  @override
  String get noAccountCreate => 'Don\'t have an account? Create one';

  @override
  String get caregiverInviteStepTitle => 'Link a Patient Now';

  @override
  String get caregiverInviteStepSubtitle =>
      'Ask the patient for their invite code (from their Caregivers tab) and enter it below.';

  @override
  String get skipForNow => 'Skip for now';

  @override
  String get caregiverHomeTitle => 'Patient Monitoring';

  @override
  String get linkedPatientsHeading => 'People You Follow';

  @override
  String get noLinkedPatientsYet => 'No linked patients yet';

  @override
  String get caregiverEmptyInstructions =>
      'Ask the patient to generate an invite code in their app, then tap \"Link Patient\" to connect and monitor their doses live.';

  @override
  String get signInRequiredForCaregiver =>
      'Sign in to enable live family follow-up';

  @override
  String get signInToContinue => 'Sign In / Create Account';

  @override
  String get signInToGenerateInvite =>
      'To generate an invite code and share adherence with your family, sign in with a cloud account first.';

  @override
  String get authWelcomeBackTitle => 'Welcome Back';

  @override
  String get authWelcomeBackSubtitle =>
      'Sign in to sync your medications and stay connected with family.';

  @override
  String get authCreateAccountSubtitle =>
      'Create a cloud account to link caregivers and back up your data.';

  @override
  String get phoneOptionalLabel => 'Phone Number (Optional)';

  @override
  String get validationNameRequired => 'Please enter your full name';

  @override
  String get validationEmailInvalid => 'Please enter a valid email address';

  @override
  String get validationPasswordTooShort =>
      'Password must be at least 6 characters';

  @override
  String get authSuccessMessage => 'Signed in successfully!';

  @override
  String get signedInAccountTitle => 'Signed-In Account';

  @override
  String get signOutLabel => 'Sign Out';

  @override
  String get signedOutMessage => 'Signed out successfully';

  @override
  String get cloudAccountVerified => 'Verified Cloud Account';

  @override
  String get accountAndSyncTitle => 'Account & Sync';

  @override
  String get localAccountTapToSignIn =>
      'Local account • Tap to sign in or create an account';
}
