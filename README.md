# Jorati (جرعتي) - Medication Reminder (Flutter App)

An offline-first medication reminder app built with Clean Architecture, Flutter BLoC, Drift, and local notifications.

> **Implementation status:** Cloud sync and caregiver endpoints are not connected to a backend. Database encryption currently uses a hard-coded key on Android and is not enabled on other platforms. Do not use this build to store real health data until encryption and backend configuration are completed.

---

## 🏗️ Architecture Overview

```
lib/
  main_dev.dart / main_prod.dart / bootstrap.dart
  app/                      # Theme, Router (GoRouter), Shell Scaffold, DI (GetIt)
  core/
    background/             # Workmanager daily health-check worker
    database/               # Drift SQLite persistence (encryption is not production-ready)
    error/                  # Sealed Failure hierarchy
    network/                # Dio client with retry and logging interceptors
    notifications/          # FlutterLocalNotifications wrapper & background isolate callbacks
    permissions/            # ReliabilityChecker & permission handlers
    utils/                  # Testable Clock & Logger abstractions
  features/
    adherence/              # Stats, FLChart graphs, PDF report generator
    alarm/                  # Full-screen lock-screen intent Alarm Screen
    caregivers/             # Family invites, patient timeline, cloud sync
    intake/                 # Taken/skipped/missed logging
    inventory/              # Stock levels & low-stock refill alerts
    medications/            # CRUD, BLoC, and multi-step schedule builder
    onboarding/             # Feature carousel
    reliability/            # Live status checklist & OEM manufacturer guide
    schedule/               # Pure Dart DoseOccurrenceGenerator & ReminderPlanner
    settings/               # Language (ar/en), dark mode, backup JSON
```

---

## ⚡ Key Features

1. **Complex Schedule Engine**: Supports `DailyTimes`, `SpecificWeekdays`, `EveryXHours`, `EveryXDays`, `CyclePatterns` (e.g. 21 on / 7 off), and `AsNeeded` doses.
2. **Offline-First Storage**: Medication and dose data are stored locally. Encryption is not production-ready; see the implementation status above.
3. **Reliability & OEM Guidance**: Built-in permission checkers for Exact Alarms, Lock Screen visibility, and OEM-specific guides for Xiaomi, Samsung, Oppo, Vivo, and Huawei.
4. **PDF Reports & Backup**: Generate PDF Adherence Reports for doctors and export local backup JSON files.
5. **Caregiver Cloud Sync**: API contract and outbox worker are present, but remote calls are deliberately disabled until a real backend and authentication are configured.

---

## 🚀 How to Run

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Run Code Generation
```bash
flutter pub run build_runner build -d
```

### 3. Run Development Flavor
```bash
flutter run -t lib/main_dev.dart
```

### 4. Run Production Flavor
```bash
flutter run -t lib/main_prod.dart
```

---

## 🧪 Testing & Code Quality

### Static Analysis
```bash
flutter analyze
```

### Unit & Widget Tests
```bash
flutter test
```
