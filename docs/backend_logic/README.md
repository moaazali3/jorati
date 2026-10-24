# Backend Requirements & Architecture (Jorati - جرعتي)

This document tracks all backend requirements, REST/WebSocket API contracts, and server-side features needed to transition features from offline-first local mode to fully synced cloud capabilities.

---

## 1. Medication Catalog & Autocomplete API
Medication search, name suggestion chips, and catalog facts (form, default strengths) belong to the centralized drug catalog service.

### Intended Flow:
1. **Debounced Search**: User types `>= 2` characters in the name field.
2. **Lookup Endpoint**: `GET /api/v1/medications/search?q={query}&lang={ar|en}&limit=10`
3. **Response Payload**:
   ```json
   {
     "results": [
       {
         "id": "med_sfda_10293",
         "tradeName": "بانادول أدفانس (Panadol Advance)",
         "scientificName": "Paracetamol",
         "form": "Tablet",
         "strengths": ["500mg"],
         "route": "Oral",
         "category": "Pain Relief & Antipyretic",
         "requiresPrescription": false
       }
     ]
   }
   ```
4. **Safety Contract**:
   - Suggestions pre-fill the name, form, and strength, but **never automatically prescribe dosage times or frequencies**.
   - The user must explicitly confirm or adjust dosage amounts and schedules.
   - If offline or backend is unreachable, client seamlessly falls back to 100% manual entry.

---

## 2. Caregiver Sync & Shared Monitoring API
Allows patients (especially seniors) to link their profile with family members, caregivers, or home healthcare nurses.

### Endpoints & Flow:
1. **Generate Invite Code**:
   - `POST /api/v1/caregivers/invites`
   - Response: `{ "code": "JOR-849201", "expiresAt": "2026-10-25T12:00:00Z" }`
2. **Accept Invite (Caregiver App)**:
   - `POST /api/v1/caregivers/accept`
   - Body: `{ "inviteCode": "JOR-849201", "caregiverName": "أحمد", "relationship": "ابن" }`
3. **List Active Caregivers (Patient App)**:
   - `GET /api/v1/caregivers`
   - Response:
     ```json
     {
       "caregivers": [
         {
           "id": "cg_101",
           "name": "أحمد",
           "relationship": "ابن (المرافق الرئيسي)",
           "lastSyncedAt": "2026-10-24T20:10:00Z",
           "status": "active"
         }
       ]
     }
     ```
4. **Caregiver Alert Push Notifications (FCM / APNs)**:
   - Triggered when:
     - Dose is missed after 30 minutes grace period.
     - Medication inventory is critical (`<= 2 days remaining`).
     - Emergency alert or SOS button is triggered.

---

## 3. Patient Profile & Cloud Backup
Persists patient preferences, identity, and clinical summary for seamless device restoration and doctor report sharing.

### Endpoints:
1. **Get Profile**: `GET /api/v1/user/profile`
2. **Update Profile**: `PUT /api/v1/user/profile`
   - Body:
     ```json
     {
       "displayName": "أحمد",
       "preferredTitle": "يا",
       "preferredLocale": "ar",
       "useArabicDigits": false,
       "themeMode": "light",
       "chronicConditions": ["السكري من النوع الثاني", "ارتفاع ضغط الدم"]
     }
     ```
3. **Bidirectional Outbox Sync**:
   - `POST /api/v1/sync/push`: uploads client SQLite outbox events.
   - `GET /api/v1/sync/pull?since={timestamp}`: fetches server updates.

---

## 4. Partner Pharmacy Refill Dispatch API
Powers the "طلب إعادة صرف (Refill)" action on low stock banners and medication details.

### Flow & Endpoint:
1. **Dispatch Refill Request**:
   - `POST /api/v1/pharmacy/refill-request`
   - Body:
     ```json
     {
       "patientId": "usr_9918",
       "medicationId": "med_local_uuid",
       "medicationName": "ميتفورمين 500 ملغ",
       "quantityRequested": 30,
       "prescriptionPhotoUrl": "https://...",
       "deliveryAddress": {
         "lat": 24.7136,
         "lng": 46.6753,
         "notes": "الرياض - حي المروج"
       }
     }
     ```
2. **Order Tracking**:
   - Webhook / WebSocket updates to client showing refill status (`تم الاستلام`, `قيد التحضير`, `في الطريق للتوصيل`).

---

## Current Offline State & Mocking
- The Flutter client currently executes **100% offline using local SQLite (Drift) and SharedPreferences**.
- When backend services become available, the local repositories (`MedicationRepository`, `SyncWorker`, `RemoteDataSource`) will plug directly into these defined contracts without requiring UI architectural changes.
