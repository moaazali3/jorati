# Manual Test Plan (Release & Reliability Verification)

## Test Case 1: App Terminated / Killed Alarm
1. Open Medication Reminder and tap "Reliability Checklist".
2. Tap "Test Alarm (Fires in 10s)".
3. Immediately swipe away / kill the Medication Reminder app from recent apps.
4. Lock the screen and wait 10 seconds.
5. **Expected Result**: Full-screen Alarm view appears over lock screen with looping sound and TAKEN / SNOOZE / SKIP buttons.

## Test Case 2: Device Reboot Recovery
1. Add a medication scheduled for 5 minutes in the future.
2. Reboot the Android phone / emulator.
3. Do NOT open the app after boot finishes.
4. **Expected Result**: `ScheduledNotificationBootReceiver` triggers on `BOOT_COMPLETED` and the alarm rings on time.

## Test Case 3: Airplane Mode / Offline Behavior
1. Enable Airplane Mode.
2. Add a new medication and log doses.
3. **Expected Result**: All CRUD operations, alarms, inventory decrements, and report generation function 100% offline.
