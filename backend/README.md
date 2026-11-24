# Jorati Backend (.NET Clean Architecture)

Backend service for the **Jorati (جرعتي)** medication reminder & adherence ecosystem.

Designed and implemented following **Clean Architecture (4 Layers)**, **Domain-Driven Design (DDD)**, and **CQRS with MediatR**.

---

## 🏛️ Architecture Overview

The solution strictly enforces the inward dependency rule:

```
Presentation (Jorati.Api)
       ↓
Infrastructure (Jorati.Infrastructure)
       ↓
Application (Jorati.Application)
       ↓
Domain (Jorati.Domain) [Zero external dependencies]
```

### 1. `Jorati.Domain` (Core)
* **Entities & Aggregate Roots**: `User`, `Medication`, `DoseSchedule`, `DoseEvent`, `IntakeRecord`, `Inventory`, `CaregiverInvitation`, `CaregiverPatientLink`.
* **Domain Events**: `DoseTakenDomainEvent`, `CriticalDoseMissedDomainEvent`, `LowStockDomainEvent`, `CaregiverInviteAcceptedDomainEvent`.
* **Result Pattern**: `Result<T>` and `Error` for functional error flow without throwing expensive exceptions.
* **Soft Deletes**: `ISoftDeletable` interface supported across medical entities to preserve intake audit logs.

### 2. `Jorati.Application` (Use Cases)
* **CQRS with MediatR**: Segregated Commands (state mutating) and Queries (read-only projections).
* **Pipeline Behaviors**:
  * `ValidationBehavior`: Automatic execution of FluentValidation rules before handlers.
  * `LoggingBehavior`: Structured entry/exit logging for all commands and queries.
* **Vertical Slices**:
  * `Auth`: Registration, Login, and JWT Token issuance.
  * `Medications`: Create, List, and Soft-delete medications with schedule & inventory setup.
  * `Doses`: Record intake, Skip dose, and query daily doses with wall-clock alignment.
  * `Sync`: Offline-first Delta Sync (`push` batched outbox events & `pull` changes since timestamp with tombstones).
  * `Caregivers`: Generate secure 24h invite codes (`JR-XXX-XXX`), accept invites, and list linked patients.

### 3. `Jorati.Infrastructure` (Persistence & External Services)
* **PostgreSQL + EF Core**: High-performance database layer with native `jsonb` support for flexible schedules.
* **Interceptors**: `AuditableEntityInterceptor` manages `CreatedAtUtc`, `UpdatedAtUtc`, and soft-delete transitions automatically.
* **Security & Tokens**: `BCrypt.Net` for salted password hashing and HMAC-SHA256 JWT bearer generation.
* **Push Notifications**: `IPushNotificationService` abstraction for Firebase Cloud Messaging (FCM).

### 4. `Jorati.Api` (Presentation)
* **REST Endpoints**: Organized controllers mapping requests to MediatR commands/queries.
* **Standardized Error Handling**: Global `ExceptionHandlingMiddleware` returning RFC 7807 `ProblemDetails`.
* **API Documentation**: Built-in modern OpenAPI & **Scalar UI** (`/scalar/v1`).
* **CORS**: Configured to support Flutter mobile, web, and emulator clients.

---

## 🚀 Getting Started

### 1. Prerequisites
* [.NET 10 SDK](https://dotnet.microsoft.com/)
* Docker (for PostgreSQL container) or local PostgreSQL instance

### 2. Start PostgreSQL (Docker)
```bash
cd backend
docker compose up -d
```

### 3. Run the Backend API
```bash
dotnet run --project src/Jorati.Api
```
The API starts on `http://localhost:5000` (or `https://localhost:5001`).
Explore the interactive API documentation at:
👉 **`http://localhost:5000/scalar/v1`**

### 4. Run Unit Tests
```bash
dotnet test
```
All unit tests in `tests/Jorati.Domain.UnitTests` and `tests/Jorati.Application.UnitTests` will execute.
