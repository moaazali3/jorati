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
  /// **'Jor\'ati'**
  String get appTitle;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @appointments.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get appointments;

  /// No description provided for @caregivers.
  ///
  /// In en, this message translates to:
  /// **'Caregivers'**
  String get caregivers;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// No description provided for @nextStep.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get nextStep;

  /// No description provided for @medicationDetailsStep.
  ///
  /// In en, this message translates to:
  /// **'Medication details'**
  String get medicationDetailsStep;

  /// No description provided for @scheduleStep.
  ///
  /// In en, this message translates to:
  /// **'Schedule and reminders'**
  String get scheduleStep;

  /// No description provided for @caregiverPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Caregivers'**
  String get caregiverPageTitle;

  /// No description provided for @caregiverImageDescription.
  ///
  /// In en, this message translates to:
  /// **'A caregiver helping an older adult organize medication'**
  String get caregiverImageDescription;

  /// No description provided for @doseImageDescription.
  ///
  /// In en, this message translates to:
  /// **'A pill organizer and medication essentials'**
  String get doseImageDescription;

  /// No description provided for @syncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get syncNow;

  /// No description provided for @inviteCaregiver.
  ///
  /// In en, this message translates to:
  /// **'Invite a caregiver'**
  String get inviteCaregiver;

  /// No description provided for @caregiverInviteDescription.
  ///
  /// In en, this message translates to:
  /// **'Create an invite code to connect with someone who helps manage your medication routine.'**
  String get caregiverInviteDescription;

  /// No description provided for @inviteCode.
  ///
  /// In en, this message translates to:
  /// **'Invite code'**
  String get inviteCode;

  /// No description provided for @generateInviteCode.
  ///
  /// In en, this message translates to:
  /// **'Generate invite code'**
  String get generateInviteCode;

  /// No description provided for @generatingInviteCode.
  ///
  /// In en, this message translates to:
  /// **'Generating code…'**
  String get generatingInviteCode;

  /// No description provided for @codeCopied.
  ///
  /// In en, this message translates to:
  /// **'Invite code copied'**
  String get codeCopied;

  /// No description provided for @noLinkedCaregivers.
  ///
  /// In en, this message translates to:
  /// **'No caregivers connected yet'**
  String get noLinkedCaregivers;

  /// No description provided for @caregiverConnectionHelp.
  ///
  /// In en, this message translates to:
  /// **'Connected caregivers will appear here when the service is available.'**
  String get caregiverConnectionHelp;

  /// No description provided for @recentCaregiverAlerts.
  ///
  /// In en, this message translates to:
  /// **'Recent caregiver alerts'**
  String get recentCaregiverAlerts;

  /// No description provided for @noCaregiverAlerts.
  ///
  /// In en, this message translates to:
  /// **'No caregiver alerts yet'**
  String get noCaregiverAlerts;

  /// No description provided for @caregiverAlertsHelp.
  ///
  /// In en, this message translates to:
  /// **'Alerts will appear here when caregiver notifications are available.'**
  String get caregiverAlertsHelp;

  /// No description provided for @inviteGenerationFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not create an invite code'**
  String get inviteGenerationFailed;

  /// No description provided for @cloudSyncComplete.
  ///
  /// In en, this message translates to:
  /// **'Sync completed'**
  String get cloudSyncComplete;

  /// No description provided for @cloudSyncFailed.
  ///
  /// In en, this message translates to:
  /// **'Sync could not be completed'**
  String get cloudSyncFailed;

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

  /// No description provided for @editStock.
  ///
  /// In en, this message translates to:
  /// **'Edit Stock'**
  String get editStock;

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

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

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

  /// No description provided for @medicationFormPrompt.
  ///
  /// In en, this message translates to:
  /// **'Choose the medicine form'**
  String get medicationFormPrompt;

  /// No description provided for @doseUnitPrompt.
  ///
  /// In en, this message translates to:
  /// **'Choose how the dose is measured'**
  String get doseUnitPrompt;

  /// No description provided for @formTablet.
  ///
  /// In en, this message translates to:
  /// **'Tablet'**
  String get formTablet;

  /// No description provided for @formCapsule.
  ///
  /// In en, this message translates to:
  /// **'Capsule'**
  String get formCapsule;

  /// No description provided for @formSyrup.
  ///
  /// In en, this message translates to:
  /// **'Syrup'**
  String get formSyrup;

  /// No description provided for @formDrops.
  ///
  /// In en, this message translates to:
  /// **'Drops'**
  String get formDrops;

  /// No description provided for @formInhaler.
  ///
  /// In en, this message translates to:
  /// **'Inhaler'**
  String get formInhaler;

  /// No description provided for @formInjection.
  ///
  /// In en, this message translates to:
  /// **'Injection'**
  String get formInjection;

  /// No description provided for @formCream.
  ///
  /// In en, this message translates to:
  /// **'Cream'**
  String get formCream;

  /// No description provided for @formOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get formOther;

  /// No description provided for @unitTablets.
  ///
  /// In en, this message translates to:
  /// **'Tablets'**
  String get unitTablets;

  /// No description provided for @unitCapsules.
  ///
  /// In en, this message translates to:
  /// **'Capsules'**
  String get unitCapsules;

  /// No description provided for @unitMilliliters.
  ///
  /// In en, this message translates to:
  /// **'mL'**
  String get unitMilliliters;

  /// No description provided for @unitDrops.
  ///
  /// In en, this message translates to:
  /// **'Drops'**
  String get unitDrops;

  /// No description provided for @unitPuffs.
  ///
  /// In en, this message translates to:
  /// **'Puffs'**
  String get unitPuffs;

  /// No description provided for @unitApplications.
  ///
  /// In en, this message translates to:
  /// **'Applications'**
  String get unitApplications;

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

  /// No description provided for @scheduleGuideTitle.
  ///
  /// In en, this message translates to:
  /// **'What this schedule means'**
  String get scheduleGuideTitle;

  /// No description provided for @scheduleHelpDaily.
  ///
  /// In en, this message translates to:
  /// **'Repeats at every selected time, every day.'**
  String get scheduleHelpDaily;

  /// No description provided for @scheduleHelpWeekdays.
  ///
  /// In en, this message translates to:
  /// **'Repeats only on the weekdays you select.'**
  String get scheduleHelpWeekdays;

  /// No description provided for @scheduleHelpEveryHours.
  ///
  /// In en, this message translates to:
  /// **'Repeats after a fixed number of hours, starting from the first dose time.'**
  String get scheduleHelpEveryHours;

  /// No description provided for @scheduleHelpEveryDays.
  ///
  /// In en, this message translates to:
  /// **'Repeats on a chosen number of days, at the selected times.'**
  String get scheduleHelpEveryDays;

  /// No description provided for @scheduleHelpCycle.
  ///
  /// In en, this message translates to:
  /// **'Alternates between treatment days and break days, then starts again.'**
  String get scheduleHelpCycle;

  /// No description provided for @scheduleHelpAsNeeded.
  ///
  /// In en, this message translates to:
  /// **'No automatic alarms. Record each dose when needed and keep the minimum gap between doses.'**
  String get scheduleHelpAsNeeded;

  /// No description provided for @scheduleHelpSelectedDates.
  ///
  /// In en, this message translates to:
  /// **'Only the dates and times you add below will be scheduled.'**
  String get scheduleHelpSelectedDates;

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

  /// No description provided for @listScheduleLabel.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get listScheduleLabel;

  /// No description provided for @listScheduleUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Schedule unavailable'**
  String get listScheduleUnavailable;

  /// No description provided for @listNoSchedule.
  ///
  /// In en, this message translates to:
  /// **'No schedule set'**
  String get listNoSchedule;

  /// No description provided for @listStockLabel.
  ///
  /// In en, this message translates to:
  /// **'Stock'**
  String get listStockLabel;

  /// No description provided for @listStockUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Stock status unavailable'**
  String get listStockUnavailable;

  /// No description provided for @listInventoryNotTracked.
  ///
  /// In en, this message translates to:
  /// **'Stock not tracked'**
  String get listInventoryNotTracked;

  /// No description provided for @listLowStock.
  ///
  /// In en, this message translates to:
  /// **'Low stock'**
  String get listLowStock;

  /// No description provided for @listStockAvailable.
  ///
  /// In en, this message translates to:
  /// **'In stock'**
  String get listStockAvailable;

  /// No description provided for @stockUpdated.
  ///
  /// In en, this message translates to:
  /// **'Stock updated'**
  String get stockUpdated;

  /// No description provided for @invalidStockValue.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid stock amount (zero or more).'**
  String get invalidStockValue;

  /// No description provided for @listScheduleDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily · {times}'**
  String listScheduleDaily(String times);

  /// No description provided for @listScheduleWeekdays.
  ///
  /// In en, this message translates to:
  /// **'{days} · {times}'**
  String listScheduleWeekdays(String days, String times);

  /// No description provided for @listScheduleEveryHours.
  ///
  /// In en, this message translates to:
  /// **'Every {hours} hours'**
  String listScheduleEveryHours(int hours);

  /// No description provided for @listScheduleEveryDays.
  ///
  /// In en, this message translates to:
  /// **'Every {days} days · {times}'**
  String listScheduleEveryDays(int days, String times);

  /// No description provided for @listScheduleCycle.
  ///
  /// In en, this message translates to:
  /// **'{onDays} days on · {offDays} days off · {times}'**
  String listScheduleCycle(int onDays, int offDays, String times);

  /// No description provided for @listScheduleAsNeeded.
  ///
  /// In en, this message translates to:
  /// **'As needed · {hours}h between doses'**
  String listScheduleAsNeeded(int hours);

  /// No description provided for @listScheduleSelectedDates.
  ///
  /// In en, this message translates to:
  /// **'{count} scheduled doses'**
  String listScheduleSelectedDates(int count);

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

  /// No description provided for @dashboardLowStockTitle.
  ///
  /// In en, this message translates to:
  /// **'Running low'**
  String get dashboardLowStockTitle;

  /// No description provided for @dashboardLowStockDescription.
  ///
  /// In en, this message translates to:
  /// **'These medicines are at or below their refill threshold.'**
  String get dashboardLowStockDescription;

  /// No description provided for @dashboardStockAmount.
  ///
  /// In en, this message translates to:
  /// **'{quantity} {unit} left · alert at {threshold}'**
  String dashboardStockAmount(String quantity, String unit, String threshold);

  /// No description provided for @dashboardManageStock.
  ///
  /// In en, this message translates to:
  /// **'Manage stock'**
  String get dashboardManageStock;

  /// No description provided for @dashboardStockCheckUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Medication stock could not be checked.'**
  String get dashboardStockCheckUnavailable;

  /// No description provided for @dashboardRetryStockCheck.
  ///
  /// In en, this message translates to:
  /// **'Retry stock check'**
  String get dashboardRetryStockCheck;

  /// No description provided for @dashboardMoreLowStock.
  ///
  /// In en, this message translates to:
  /// **'+{count} more'**
  String dashboardMoreLowStock(int count);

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
  /// **'Time for your dose'**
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

  /// No description provided for @doseAlreadyRecorded.
  ///
  /// In en, this message translates to:
  /// **'This dose was already recorded.'**
  String get doseAlreadyRecorded;

  /// No description provided for @doseTakenConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Dose marked as taken.'**
  String get doseTakenConfirmation;

  /// No description provided for @doseSnoozedConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Reminder snoozed for {minutes} minutes.'**
  String doseSnoozedConfirmation(int minutes);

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

  /// No description provided for @manufacturerInstructions.
  ///
  /// In en, this message translates to:
  /// **'Manufacturer Specific Instructions'**
  String get manufacturerInstructions;

  /// No description provided for @medCabinetTitle.
  ///
  /// In en, this message translates to:
  /// **'Medication Cabinet'**
  String get medCabinetTitle;

  /// No description provided for @medCabinetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Medicines & Inventory'**
  String get medCabinetSubtitle;

  /// No description provided for @medsRegisteredCount.
  ///
  /// In en, this message translates to:
  /// **'{count} registered medications'**
  String medsRegisteredCount(int count);

  /// No description provided for @stockAlertCount.
  ///
  /// In en, this message translates to:
  /// **'Stock alert ({count})'**
  String stockAlertCount(int count);

  /// No description provided for @searchMedicineHint.
  ///
  /// In en, this message translates to:
  /// **'Search medicine name...'**
  String get searchMedicineHint;

  /// No description provided for @voiceSearch.
  ///
  /// In en, this message translates to:
  /// **'Voice search'**
  String get voiceSearch;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get filterDaily;

  /// No description provided for @filterAsNeeded.
  ///
  /// In en, this message translates to:
  /// **'As Needed'**
  String get filterAsNeeded;

  /// No description provided for @filterLowStock.
  ///
  /// In en, this message translates to:
  /// **'Low Stock'**
  String get filterLowStock;

  /// No description provided for @scheduledTime.
  ///
  /// In en, this message translates to:
  /// **'Scheduled Time'**
  String get scheduledTime;

  /// No description provided for @medType.
  ///
  /// In en, this message translates to:
  /// **'Medication Type'**
  String get medType;

  /// No description provided for @stockStatus.
  ///
  /// In en, this message translates to:
  /// **'Stock Status'**
  String get stockStatus;

  /// No description provided for @stockStable.
  ///
  /// In en, this message translates to:
  /// **'Available & Stable'**
  String get stockStable;

  /// No description provided for @refillRequest.
  ///
  /// In en, this message translates to:
  /// **'Request Refill'**
  String get refillRequest;

  /// No description provided for @refillSent.
  ///
  /// In en, this message translates to:
  /// **'Refill request sent to partner pharmacy'**
  String get refillSent;

  /// No description provided for @remainingPillsOnly.
  ///
  /// In en, this message translates to:
  /// **'Remaining: {count} only'**
  String remainingPillsOnly(String count);

  /// No description provided for @remainingDaysAlert.
  ///
  /// In en, this message translates to:
  /// **'Low supply! Please reorder soon'**
  String get remainingDaysAlert;

  /// No description provided for @monthlyDeliveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Monthly Medication Delivery'**
  String get monthlyDeliveryTitle;

  /// No description provided for @monthlyDeliveryDesc.
  ///
  /// In en, this message translates to:
  /// **'Your health caregiver can arrange home delivery for chronic condition medicines before they run out.'**
  String get monthlyDeliveryDesc;

  /// No description provided for @addNewMedicationButton.
  ///
  /// In en, this message translates to:
  /// **'Add New Medication'**
  String get addNewMedicationButton;

  /// No description provided for @recordDose.
  ///
  /// In en, this message translates to:
  /// **'Record Dose'**
  String get recordDose;

  /// No description provided for @doseRecordedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Dose recorded successfully'**
  String get doseRecordedSuccess;

  /// No description provided for @seniorGreetingDefault.
  ///
  /// In en, this message translates to:
  /// **'Good morning, Uncle Abu Ahmed 🌸'**
  String get seniorGreetingDefault;

  /// No description provided for @seniorGreetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon, Uncle Abu Ahmed 🌸'**
  String get seniorGreetingAfternoon;

  /// No description provided for @worksOffline.
  ///
  /// In en, this message translates to:
  /// **'Works offline'**
  String get worksOffline;

  /// No description provided for @heroNextDoseHeader.
  ///
  /// In en, this message translates to:
  /// **'Next dose in {minutes} min • {time}'**
  String heroNextDoseHeader(int minutes, String time);

  /// No description provided for @heroNextDoseDue.
  ///
  /// In en, this message translates to:
  /// **'Dose due now • {time}'**
  String heroNextDoseDue(String time);

  /// No description provided for @takeDoseNow.
  ///
  /// In en, this message translates to:
  /// **'I took it'**
  String get takeDoseNow;

  /// No description provided for @snoozeMinutes.
  ///
  /// In en, this message translates to:
  /// **'Snooze {minutes} min'**
  String snoozeMinutes(int minutes);

  /// No description provided for @skipDose.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skipDose;

  /// No description provided for @skipDoseConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Skip this dose?'**
  String get skipDoseConfirmTitle;

  /// No description provided for @skipDoseConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure? This dose will not be recorded.'**
  String get skipDoseConfirmBody;

  /// No description provided for @todayProgressCount.
  ///
  /// In en, this message translates to:
  /// **'Taken {taken} of {total} doses today'**
  String todayProgressCount(int taken, int total);

  /// No description provided for @todayProgressPraiseAll.
  ///
  /// In en, this message translates to:
  /// **'Great job! All today\'s doses completed 🌟'**
  String get todayProgressPraiseAll;

  /// No description provided for @todayProgressPraisePart.
  ///
  /// In en, this message translates to:
  /// **'Great start, {remaining} doses remaining for today!'**
  String todayProgressPraisePart(String remaining);

  /// No description provided for @caregiverSyncBar.
  ///
  /// In en, this message translates to:
  /// **'Shared with your caregiver Ahmed • Verified'**
  String get caregiverSyncBar;

  /// No description provided for @caregiverSyncOffline.
  ///
  /// In en, this message translates to:
  /// **'Data saved on your device and syncs automatically'**
  String get caregiverSyncOffline;

  /// No description provided for @instructionMealAfter.
  ///
  /// In en, this message translates to:
  /// **'Right after meal'**
  String get instructionMealAfter;

  /// No description provided for @instructionMealBefore.
  ///
  /// In en, this message translates to:
  /// **'30 min before meal'**
  String get instructionMealBefore;

  /// No description provided for @instructionMealWith.
  ///
  /// In en, this message translates to:
  /// **'With food'**
  String get instructionMealWith;

  /// No description provided for @instructionNone.
  ///
  /// In en, this message translates to:
  /// **'With a glass of water'**
  String get instructionNone;

  /// No description provided for @doseCategoryDiabetes.
  ///
  /// In en, this message translates to:
  /// **'Diabetes Management'**
  String get doseCategoryDiabetes;

  /// No description provided for @doseCategoryHypertension.
  ///
  /// In en, this message translates to:
  /// **'Blood Pressure'**
  String get doseCategoryHypertension;

  /// No description provided for @doseCategoryHeart.
  ///
  /// In en, this message translates to:
  /// **'Heart Health'**
  String get doseCategoryHeart;

  /// No description provided for @doseCategoryGeneral.
  ///
  /// In en, this message translates to:
  /// **'Essential Care'**
  String get doseCategoryGeneral;

  /// No description provided for @userName.
  ///
  /// In en, this message translates to:
  /// **'User Name'**
  String get userName;

  /// No description provided for @enterYourName.
  ///
  /// In en, this message translates to:
  /// **'What is your name?'**
  String get enterYourName;

  /// No description provided for @enterYourNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your name...'**
  String get enterYourNameHint;

  /// No description provided for @enterYourNameSubtitle.
  ///
  /// In en, this message translates to:
  /// **'So we can personalize your reminders and greeting'**
  String get enterYourNameSubtitle;

  /// No description provided for @notSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSet;

  /// No description provided for @saveName.
  ///
  /// In en, this message translates to:
  /// **'Save Name'**
  String get saveName;

  /// No description provided for @greetingWithName.
  ///
  /// In en, this message translates to:
  /// **'Good morning, {name} 🌸'**
  String greetingWithName(String name);

  /// No description provided for @greetingWithNameAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon, {name} 🌸'**
  String greetingWithNameAfternoon(String name);

  /// No description provided for @noCaregiversLinked.
  ///
  /// In en, this message translates to:
  /// **'Link a caregiver to keep your family updated'**
  String get noCaregiversLinked;

  /// No description provided for @addCaregiverAction.
  ///
  /// In en, this message translates to:
  /// **'Add Caregiver'**
  String get addCaregiverAction;

  /// No description provided for @waterGuidance.
  ///
  /// In en, this message translates to:
  /// **'With a glass of water'**
  String get waterGuidance;

  /// No description provided for @localDataSecure.
  ///
  /// In en, this message translates to:
  /// **'Data is securely stored on this device 🔒'**
  String get localDataSecure;

  /// No description provided for @quickSuggestions.
  ///
  /// In en, this message translates to:
  /// **'Common medications:'**
  String get quickSuggestions;

  /// No description provided for @mealTimingPrompt.
  ///
  /// In en, this message translates to:
  /// **'Meal timing'**
  String get mealTimingPrompt;

  /// No description provided for @decrementDose.
  ///
  /// In en, this message translates to:
  /// **'Decrease dose'**
  String get decrementDose;

  /// No description provided for @incrementDose.
  ///
  /// In en, this message translates to:
  /// **'Increase dose'**
  String get incrementDose;

  /// No description provided for @alarmSoundActive.
  ///
  /// In en, this message translates to:
  /// **'Alarm sound active 🔔'**
  String get alarmSoundActive;

  /// No description provided for @alarmVibrateActive.
  ///
  /// In en, this message translates to:
  /// **'Vibration active 📳'**
  String get alarmVibrateActive;

  /// No description provided for @alarmDueNow.
  ///
  /// In en, this message translates to:
  /// **'Time to take your medication'**
  String get alarmDueNow;

  /// No description provided for @alarmCaregiverReassurance.
  ///
  /// In en, this message translates to:
  /// **'Caregiver will be notified if no response in 30 min'**
  String get alarmCaregiverReassurance;

  /// No description provided for @alarmCaregiverEscalationTitle.
  ///
  /// In en, this message translates to:
  /// **'Extra protection for you and family'**
  String get alarmCaregiverEscalationTitle;

  /// No description provided for @alarmRecordAndStop.
  ///
  /// In en, this message translates to:
  /// **'Record dose & stop alarm'**
  String get alarmRecordAndStop;

  /// No description provided for @alarmSnoozeSub.
  ///
  /// In en, this message translates to:
  /// **'Remind me again in {minutes} min'**
  String alarmSnoozeSub(int minutes);

  /// No description provided for @alarmDelightTakenTitle.
  ///
  /// In en, this message translates to:
  /// **'Good health & wellness!'**
  String get alarmDelightTakenTitle;

  /// No description provided for @alarmDelightTakenBody.
  ///
  /// In en, this message translates to:
  /// **'Dose recorded successfully and alarm silenced.'**
  String get alarmDelightTakenBody;

  /// No description provided for @alarmDelightDone.
  ///
  /// In en, this message translates to:
  /// **'All done'**
  String get alarmDelightDone;

  /// No description provided for @alarmLeaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave without choosing?'**
  String get alarmLeaveTitle;

  /// No description provided for @alarmLeaveBody.
  ///
  /// In en, this message translates to:
  /// **'You haven't chosen an action yet. The dose will stay unrecorded.'**
  String get alarmLeaveBody;

  /// No description provided for @leave.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get leave;

  /// No description provided for @homeLocationGuidance.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get homeLocationGuidance;

  /// No description provided for @doseOfToday.
  ///
  /// In en, this message translates to:
  /// **'Dose {current} of {total} today'**
  String doseOfToday(int current, int total);

  /// No description provided for @stockRemaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining: {amount} {unit}'**
  String stockRemaining(String amount, String unit);

  /// No description provided for @linkPatientOrCaregiver.
  ///
  /// In en, this message translates to:
  /// **'Link Patient or Caregiver'**
  String get linkPatientOrCaregiver;

  /// No description provided for @enterInviteCodeHelp.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6 to 8 character invite code:'**
  String get enterInviteCodeHelp;

  /// No description provided for @linkNow.
  ///
  /// In en, this message translates to:
  /// **'Link Now'**
  String get linkNow;

  /// No description provided for @accountLinkedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Account linked successfully via invite code!'**
  String get accountLinkedSuccess;

  /// No description provided for @linkFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to link invite'**
  String get linkFailed;

  /// No description provided for @serverSettings.
  ///
  /// In en, this message translates to:
  /// **'Server Settings'**
  String get serverSettings;

  /// No description provided for @serverUrl.
  ///
  /// In en, this message translates to:
  /// **'Server URL'**
  String get serverUrl;

  /// No description provided for @serverUrlNote.
  ///
  /// In en, this message translates to:
  /// **'Note: For Android emulator use http://10.0.2.2:5000, for real devices use your local IP.'**
  String get serverUrlNote;

  /// No description provided for @serverUrlUpdated.
  ///
  /// In en, this message translates to:
  /// **'Server URL updated successfully!'**
  String get serverUrlUpdated;

  /// No description provided for @linkPatientEnterCode.
  ///
  /// In en, this message translates to:
  /// **'Link Patient (Enter Code)'**
  String get linkPatientEnterCode;

  /// No description provided for @previewCaregiverDashboard.
  ///
  /// In en, this message translates to:
  /// **'Preview Patient Care Dashboard (Caregiver Mode)'**
  String get previewCaregiverDashboard;

  /// No description provided for @followDoses.
  ///
  /// In en, this message translates to:
  /// **'View Doses'**
  String get followDoses;

  /// No description provided for @caregiverDashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Patient Care Dashboard'**
  String get caregiverDashboardTitle;

  /// No description provided for @caregiverRole.
  ///
  /// In en, this message translates to:
  /// **'Caregiver'**
  String get caregiverRole;

  /// No description provided for @connectedPatient.
  ///
  /// In en, this message translates to:
  /// **'Linked Patient'**
  String get connectedPatient;

  /// No description provided for @dosesTaken.
  ///
  /// In en, this message translates to:
  /// **'Taken'**
  String get dosesTaken;

  /// No description provided for @dosesMissed.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get dosesMissed;

  /// No description provided for @dosesPending.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get dosesPending;

  /// No description provided for @reassureWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Check in (WhatsApp/Share)'**
  String get reassureWhatsApp;

  /// No description provided for @caregiverAdministeredDose.
  ///
  /// In en, this message translates to:
  /// **'I gave the dose myself'**
  String get caregiverAdministeredDose;

  /// No description provided for @patientAdherenceHigh.
  ///
  /// In en, this message translates to:
  /// **'Excellent Adherence'**
  String get patientAdherenceHigh;

  /// No description provided for @patientAdherenceNeedsAttention.
  ///
  /// In en, this message translates to:
  /// **'Needs Attention'**
  String get patientAdherenceNeedsAttention;

  /// No description provided for @chooseRoleTitle.
  ///
  /// In en, this message translates to:
  /// **'How will you use Jor\'ati?'**
  String get chooseRoleTitle;

  /// No description provided for @chooseRoleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your role now — you can switch anytime in Settings.'**
  String get chooseRoleSubtitle;

  /// No description provided for @rolePatientTitle.
  ///
  /// In en, this message translates to:
  /// **'Patient / Personal Use'**
  String get rolePatientTitle;

  /// No description provided for @rolePatientDescription.
  ///
  /// In en, this message translates to:
  /// **'I manage my own medication schedule and daily alarms.'**
  String get rolePatientDescription;

  /// No description provided for @roleCaregiverTitle.
  ///
  /// In en, this message translates to:
  /// **'Caregiver / Family Member'**
  String get roleCaregiverTitle;

  /// No description provided for @roleCaregiverDescription.
  ///
  /// In en, this message translates to:
  /// **'I check in on a loved one\'s doses and adherence.'**
  String get roleCaregiverDescription;

  /// No description provided for @accountRole.
  ///
  /// In en, this message translates to:
  /// **'Account Role'**
  String get accountRole;

  /// No description provided for @switchAccountRole.
  ///
  /// In en, this message translates to:
  /// **'Switch Account Role'**
  String get switchAccountRole;

  /// No description provided for @adherenceAndReportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Adherence & Reports'**
  String get adherenceAndReportsTitle;

  /// No description provided for @streakDaysTitle.
  ///
  /// In en, this message translates to:
  /// **'{days}-Day Streak!'**
  String streakDaysTitle(int days);

  /// No description provided for @streakEncouragement.
  ///
  /// In en, this message translates to:
  /// **'Great job taking your medications consistently.'**
  String get streakEncouragement;

  /// No description provided for @streakEmptyEncouragement.
  ///
  /// In en, this message translates to:
  /// **'Log your doses today to start building your streak.'**
  String get streakEmptyEncouragement;

  /// No description provided for @adherenceRateLabel.
  ///
  /// In en, this message translates to:
  /// **'Adherence'**
  String get adherenceRateLabel;

  /// No description provided for @weeklyOverviewHeading.
  ///
  /// In en, this message translates to:
  /// **'Weekly Overview'**
  String get weeklyOverviewHeading;

  /// No description provided for @reportPeriodLast7Days.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get reportPeriodLast7Days;

  /// No description provided for @reportPeriodLast30Days.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get reportPeriodLast30Days;

  /// No description provided for @reportTemplatesHeading.
  ///
  /// In en, this message translates to:
  /// **'Report Templates (PDF)'**
  String get reportTemplatesHeading;

  /// No description provided for @reportTemplatesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick the format that best fits your doctor visit or family follow-up.'**
  String get reportTemplatesSubtitle;

  /// No description provided for @reportTemplateDoctorTitle.
  ///
  /// In en, this message translates to:
  /// **'Doctor Adherence Summary'**
  String get reportTemplateDoctorTitle;

  /// No description provided for @reportTemplateDoctorDesc.
  ///
  /// In en, this message translates to:
  /// **'Adherence rate, taken vs. missed doses, active medications, and doctor notes box.'**
  String get reportTemplateDoctorDesc;

  /// No description provided for @reportTemplateScheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Current Medication Sheet'**
  String get reportTemplateScheduleTitle;

  /// No description provided for @reportTemplateScheduleDesc.
  ///
  /// In en, this message translates to:
  /// **'Clean printable list of active medications, doses, instructions, and critical flags.'**
  String get reportTemplateScheduleDesc;

  /// No description provided for @reportTemplateLogTitle.
  ///
  /// In en, this message translates to:
  /// **'Detailed Dose History'**
  String get reportTemplateLogTitle;

  /// No description provided for @reportTemplateLogDesc.
  ///
  /// In en, this message translates to:
  /// **'Chronological log of each dose status (taken, missed, skipped, snoozed).'**
  String get reportTemplateLogDesc;

  /// No description provided for @exportSelectedPdfReport.
  ///
  /// In en, this message translates to:
  /// **'Export & Share PDF Report'**
  String get exportSelectedPdfReport;

  /// No description provided for @exportBackupJsonButton.
  ///
  /// In en, this message translates to:
  /// **'Export Backup (JSON)'**
  String get exportBackupJsonButton;

  /// No description provided for @reportExportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Report generated successfully.'**
  String get reportExportSuccess;

  /// No description provided for @reportExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not export report'**
  String get reportExportFailed;

  /// No description provided for @noDataForReportPeriod.
  ///
  /// In en, this message translates to:
  /// **'No recorded doses in this period yet.'**
  String get noDataForReportPeriod;

  /// No description provided for @monitoringTab.
  ///
  /// In en, this message translates to:
  /// **'Monitoring'**
  String get monitoringTab;

  /// No description provided for @caregiverSignInTitle.
  ///
  /// In en, this message translates to:
  /// **'Caregiver Account'**
  String get caregiverSignInTitle;

  /// No description provided for @caregiverSignInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'To check in on a loved one\'s medications remotely, sign in or create an account.'**
  String get caregiverSignInSubtitle;

  /// No description provided for @createAccountLabel.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccountLabel;

  /// No description provided for @signInLabel.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signInLabel;

  /// No description provided for @fullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullNameLabel;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @haveAccountSignIn.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Sign in'**
  String get haveAccountSignIn;

  /// No description provided for @noAccountCreate.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? Create one'**
  String get noAccountCreate;

  /// No description provided for @caregiverInviteStepTitle.
  ///
  /// In en, this message translates to:
  /// **'Link a Patient Now'**
  String get caregiverInviteStepTitle;

  /// No description provided for @caregiverInviteStepSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ask the patient for their invite code (from their Caregivers tab) and enter it below.'**
  String get caregiverInviteStepSubtitle;

  /// No description provided for @skipForNow.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get skipForNow;

  /// No description provided for @caregiverHomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Patient Monitoring'**
  String get caregiverHomeTitle;

  /// No description provided for @linkedPatientsHeading.
  ///
  /// In en, this message translates to:
  /// **'People You Follow'**
  String get linkedPatientsHeading;

  /// No description provided for @noLinkedPatientsYet.
  ///
  /// In en, this message translates to:
  /// **'No linked patients yet'**
  String get noLinkedPatientsYet;

  /// No description provided for @caregiverEmptyInstructions.
  ///
  /// In en, this message translates to:
  /// **'Ask the patient to generate an invite code in their app, then tap \"Link Patient\" to connect and monitor their doses live.'**
  String get caregiverEmptyInstructions;

  /// No description provided for @signInRequiredForCaregiver.
  ///
  /// In en, this message translates to:
  /// **'Sign in to enable live family follow-up'**
  String get signInRequiredForCaregiver;

  /// No description provided for @signInToContinue.
  ///
  /// In en, this message translates to:
  /// **'Sign In / Create Account'**
  String get signInToContinue;

  /// No description provided for @signInToGenerateInvite.
  ///
  /// In en, this message translates to:
  /// **'To generate an invite code and share adherence with your family, sign in with a cloud account first.'**
  String get signInToGenerateInvite;

  /// No description provided for @authWelcomeBackTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get authWelcomeBackTitle;

  /// No description provided for @authWelcomeBackSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to sync your medications and stay connected with family.'**
  String get authWelcomeBackSubtitle;

  /// No description provided for @authCreateAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create a cloud account to link caregivers and back up your data.'**
  String get authCreateAccountSubtitle;

  /// No description provided for @phoneOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone Number (Optional)'**
  String get phoneOptionalLabel;

  /// No description provided for @validationNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your full name'**
  String get validationNameRequired;

  /// No description provided for @validationEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address'**
  String get validationEmailInvalid;

  /// No description provided for @validationPasswordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get validationPasswordTooShort;

  /// No description provided for @authSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Signed in successfully!'**
  String get authSuccessMessage;

  /// No description provided for @signedInAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Signed-In Account'**
  String get signedInAccountTitle;

  /// No description provided for @signOutLabel.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get signOutLabel;

  /// No description provided for @signedOutMessage.
  ///
  /// In en, this message translates to:
  /// **'Signed out successfully'**
  String get signedOutMessage;

  /// No description provided for @cloudAccountVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified Cloud Account'**
  String get cloudAccountVerified;

  /// No description provided for @accountAndSyncTitle.
  ///
  /// In en, this message translates to:
  /// **'Account & Sync'**
  String get accountAndSyncTitle;

  /// No description provided for @localAccountTapToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Local account • Tap to sign in or create an account'**
  String get localAccountTapToSignIn;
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
