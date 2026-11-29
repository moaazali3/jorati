# Jor'ati (جرعتي) — Offline-First Medication Reminder & Caregiver Companion

**Jor'ati (جرعتي)** is an Arabic-first (RTL) & English, offline-first medication reminder built for **older adults and the family members who care for them**.

🌐 **Live Demo**: [jorati.runasp.net](http://jorati.runasp.net) (Arabic) · [jorati.runasp.net/en/](http://jorati.runasp.net/en/) (English) · 📄 **License**: [MIT](LICENSE)

> [!NOTE]
> **Project Status — Active Development (Final Steps Before v1.0)**
> Core offline scheduling, Android full-screen alarms, role-based onboarding (Patient / Caregiver), live Caregiver Dashboard, PDF report templates, the .NET 10 backend, and the bilingual landing page are built and working. Final polish steps (Play Store release signing, device-keystore encryption, and real-device QA) are in progress.

---

## 🖼️ Preview

| Arabic (RTL — Light) | English (LTR — Light) |
| :---: | :---: |
| ![Jor'ati Arabic Landing Page](docs/landing-screenshots/ar-1440-light.png) | ![Jor'ati English Landing Page](docs/landing-screenshots/en-1440-light.png) |

---

## ✨ Monorepo Architecture

| Folder | Stack | Purpose |
| :--- | :--- | :--- |
| `lib/` & `android/` | **Flutter**, BLoC, Drift (SQLite), GoRouter, `flutter_local_notifications` | Offline-first mobile app with senior-friendly UI ("Serene Medical Care") |
| `backend/` | **.NET 10**, Clean Architecture, CQRS (MediatR), EF Core, PostgreSQL | Auth (JWT + BCrypt), Cloud Sync, Caregiver Invites, and Patient Dashboard API |
| `landing/` | **Next.js** (App Router, Static Export), TypeScript, self-hosted Noto Sans | Bilingual (`ar` / `en`) product website and waitlist |
| `docs/` | Markdown & Screenshots | API contract (`api_contract.md`), manual test plan, privacy policy |

---

## 🚀 Key Features

- **Offline-First & Reliable Alarms**: Local SQLite persistence (Drift), exact alarms, full-screen lock-screen alarm UI, snooze/skip/taken actions, and built-in OEM battery reliability guides (Xiaomi, Samsung, Oppo, Vivo, Huawei).
- **Senior-Friendly Design (`DESIGN.md`)**: High-contrast emerald palette, bundled `Noto Sans` & `Noto Sans Arabic` typography, large touch targets (≥ 56dp), full RTL/LTR support, and verified font scaling up to `2.0x`.
- **Flexible Schedule Engine**: Daily fixed times, specific weekdays, every X hours/days, cycle patterns (e.g., 21 on / 7 off), and as-needed doses.
- **Dedicated Patient & Caregiver Flows**:
  - **Patients** start offline immediately with a 4-tab medication shell (`Today`, `Schedule`, `Medications`, `Caregivers`).
  - **Caregivers** sign in during onboarding, link via invite code, and get a focused 2-tab shell (`Monitoring`, `Settings`) with a live Patient Care Dashboard.
- **Adherence & PDF Report Templates**: Real adherence tracking with 3 Arabic/English PDF report templates (Doctor Adherence Summary, Current Medication Sheet, Detailed Dose History) plus JSON backup export.
- **Inventory Tracking**: Automatic stock deduction and low-stock refill alerts.

---

## 🛠️ Roadmap to v1.0

- [x] Offline medication & schedule engine + unit/widget tests
- [x] Android exact alarms, lock-screen alarm UI & OEM reliability guides
- [x] Senior-friendly design system (`DESIGN.md`) + RTL/Arabic & Dark Mode
- [x] Separate Patient & Caregiver onboarding & navigation shells
- [x] Real adherence analytics & 3 printable PDF report templates
- [x] .NET 10 Clean Architecture API + Bilingual Next.js landing page
- [ ] Production release keystore & Google Play Store submission
- [ ] Device-keystore-backed SQLite encryption key management
- [ ] Push escalation notifications for missed critical doses

---

## 💻 How to Run Locally

### Prerequisites
- **Flutter SDK** (`>= 3.10` Dart SDK) & Android Studio / Android SDK
- **.NET 10 SDK** (for `backend/`)
- **Docker** (optional, for running local PostgreSQL via `docker-compose`)
- **Node.js 20+** (for `landing/`)

---

### 1. Clone the Repository
```bash
git clone https://github.com/moaazali3/jorati.git
cd jorati
```

---

### 2. Run the Flutter Mobile App
```bash
# Install packages
flutter pub get

# Generate Drift, Freezed, Injectable & Localization files
dart run build_runner build --delete-conflicting-outputs
flutter gen-l10n

# Run on Android emulator / device (dev flavor)
flutter run --flavor dev -t lib/main_dev.dart

# Or build a production release APK
flutter build apk --release --flavor prod -t lib/main_prod.dart
```

Run static analysis and tests:
```bash
flutter analyze --no-fatal-infos
flutter test
```

---

### 3. Run the .NET 10 Backend API
1. Start a local PostgreSQL database (or use your own instance):
   ```bash
   cd backend
   docker compose up -d
   ```
2. Configure your connection string and JWT secret via **.NET User Secrets** (never commit secrets to `appsettings.json`):
   ```bash
   cd src/Jorati.Api
   dotnet user-secrets init
   dotnet user-secrets set "ConnectionStrings:DefaultConnection" "Host=localhost;Port=5432;Database=jorati_db;Username=postgres;Password=postgres"
   dotnet user-secrets set "Jwt:Secret" "REPLACE_WITH_A_RANDOM_SECRET_AT_LEAST_32_CHARS"
   ```
3. Run the API:
   ```bash
   dotnet run
   ```
4. Run backend unit tests:
   ```bash
   cd ../..
   dotnet test Jorati.slnx -c Release
   ```

---

### 4. Run the Next.js Landing Page
```bash
cd landing
npm install
npm run dev
```
Build static export (`landing/out/`):
```bash
npm run typecheck
npm run build
```

---

## 👨‍💻 Author & Connect

Built by **Moaaz Ali**
- **GitHub**: [github.com/moaazali3](https://github.com/moaazali3)
- **Live Site**: [jorati.runasp.net](http://jorati.runasp.net)

---

## 📄 Privacy & Medical Disclaimer

Jor'ati is designed as a personal medication reminder and family follow-up assistant. It is **not** a medical device and does not replace professional medical advice.
