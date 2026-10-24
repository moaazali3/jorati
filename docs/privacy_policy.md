# Privacy Policy - Medication Reminder App

Last Updated: October 2026

## 1. Overview
Medication Reminder is designed to work offline. This repository's current build is a development implementation and is not ready for real health data: its Android database key is hard-coded, and database encryption is not enabled on other supported platforms.

## 2. Information Collected
- **Local Health Data**: Medication names, dosage, schedules, and intake history are stored on your device.
- **Cloud Sync**: Caregiver invites and remote synchronization are not connected to a backend in this build. No cloud transmission currently occurs.
- **Exported Backups**: Backup JSON files are not encrypted by this app. Store and share them carefully.

## 3. Data Protection
- Database encryption and key management are incomplete; do not treat local data as securely encrypted.
- Android system backups are explicitly disabled (`android:allowBackup="false"`).
- The app does not currently transmit health information to a backend.

## 4. Release Requirements
This document is not a Play Store Data Safety declaration. Reassess it after encryption, account management, and backend synchronization are implemented.
