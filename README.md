# Jor'ati (جرعتي) — Offline-First Medication Reminder & Caregiver Companion

**Jor'ati (جرعتي)** is an Arabic-first (RTL) & English, offline-first medication reminder built for **older adults and the family members who care for them**.

🌐 **Live Landing Page & API**: [jorati.runasp.net](http://jorati.runasp.net)

> [!NOTE]
> **Project Status — Active Development (Final Steps Before v1.0)**
> Core offline scheduling, Android full-screen alarms, caregiver invite flow, PDF reports, the .NET 10 backend, and the bilingual landing page are built and working. Final polish steps (Play Store release signing, production encryption hardening, and real-device QA) are currently in progress.

---

## ✨ What's Inside This Monorepo

| Folder | Stack | Purpose |
| :--- | :--- | :--- |
| `lib/` & `android/` | **Flutter**, BLoC, Drift (SQLite), GoRouter, `flutter_local_notifications` | Offline-first mobile app with senior-friendly UI ("Serene Medical Care") |
| `backend/` | **.NET 10**, Clean Architecture, CQRS (MediatR), EF Core, PostgreSQL | Auth (JWT + BCrypt), Cloud Sync, Caregiver Invites, and Patient Dashboard API |
| `landing/` | **Next.js** (App Router, Static Export), TypeScript, self-hosted Noto Sans | Bilingual (`ar` / `en`) product website and waitlist |

---

## 🚀 Key Features

- **Offline-First & Reliable Alarms**: Local SQLite persistence (Drift), exact alarms, full-screen lock-screen alarm UI, snooze/skip/taken actions, and built-in OEM battery reliability checklist (Xiaomi, Samsung, Oppo, Vivo, Huawei).
- **Senior-Friendly Design ("Serene Medical Care")**: High-contrast emerald palette, bundled `Noto Sans` & `Noto Sans Arabic` typography, large touch targets (≥ 56dp), full RTL/LTR support, and verified font scaling up to `2.0x`.
- **Flexible Schedule Engine**: Daily fixed times, specific weekdays, every X hours/days, cycle patterns (e.g., 21 on / 7 off), and as-needed doses.
- **Caregiver Mode**: Role selection during onboarding (**Patient** or **Caregiver**), invite-code linking, and a live Caregiver Dashboard showing taken/missed/pending doses and critical alerts.
- **Adherence & PDF Report Templates**: Real adherence tracking with 3 Arabic/English PDF report templates (Doctor Adherence Summary, Current Medication Sheet, and Detailed Dose History) plus JSON backup export.
- **Inventory Tracking**: Automatic stock deduction and low-stock refill alerts.

---

## 🛠️ Roadmap to v1.0

- [x] Offline medication & schedule engine + unit/widget tests
- [x] Android exact alarms, lock-screen alarm UI & OEM reliability guides
- [x] Senior-friendly design system (`DESIGN.md`) + RTL/Arabic & Dark Mode
- [x] Role-based onboarding (Patient / Caregiver) & Caregiver Dashboard
- [x] Real adherence analytics & 3 printable PDF report templates
- [x] .NET 10 Clean Architecture API + Bilingual Next.js landing page
- [ ] Production release keystore & Google Play Store submission
- [ ] Device-keystore-backed SQLite encryption key management
- [ ] Push escalation notifications for missed critical doses

---

## 💻 Local Setup

### 1. Flutter App
```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter gen-l10n
flutter run --flavor dev -t lib/main_dev.dart
```

Run analysis and tests:
```bash
flutter analyze
flutter test
```

### 2. .NET 10 Backend
Configure your local database connection string and JWT secret using **.NET User Secrets** or environment variables (never commit real secrets to `appsettings.json`):
```bash
cd backend/src/Jorati.Api
dotnet user-secrets set "ConnectionStrings:DefaultConnection" "Host=localhost;Port=5432;Database=jorati_db;Username=postgres;Password=YOUR_PASSWORD"
dotnet user-secrets set "Jwt:Secret" "YOUR_STRONG_SECRET_AT_LEAST_32_CHARACTERS_LONG"
dotnet run
```

Run backend tests:
```bash
dotnet test backend/Jorati.slnx
```

### 3. Landing Page (Next.js)
```bash
cd landing
npm install
npm run dev
```

---

## 📄 Privacy & Medical Disclaimer

Jor'ati is designed as a personal medication reminder and family follow-up assistant. It is **not** a medical device and does not replace professional medical advice.
