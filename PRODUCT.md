# Product

<!-- impeccable:product-schema 1 -->

## Platform

android

## Users

People who manage one or more medications and need a clear, low-effort way to keep to their schedule.

## Product Purpose

Replace the limits of a basic alarm: let users schedule multiple medicines and flexible dosing patterns, then receive actionable medication alerts without needing to keep the app open.

## Positioning

An offline-first medication alarm that supports both recurring schedules and individually selected dates, with quick dose actions from the reminder.

## Operating Context

The primary use is on an Android phone. Users mostly configure medicines and schedules, then rely on the app to notify them while it is closed; the alert should make the medicine and next action immediately clear. Schedules may use recurring rules or individually selected dates and times. Caregiver and cloud-sync workflows are present in the interface but are not connected to a backend in this build.

## Capabilities and Constraints

- Flutter app with medication, schedule, intake, inventory, adherence, settings, and caregiver areas.
- Arabic and English are supported; Arabic-first RTL use is a priority.
- Each medicine has its own schedule. The intended scheduling workflow supports recurring rules and selected date/time occurrences for irregular doses.
- The app is expected to deliver actionable reminders while not in active use.
- Offline medication and dose workflows are central.
- Backend synchronization is not configured.
- Database encryption and key management are not production-ready.

## Brand Commitments

The product name is Medication Reminder. No additional visual identity or brand assets are established.

## Evidence on Hand

Existing product behavior and terminology are in the Flutter source under `lib/features/`. No approved logos, photography, or brand assets were found.

## Product Principles

- Make today's medication status easy to understand at a glance.
- Keep frequent actions simple and easy to reach.
- Prioritize Arabic RTL readability while preserving English support.
- Keep core medication tasks usable offline.
- Reduce repeated typing with clear presets and direct selection controls while keeping custom values available.

## Accessibility & Inclusion

Arabic-first RTL and English support are confirmed priorities. Use a clear hierarchy, readable type, comfortable touch targets, and low-friction flows that work for a broad range of users.
