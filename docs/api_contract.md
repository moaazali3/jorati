# Backend API Contract (ASP.NET Core / Medication Reminder)

Version: 1.0.0

## 1. Authentication Endpoints

### POST `/api/v1/auth/register`
Request:
```json
{
  "email": "user@example.com",
  "password": "SecurePassword123!",
  "fullName": "John Doe",
  "role": "patient" // "patient" | "caregiver" | "doctor"
}
```
Response `201 Created`:
```json
{
  "accessToken": "eyJhbGciOi...",
  "refreshToken": "d8f7e2...",
  "expiresAt": "2025-12-31T23:59:59Z"
}
```

### POST `/api/v1/auth/login`
Request:
```json
{
  "email": "user@example.com",
  "password": "SecurePassword123!"
}
```
Response `200 OK`:
```json
{
  "accessToken": "eyJhbGciOi...",
  "refreshToken": "d8f7e2...",
  "expiresAt": "2025-12-31T23:59:59Z"
}
```

### POST `/api/v1/auth/refresh`
Request:
```json
{
  "refreshToken": "d8f7e2..."
}
```
Response `200 OK`:
```json
{
  "accessToken": "eyJhbGciOi...",
  "refreshToken": "new_d8f7e2..."
}
```

---

## 2. Synchronization Endpoints

### POST `/api/v1/sync/push`
Pushes local outbox items. Idempotency Key header recommended.

Headers:
`X-Idempotency-Key: <outbox-uuid>`

Request:
```json
{
  "items": [
    {
      "id": "outbox-uuid-1",
      "entityType": "Medication",
      "entityId": "med-uuid-1",
      "operation": "CREATE",
      "payload": "{\"id\":\"med-uuid-1\",\"name\":\"Paracetamol\"}",
      "createdAt": "2025-01-01T10:00:00Z"
    }
  ]
}
```

Response `200 OK`:
```json
{
  "processedIds": ["outbox-uuid-1"],
  "failedIds": [],
  "serverTimestamp": "2025-01-01T10:00:05Z"
}
```

### GET `/api/v1/sync/pull?since=2025-01-01T00:00:00Z`
Response `200 OK`:
```json
{
  "serverTimestamp": "2025-01-01T10:00:05Z",
  "medications": [],
  "doseEvents": [],
  "intakeRecords": []
}
```

---

## 3. Caregiver Endpoints

### POST `/api/v1/caregivers/invite`
Request:
```json
{
  "patientId": "user-uuid"
}
```
Response `200 OK`:
```json
{
  "inviteCode": "MED-8842",
  "expiresAt": "2025-01-02T10:00:00Z"
}
```

### GET `/api/v1/caregivers/patients`
Response `200 OK`:
```json
[
  {
    "patientId": "patient-1",
    "name": "Grandma Mary",
    "adherenceRate": 95.0,
    "lastDoseStatus": "TAKEN",
    "lastDoseTime": "2025-01-01T08:00:00Z"
  }
]
```
