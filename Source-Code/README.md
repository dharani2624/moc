# Urbania Source Code

Flutter source code for **Urbania — Citizen Municipality Guide** (`com.urbania.guide`).

## Folder Structure

- `lib/core/` — App constants (`AppConstants`).
- `lib/data/` — Structured municipality services data (7 core services).
- `lib/models/` — Data models (`MunicipalityService`).
- `lib/routes/` — Navigation tab indices (`AppRoutes`).
- `lib/screens/` — Splash, Home, Services & Search, Service Detail, Guide, Quiz, Profile, Login, Register, Dashboard, Checklist, Bookmarks, Notifications, FAQs, and Help & Support screens.
- `lib/services/` — `AuthService`, `BookmarkService`, and `LocalDatabase` persistence layer.
- `lib/theme/` — Material 3 light & dark government-service theme (`AppTheme`).
- `lib/widgets/` — Reusable `InfoCard` and `SectionHeader` components.
- `test/` — Widget and unit tests covering navigation, services data, `AuthService`, `BookmarkService`, and `LocalDatabase`.

## Running Tests

```bash
flutter pub get
flutter test
```
