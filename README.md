# Urbania — Municipality Guide Mobile App

**Project Title:** Urbania — Citizen Municipality Guide  
**Project ID:** `com.urbania.guide`  
**Version:** `1.0.0`  
**Platform:** Flutter (Android & Web)  
**Repository:** https://github.com/dharani2624/moc.git

---

## Overview

People can find government procedures and service information confusing when details are spread across different sources. **Urbania** organizes municipality guidance into clear step-by-step instructions, document checklists, quizzes, FAQs, and useful reference information in a single clean, mobile-friendly application.

---

## Key Features

- **Animated Splash Screen** — Branded civic navy/teal splash screen with smooth fade & scale animation and automatic navigation to the main shell.
- **5-Tab Navigation System** — `Home`, `Services`, `Guide`, `Quiz`, and `Profile` powered by Material 3 `NavigationBar` and `IndexedStack`.
- **Home Screen** — Welcome header, search shortcut, quick-access strip (`Checklist`, `Fees`, `Hours`, `Helpline`), important announcements, service categories, and frequently used services.
- **7 Municipality Service Categories** — Birth Certificate, Death Certificate, Property Tax, Water Supply, Sanitation, Building Permission, and Trade License with:
  - Descriptions & eligibility
  - Required documents
  - Numbered step-by-step procedures
  - Official government reference links (`https://www.india.gov.in/`) with a clear disclaimer to verify variable fees/timelines with the local Urban Local Body (ULB).
- **Interactive Step-by-Step Guides** — Numbered procedure walkthroughs with practical examples for every service.
- **Document Checklist** — Per-service interactive checklist with progress bar and persistent saving via `SharedPreferences`.
- **Unified Search** — Live search across Services, Documents, Guides, and FAQs with filter chips and empty-state feedback.
- **Civic Quiz Module & Results** — Easy, Medium, and Difficult levels with instant answer validation, explanations, score breakdown, retry option, and saved Previous Results history.
- **Categorized FAQs** — Expandable `ExpansionTile` questions covering Certificates, Property Tax, Water Supply, and Sanitation.
- **Notifications** — Announcement and service update history with persistent Read / Unread tracking and a **Mark all read** action.
- **Bookmarks** — Save and remove favorite municipal services and guides persistently.
- **Authentication & User Profile** — Registration, Login, Forgot Password reset, Profile editing (Name & Mobile), and secure Sign Out. Passwords are stored with per-user random salt and irreversible hashing (never plaintext).
- **Help & Support** — Municipal office hours, citizen helpline, FAQs, and validated feedback submission with confirmation dialog.
- **Citizen Dashboard** — Service overview metrics, important updates, local facilities grid, and recently accessed services.
- **Responsive Mobile & Tablet Layout** — `SafeArea` and `ConstrainedBox(maxWidth: 960)` ensure clean rendering across phones and tablets.

---

## Technical Flow

```text
SplashScreen (auto-transition after 2.2s)
   └── Main Shell (5-Tab NavigationBar + IndexedStack)
          ├── HomeScreen         → Quick Access, Announcements, Categories
          │     ├── NotificationsScreen (persistent read/unread)
          │     ├── ChecklistScreen     (per-service saved progress)
          │     └── ReferenceScreen     (Help, Support & Feedback)
          ├── ServicesScreen     → Unified Search & Filter
          │     └── ServiceDetailScreen (Eligibility, Steps, Docs, Bookmark)
          ├── GuideScreen        → Numbered Guides & Practical Examples
          ├── QuizScreen         → Easy / Medium / Difficult
          │     └── Quiz Results & Saved History
          └── ProfileScreen      → Auth (Register / Login / Reset / Edit / Logout)
                ├── UserDashboardScreen
                ├── BookmarksScreen
                ├── ChecklistScreen
                └── ReferenceScreen → FaqScreen
```

### Persistence Layer
- **`LocalDatabase`** (`lib/services/local_database.dart`): Unified CRUD wrapper over `SharedPreferences` used to persist accounts, bookmarks, checklists, notification read states, feedback history, and quiz results across app restarts.

---

## Conclusion

Urbania brings essential municipal service guidance together in one accessible, well-structured Flutter application. By combining clear step-by-step instructions, interactive checklists, unified search, quizzes, FAQs, and local persistence, it helps citizens navigate everyday government procedures with confidence.
