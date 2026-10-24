import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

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
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Medication Reminder'**
  String get appTitle;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @medications.
  ///
  /// In en, this message translates to:
  /// **'Medications'**
  String get medications;

  /// No description provided for @inventory.
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get inventory;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @myMedications.
  ///
  /// In en, this message translates to:
  /// **'My Medications'**
  String get myMedications;

  /// No description provided for @addMedication.
  ///
  /// In en, this message translates to:
  /// **'Add Medication'**
  String get addMedication;

  /// No description provided for @editMedication.
  ///
  /// In en, this message translates to:
  /// **'Edit Medication'**
  String get editMedication;

  /// No description provided for @saveMedication.
  ///
  /// In en, this message translates to:
  /// **'Save Medication'**
  String get saveMedication;

  /// No description provided for @updateMedication.
  ///
  /// In en, this message translates to:
  /// **'Update Medication'**
  String get updateMedication;

  /// No description provided for @medicationName.
  ///
  /// In en, this message translates to:
  /// **'Medication Name'**
  String get medicationName;

  /// No description provided for @medicationNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Medication name is required'**
  String get medicationNameRequired;

  /// No description provided for @form.
  ///
  /// In en, this message translates to:
  /// **'Form'**
  String get form;

  /// No description provided for @strength.
  ///
  /// In en, this message translates to:
  /// **'Strength'**
  String get strength;

  /// No description provided for @doseAmount.
  ///
  /// In en, this message translates to:
  /// **'Dose Amount'**
  String get doseAmount;

  /// No description provided for @doseUnit.
  ///
  /// In en, this message translates to:
  /// **'Dose Unit'**
  String get doseUnit;

  /// No description provided for @scheduleBuilder.
  ///
  /// In en, this message translates to:
  /// **'Schedule Builder'**
  String get scheduleBuilder;

  /// No description provided for @scheduleType.
  ///
  /// In en, this message translates to:
  /// **'Schedule Type'**
  String get scheduleType;

  /// No description provided for @selectedDatesSchedule.
  ///
  /// In en, this message translates to:
  /// **'Specific dates and times'**
  String get selectedDatesSchedule;

  /// No description provided for @recurringSchedule.
  ///
  /// In en, this message translates to:
  /// **'Repeating schedule'**
  String get recurringSchedule;

  /// No description provided for @selectedOccurrences.
  ///
  /// In en, this message translates to:
  /// **'Selected doses'**
  String get selectedOccurrences;

  /// No description provided for @additionalOccurrences.
  ///
  /// In en, this message translates to:
  /// **'Extra dates'**
  String get additionalOccurrences;

  /// No description provided for @addOccurrence.
  ///
  /// In en, this message translates to:
  /// **'Add a date and time'**
  String get addOccurrence;

  /// No description provided for @noSelectedOccurrences.
  ///
  /// In en, this message translates to:
  /// **'No dates added yet'**
  String get noSelectedOccurrences;

  /// No description provided for @removeOccurrence.
  ///
  /// In en, this message translates to:
  /// **'Remove date'**
  String get removeOccurrence;

  /// No description provided for @upcomingDosesHeading.
  ///
  /// In en, this message translates to:
  /// **'Today\'s doses'**
  String get upcomingDosesHeading;

  /// No description provided for @noMedicationsYet.
  ///
  /// In en, this message translates to:
  /// **'No medications added yet'**
  String get noMedicationsYet;

  /// No description provided for @noSearchResults.
  ///
  /// In en, this message translates to:
  /// **'No matching medications'**
  String get noSearchResults;

  /// No description provided for @searchMedications.
  ///
  /// In en, this message translates to:
  /// **'Search medications'**
  String get searchMedications;

  /// No description provided for @deleteMedication.
  ///
  /// In en, this message translates to:
  /// **'Delete medication'**
  String get deleteMedication;

  /// No description provided for @deleteMedicationConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Delete this medication and its recorded schedule?'**
  String get deleteMedicationConfirmation;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @medicationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Medication unavailable'**
  String get medicationUnavailable;

  /// No description provided for @previousDay.
  ///
  /// In en, this message translates to:
  /// **'Previous day'**
  String get previousDay;

  /// No description provided for @nextDay.
  ///
  /// In en, this message translates to:
  /// **'Next day'**
  String get nextDay;

  /// No description provided for @invalidDoseAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter a dose amount greater than zero.'**
  String get invalidDoseAmount;

  /// No description provided for @reminderScheduleUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Medication saved, but reminder times could not be updated.'**
  String get reminderScheduleUpdateFailed;

  /// No description provided for @todayRegister.
  ///
  /// In en, this message translates to:
  /// **'Today\'s dose register'**
  String get todayRegister;

  /// No description provided for @doseTakenCount.
  ///
  /// In en, this message translates to:
  /// **'{taken} of {total} doses taken'**
  String doseTakenCount(Object taken, Object total);

  /// No description provided for @dailyTimes.
  ///
  /// In en, this message translates to:
  /// **'Every Day (Specific Times)'**
  String get dailyTimes;

  /// No description provided for @specificWeekdays.
  ///
  /// In en, this message translates to:
  /// **'Specific Days of Week'**
  String get specificWeekdays;

  /// No description provided for @everyXHours.
  ///
  /// In en, this message translates to:
  /// **'Every X Hours'**
  String get everyXHours;

  /// No description provided for @everyXDays.
  ///
  /// In en, this message translates to:
  /// **'Every X Days'**
  String get everyXDays;

  /// No description provided for @cyclePattern.
  ///
  /// In en, this message translates to:
  /// **'Cycle (X Days On / Y Days Off)'**
  String get cyclePattern;

  /// No description provided for @asNeeded.
  ///
  /// In en, this message translates to:
  /// **'As Needed (PRN - No Alarm)'**
  String get asNeeded;

  /// No description provided for @doseTimes.
  ///
  /// In en, this message translates to:
  /// **'Dose Times'**
  String get doseTimes;

  /// No description provided for @addTime.
  ///
  /// In en, this message translates to:
  /// **'Add Time'**
  String get addTime;

  /// No description provided for @firstDoseTime.
  ///
  /// In en, this message translates to:
  /// **'First Dose Time'**
  String get firstDoseTime;

  /// No description provided for @repeatEvery.
  ///
  /// In en, this message translates to:
  /// **'Repeat every'**
  String get repeatEvery;

  /// No description provided for @hours.
  ///
  /// In en, this message translates to:
  /// **'hours'**
  String get hours;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get days;

  /// No description provided for @daysOn.
  ///
  /// In en, this message translates to:
  /// **'Days On'**
  String get daysOn;

  /// No description provided for @daysOff.
  ///
  /// In en, this message translates to:
  /// **'Days Off'**
  String get daysOff;

  /// No description provided for @minHoursBetweenDoses.
  ///
  /// In en, this message translates to:
  /// **'Min hours between doses'**
  String get minHoursBetweenDoses;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get startDate;

  /// No description provided for @endDate.
  ///
  /// In en, this message translates to:
  /// **'End Date (Optional)'**
  String get endDate;

  /// No description provided for @noEndDate.
  ///
  /// In en, this message translates to:
  /// **'No end date (ongoing)'**
  String get noEndDate;

  /// No description provided for @livePreview.
  ///
  /// In en, this message translates to:
  /// **'Live Preview: Next 5 Doses'**
  String get livePreview;

  /// No description provided for @asNeededNote.
  ///
  /// In en, this message translates to:
  /// **'As Needed (PRN): No scheduled alarms. Taken manually when needed.'**
  String get asNeededNote;

  /// No description provided for @noUpcomingDoses.
  ///
  /// In en, this message translates to:
  /// **'No upcoming doses in preview window.'**
  String get noUpcomingDoses;

  /// No description provided for @optionalConfig.
  ///
  /// In en, this message translates to:
  /// **'Optional Configuration'**
  String get optionalConfig;

  /// No description provided for @criticalMedication.
  ///
  /// In en, this message translates to:
  /// **'Critical Medication'**
  String get criticalMedication;

  /// No description provided for @criticalMedicationSub.
  ///
  /// In en, this message translates to:
  /// **'Uses maximum priority alarm channels to bypass silent mode'**
  String get criticalMedicationSub;

  /// No description provided for @currentStock.
  ///
  /// In en, this message translates to:
  /// **'Current Stock Quantity'**
  String get currentStock;

  /// No description provided for @lowStockThreshold.
  ///
  /// In en, this message translates to:
  /// **'Low Stock Alert Level'**
  String get lowStockThreshold;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes / Special Instructions'**
  String get notes;

  /// No description provided for @photoPath.
  ///
  /// In en, this message translates to:
  /// **'Photo Path / URL'**
  String get photoPath;

  /// No description provided for @savedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Medication saved successfully!'**
  String get savedSuccessfully;

  /// No description provided for @saveFailed.
  ///
  /// In en, this message translates to:
  /// **'Save failed'**
  String get saveFailed;

  /// No description provided for @inventoryAndStock.
  ///
  /// In en, this message translates to:
  /// **'Inventory & Stock'**
  String get inventoryAndStock;

  /// No description provided for @editStock.
  ///
  /// In en, this message translates to:
  /// **'Edit Stock'**
  String get editStock;

  /// No description provided for @saveStock.
  ///
  /// In en, this message translates to:
  /// **'Save Stock'**
  String get saveStock;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @noInventory.
  ///
  /// In en, this message translates to:
  /// **'No inventory tracked yet.'**
  String get noInventory;

  /// No description provided for @noInventorySub.
  ///
  /// In en, this message translates to:
  /// **'Add stock details when creating or editing medications.'**
  String get noInventorySub;

  /// No description provided for @appPreferences.
  ///
  /// In en, this message translates to:
  /// **'App Preferences'**
  String get appPreferences;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @useArabicDigits.
  ///
  /// In en, this message translates to:
  /// **'Use Arabic-Indic Digits (١٢٣)'**
  String get useArabicDigits;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @alarmsAndReliability.
  ///
  /// In en, this message translates to:
  /// **'Alarms & Reliability'**
  String get alarmsAndReliability;

  /// No description provided for @alarmSound.
  ///
  /// In en, this message translates to:
  /// **'Alarm sound'**
  String get alarmSound;

  /// No description provided for @alarmSoundDefault.
  ///
  /// In en, this message translates to:
  /// **'Device alarm sound'**
  String get alarmSoundDefault;

  /// No description provided for @alarmSoundUpdated.
  ///
  /// In en, this message translates to:
  /// **'Alarm sound updated'**
  String get alarmSoundUpdated;

  /// No description provided for @editDoseTime.
  ///
  /// In en, this message translates to:
  /// **'Tap to change this dose time'**
  String get editDoseTime;

  /// No description provided for @removeDoseTime.
  ///
  /// In en, this message translates to:
  /// **'Remove dose time'**
  String get removeDoseTime;

  /// No description provided for @timeAlreadyAdded.
  ///
  /// In en, this message translates to:
  /// **'That dose time is already on the schedule'**
  String get timeAlreadyAdded;

  /// No description provided for @reliabilityChecklist.
  ///
  /// In en, this message translates to:
  /// **'Reliability Checklist'**
  String get reliabilityChecklist;

  /// No description provided for @reliabilityChecklistSub.
  ///
  /// In en, this message translates to:
  /// **'Check background permissions & test alarms'**
  String get reliabilityChecklistSub;

  /// No description provided for @lockScreenPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Lock Screen Privacy'**
  String get lockScreenPrivacy;

  /// No description provided for @lockScreenPrivacySub.
  ///
  /// In en, this message translates to:
  /// **'Hide drug names on lock screen notifications'**
  String get lockScreenPrivacySub;

  /// No description provided for @reportsAndExport.
  ///
  /// In en, this message translates to:
  /// **'Reports & Export'**
  String get reportsAndExport;

  /// No description provided for @adherenceReports.
  ///
  /// In en, this message translates to:
  /// **'Adherence Reports'**
  String get adherenceReports;

  /// No description provided for @adherenceReportsSub.
  ///
  /// In en, this message translates to:
  /// **'View stats & export PDF report for doctor'**
  String get adherenceReportsSub;

  /// No description provided for @cloudSync.
  ///
  /// In en, this message translates to:
  /// **'Cloud Sync & Caregivers'**
  String get cloudSync;

  /// No description provided for @cloudSyncSub.
  ///
  /// In en, this message translates to:
  /// **'Sync with doctor / caregiver monitoring'**
  String get cloudSyncSub;

  /// No description provided for @medicalDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Medical Disclaimer & About'**
  String get medicalDisclaimer;

  /// No description provided for @disclaimerText.
  ///
  /// In en, this message translates to:
  /// **'DISCLAIMER: This application is a reminder tool only and does not provide medical advice. Always consult your healthcare provider regarding medication choices and dosages.'**
  String get disclaimerText;

  /// No description provided for @taken.
  ///
  /// In en, this message translates to:
  /// **'Taken'**
  String get taken;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @snooze.
  ///
  /// In en, this message translates to:
  /// **'Snooze'**
  String get snooze;

  /// No description provided for @missed.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get missed;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @nextDose.
  ///
  /// In en, this message translates to:
  /// **'Next Dose'**
  String get nextDose;

  /// No description provided for @dailyProgress.
  ///
  /// In en, this message translates to:
  /// **'Daily Progress'**
  String get dailyProgress;

  /// No description provided for @noDosesToday.
  ///
  /// In en, this message translates to:
  /// **'No doses scheduled for today.'**
  String get noDosesToday;

  /// No description provided for @greetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good Morning'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good Afternoon'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good Evening'**
  String get greetingEvening;

  /// No description provided for @remindersDelayed.
  ///
  /// In en, this message translates to:
  /// **'Reminders May Be Delayed'**
  String get remindersDelayed;

  /// No description provided for @batterySettingsAttention.
  ///
  /// In en, this message translates to:
  /// **'Battery or alarm settings need attention.'**
  String get batterySettingsAttention;

  /// No description provided for @notificationsNeedAttention.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications to receive reminders.'**
  String get notificationsNeedAttention;

  /// No description provided for @exactAlarmsNeedAttention.
  ///
  /// In en, this message translates to:
  /// **'Allow exact alarms for on-time reminders.'**
  String get exactAlarmsNeedAttention;

  /// No description provided for @batteryOptimizationNeedAttention.
  ///
  /// In en, this message translates to:
  /// **'Allow background activity to reduce delays.'**
  String get batteryOptimizationNeedAttention;

  /// No description provided for @notificationsAllowed.
  ///
  /// In en, this message translates to:
  /// **'Notifications allowed'**
  String get notificationsAllowed;

  /// No description provided for @notificationsPermissionDescription.
  ///
  /// In en, this message translates to:
  /// **'Needed to show and play medication reminders.'**
  String get notificationsPermissionDescription;

  /// No description provided for @exactAlarmsAllowed.
  ///
  /// In en, this message translates to:
  /// **'Exact alarms allowed'**
  String get exactAlarmsAllowed;

  /// No description provided for @exactAlarmsPermissionDescription.
  ///
  /// In en, this message translates to:
  /// **'Needed to deliver reminders at their scheduled times.'**
  String get exactAlarmsPermissionDescription;

  /// No description provided for @fullScreenAlarmsAllowed.
  ///
  /// In en, this message translates to:
  /// **'Full-screen alarms allowed'**
  String get fullScreenAlarmsAllowed;

  /// No description provided for @fullScreenAlarmsDescription.
  ///
  /// In en, this message translates to:
  /// **'Lets a due alarm open the medication screen over your lock screen.'**
  String get fullScreenAlarmsDescription;

  /// No description provided for @backgroundActivityAllowed.
  ///
  /// In en, this message translates to:
  /// **'Background activity allowed'**
  String get backgroundActivityAllowed;

  /// No description provided for @backgroundActivityDescription.
  ///
  /// In en, this message translates to:
  /// **'Helps Android deliver reminders while the app is closed.'**
  String get backgroundActivityDescription;

  /// No description provided for @reliabilityCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not check reminder settings. Check your device settings and try again.'**
  String get reliabilityCheckFailed;

  /// No description provided for @refreshStatus.
  ///
  /// In en, this message translates to:
  /// **'Refresh status'**
  String get refreshStatus;

  /// No description provided for @testReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Test reminder'**
  String get testReminderTitle;

  /// No description provided for @testReminderBody.
  ///
  /// In en, this message translates to:
  /// **'Your test alarm is scheduled.'**
  String get testReminderBody;

  /// No description provided for @testAlarmScheduled.
  ///
  /// In en, this message translates to:
  /// **'Test alarm scheduled in 10 seconds. Lock your screen to try it.'**
  String get testAlarmScheduled;

  /// No description provided for @chooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get chooseLanguage;

  /// No description provided for @chooseLanguageDescription.
  ///
  /// In en, this message translates to:
  /// **'You can change this later in Settings.'**
  String get chooseLanguageDescription;

  /// No description provided for @onboardingAlarmTitle.
  ///
  /// In en, this message translates to:
  /// **'Your reminder can ring like an alarm'**
  String get onboardingAlarmTitle;

  /// No description provided for @onboardingAlarmDescription.
  ///
  /// In en, this message translates to:
  /// **'When Android allows it, a full-screen reminder can wake the screen and show the medicine and dose.'**
  String get onboardingAlarmDescription;

  /// No description provided for @onboardingScheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Set a schedule that fits'**
  String get onboardingScheduleTitle;

  /// No description provided for @onboardingScheduleDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose daily times, selected weekdays, intervals, or individual dates for each medicine.'**
  String get onboardingScheduleDescription;

  /// No description provided for @onboardingTrackTitle.
  ///
  /// In en, this message translates to:
  /// **'See what is due today'**
  String get onboardingTrackTitle;

  /// No description provided for @onboardingTrackDescription.
  ///
  /// In en, this message translates to:
  /// **'Mark each dose as taken, snooze it, or skip it. Your schedule stays on this device.'**
  String get onboardingTrackDescription;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @alarmSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Set up medication alarms'**
  String get alarmSetupTitle;

  /// No description provided for @alarmSetupExplanation.
  ///
  /// In en, this message translates to:
  /// **'Android will ask to allow notifications, exact alarms, and full-screen alarms. Allow these so reminders can arrive on time and open over the lock screen when supported.'**
  String get alarmSetupExplanation;

  /// No description provided for @alarmSetupIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Setup could not finish. You can review alarm access in Settings.'**
  String get alarmSetupIncomplete;

  /// No description provided for @doseAlertTitle.
  ///
  /// In en, this message translates to:
  /// **'Medication dose'**
  String get doseAlertTitle;

  /// No description provided for @doseAtTime.
  ///
  /// In en, this message translates to:
  /// **'Scheduled for {time}'**
  String doseAtTime(String time);

  /// No description provided for @alarmDoseUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Dose details are unavailable. Return to the app and check your schedule.'**
  String get alarmDoseUnavailable;

  /// No description provided for @doseTakenConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Dose marked as taken.'**
  String get doseTakenConfirmation;

  /// No description provided for @doseSnoozedConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Reminder snoozed.'**
  String get doseSnoozedConfirmation;

  /// No description provided for @alarmActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not update this dose. Please try again.'**
  String get alarmActionFailed;

  /// No description provided for @todaySummaryHeading.
  ///
  /// In en, this message translates to:
  /// **'Today\'s doses'**
  String get todaySummaryHeading;

  /// No description provided for @fix.
  ///
  /// In en, this message translates to:
  /// **'Fix'**
  String get fix;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @appFullyReliable.
  ///
  /// In en, this message translates to:
  /// **'App is Fully Reliable'**
  String get appFullyReliable;

  /// No description provided for @allPermissionsConfigured.
  ///
  /// In en, this message translates to:
  /// **'All necessary system permissions are properly configured.'**
  String get allPermissionsConfigured;

  /// No description provided for @reliabilityActionRequired.
  ///
  /// In en, this message translates to:
  /// **'Reliability Action Required'**
  String get reliabilityActionRequired;

  /// No description provided for @permissionsMissing.
  ///
  /// In en, this message translates to:
  /// **'Some permissions are missing. Alarms may be silenced by Android.'**
  String get permissionsMissing;

  /// No description provided for @testAlarm.
  ///
  /// In en, this message translates to:
  /// **'Test Alarm (10s)'**
  String get testAlarm;

  /// No description provided for @backgroundSettingsGuide.
  ///
  /// In en, this message translates to:
  /// **'Background Settings Guide'**
  String get backgroundSettingsGuide;

  /// No description provided for @detectedManufacturer.
  ///
  /// In en, this message translates to:
  /// **'Detected Device Manufacturer'**
  String get detectedManufacturer;

  /// No description provided for @manufacturerInstructions.
  ///
  /// In en, this message translates to:
  /// **'Manufacturer Specific Instructions'**
  String get manufacturerInstructions;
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
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
