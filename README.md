# OUJAI — Flutter Mobile Operational Assistant (`oujai-mobile`)

## 1. Project Name and Summary
**`oujai-mobile`** is the cross-platform Flutter mobile application for **OUJAI — Hospital Digital Twin** (Feature 8: Flutter Mobile Operational Assistant). It empowers on-floor staff (`Nurse`, `Bed Manager`, `Doctor`, `Admin`) to inspect the approved bed inventory across ER (10 beds), ICU (8 beds), and General Ward (12 beds). The current approved API integration is read-only; bed state mutations remain disabled until the backend lifecycle endpoints are implemented.

## 2. Purpose and Responsibilities
- Provide fast bedside lookup of all 30 beds filtered by department (`ER`, `ICU`, `GW`) and operational state.
- Use the approved API's integer `bed_id` and separate display `bed_code`; do not send legacy string IDs or sensor/map fields.
- Poll the approved REST inventory endpoint. The legacy WebSocket URL is retained only as configuration compatibility and is not part of the approved MVP-1 contract.
- Display a compact 24–72h department demand forecast summary card for shift planning.

## 3. Scope and Explicit Exclusions
- **In Scope:** Flutter 3.x / Dart mobile client, JWT login & role-based screen gating, department bed list, bedside state transition sheet, alert acknowledgment screen, and Flutter widget/unit tests.
- **Explicit Exclusions:** Heavy 3D rendering (handled by `oujai-web`), direct MQTT broker connections, and offline storage of real clinical data.

## 4. Primary Owner and Supporting Contributors
- **Primary Owner:** Member 4 — DS-3: Analytics and Visualization (`<GITHUB_USERNAME_DS3>`)
- **Supporting Contributors:**
  - Member 1 — IT (`<GITHUB_USERNAME_IT>`): JWT authentication, REST & WebSocket service wiring

## 5. Technology Stack and Prerequisites
- Flutter SDK 3.19+ and Dart 3.3+
- `http` / `web_socket_channel` packages
- Android Emulator, iOS Simulator, or Flutter Web/Linux target for local testing

## 6. Installation and Setup Instructions
```bash
git clone https://github.com/oujai/oujai-mobile.git
cd oujai-mobile
flutter pub get
```

## 7. Required Environment Variables / Dart Defines
Pass backend URLs via `--dart-define` (no secrets stored in the mobile binary):
```bash
flutter run --dart-define=OUJAI_API_URL=http://10.0.2.2:8000/api/v1 --dart-define=OUJAI_WS_URL=ws://10.0.2.2:8000/ws/v1/operations
```

## 8. Exact Commands to Run the Repository Locally
```bash
flutter run
```

## 9. Expected Successful Startup Result
The Flutter app can connect to the approved API, authenticate by email, and display the department-scoped bed inventory. State mutations remain disabled.

## 10. Testing Commands and Expected Results
```bash
flutter test
```
Expected result: Runs model tests in `test/bed_model_test.dart` verifying integer IDs, display codes, the six approved states, and read-only behavior.

## 11. Folder Structure
```text
oujai-mobile/
├── .gitignore                      # Flutter/Dart ignore rules
├── README.md                       # Repository documentation
├── pubspec.yaml                    # Flutter package specification (Proposed template)
├── lib/
│   ├── main.dart                   # Application entrypoint
│   ├── models/
│   │   └── bed_model.dart          # Dart models for Bed, OperationalState, SensorState & Role
│   ├── screens/
│   │   └── ward_assistant_screen.dart # Department bed list & alert acknowledgment UI
│   ├── services/
│   │   └── oujai_api_service.dart  # REST & WebSocket client service
│   └── widgets/
│       └── bed_action_card.dart    # Role-gated bedside state transition widget
└── test/
    └── bed_model_test.dart         # Unit tests for RBAC & discrepancy detection
```

## 12. Interfaces Consumed by This Repository
- REST: `POST /api/v1/approved/auth/token`, `GET /api/v1/approved/auth/me`, `GET /api/v1/approved/beds`
- Approved bed DTO: integer `bed_id`, separate `bed_code`, `department_code`, `status`, `room_number`, `floor`.
- No sensor state, active episode ID, map coordinates, bed write route, or approved WebSocket endpoint is currently available.

## 13. Dependencies on Other OUJAI Repositories
- [`oujai-docs`](https://github.com/oujai/oujai-docs): Follows the mobile REST and WebSocket payload contracts.
- [`oujai-backend`](https://github.com/oujai/oujai-backend): Requires the FastAPI server running locally or via `oujai-infrastructure`.

## 14. How to Contribute
Create a feature branch `feat/<id>-<slug>`, run `flutter analyze` and `flutter test`, and submit a PR reviewed by Member 4 (DS-3).

## 15. Troubleshooting
- **Android Emulator cannot reach `localhost:8000`:** Use `10.0.2.2:8000` instead of `localhost:8000` when running inside the Android Emulator.

## 16. Security and Synthetic-Data Requirements
Never cache synthetic patient episode IDs in unencrypted persistent device logs, and never embed static JWT tokens in `lib/`.

## 17. Definition of Done
- [x] Uses the approved integer bed ID and separate display code.
- [x] Supports the six approved status literals.
- [x] Keeps bed mutations disabled until the backend lifecycle API is ready.

## 18. Related Repositories
- Central Contracts: [`oujai-docs`](https://github.com/oujai/oujai-docs)
- Backend API: [`oujai-backend`](https://github.com/oujai/oujai-backend)
- Web Dashboard: [`oujai-web`](https://github.com/oujai/oujai-web)
