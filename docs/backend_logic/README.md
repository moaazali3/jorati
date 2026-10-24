# Backend Logic

## Planned: medication name autocomplete

Medication name suggestions belong to the future backend integration and are intentionally not part of the current add-medication form.

### Intended flow

1. The user types a medication name; the app waits briefly after typing and requests matching catalog entries.
2. The backend returns localized display names and the available catalog facts, such as generic/brand name, strength, and dosage form.
3. The user explicitly chooses a result. The app may prefill verified catalog fields, but the user remains responsible for confirming them.
4. Dose amount, schedule, and instructions stay user-confirmed; catalog suggestions must never silently prescribe these values.
5. If lookup is unavailable or has no match, the existing manual entry path remains available.

### Backend contract decisions still needed

- Select a trusted medication catalog and confirm its licensing, coverage, update cadence, and supported countries/languages.
- Define the search endpoint, minimum query behavior, pagination/limit, cancellation, and rate limits.
- Define a stable catalog identifier and response fields for generic name, brand name, strength, dosage form, and route when supplied by the source.
- Decide how the app handles duplicate brands, language variants, and stale catalog entries.
- Avoid returning unsupported clinical claims or guessing dose instructions from a name match.

### Current status

Planned only. The app currently stores medications locally and does not call a medication-catalog API. Keep manual entry functional until the backend contract and trusted catalog are implemented.
