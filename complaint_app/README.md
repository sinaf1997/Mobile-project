# ComplainIQ — Complaint & Feedback Management System

> **CSE Final Project | Problem 5**  
> Multi-Platform Software Development for Real-World Problems

---

## 📱 About

Complain app is a Flutter mobile application that digitizes the complaint and feedback process at a university. Students submit complaints, track their status in real-time, and receive admin responses — all from their phone.

---

## 🔑 Demo Credentials

| Role    | Email                        | Password    |
|---------|------------------------------|-------------|
| Student | student@university.edu       | student123  |
| Admin   | admin@university.edu         | admin123    |

> Tap credentials on the login screen to auto-fill.

---

## 📁 Project Structure

```
complaint_app/
├── lib/
│   ├── main.dart                     # App entry point & AuthGate
│   ├── models/
│   │   ├── complaint.dart            # Complaint, AdminResponse models
│   │   └── user.dart                 # AppUser model
│   ├── services/
│   │   ├── auth_service.dart         # Login, register, session
│   │   ├── complaint_service.dart    # CRUD for complaints
│   │   └── app_provider.dart         # State management (Provider)
│   ├── screens/
│   │   ├── login_screen.dart         # Login UI
│   │   ├── register_screen.dart      # Registration UI
│   │   ├── user_home_screen.dart     # Student dashboard + list
│   │   ├── admin_dashboard_screen.dart # Admin overview + all complaints
│   │   ├── submit_complaint_screen.dart # 2-step complaint form
│   │   ├── complaint_detail_screen.dart # Detail + timeline + admin respond
│   │   └── profile_screen.dart       # User profile + logout
│   ├── widgets/
│   │   └── common_widgets.dart       # StatusBadge, CategoryChip, ComplaintCard, StatsCard
│   └── utils/
│       └── app_theme.dart            # Colors, theme, icons per category/status
├── docs/
│   ├── analysis_requirements.md     # Full analysis document (SDLC Phase 1 & 2)
│   └── testing_documentation.md     # Unit, integration & UAT test cases
├── android/
│   └── app/src/main/
│       └── AndroidManifest.xml
└── pubspec.yaml
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK ≥ 3.0.0
- Dart ≥ 3.0.0
- Android Studio or VS Code with Flutter extension

### Run the App

```bash
# 1. Navigate to the project directory
cd complaint_app

# 2. Install dependencies
flutter pub get

# 3. Run on connected device or emulator
flutter run

# 4. Build APK for submission
flutter build apk --release
```

---

## ✨ Features

### Student
- ✅ Register & login with email/password
- ✅ Submit complaints with 6 categories
- ✅ Optional anonymous submission
- ✅ Two-step complaint form with visual progress
- ✅ View all personal complaints with status badges
- ✅ Search complaints by keyword
- ✅ Filter by status (Pending / In Progress / Resolved)
- ✅ View full activity timeline with admin responses
- ✅ Dashboard summary with stats cards
- ✅ Profile screen with account info

### Admin
- ✅ Admin dashboard with system-wide statistics
- ✅ Resolution rate analytics bar
- ✅ View all complaints from all users
- ✅ Respond to complaints with status update + message
- ✅ Search and filter all complaints
- ✅ See submitter name (or "Anonymous")
- ✅ Full complaint activity timeline

---

## 🏗️ Architecture

```
main.dart (AuthGate)
    ├── LoginScreen / RegisterScreen
    └── AppProvider (ChangeNotifier)
            ├── AuthService (SharedPreferences)
            ├── ComplaintService (SharedPreferences + JSON)
            └── Screens
                    ├── UserHomeScreen
                    │     ├── Dashboard tab
                    │     ├── Complaints tab
                    │     └── Profile tab
                    ├── AdminDashboardScreen
                    │     ├── Overview tab
                    │     ├── All Complaints tab
                    │     └── Profile tab
                    ├── SubmitComplaintScreen
                    └── ComplaintDetailScreen
```

---

## 📦 Dependencies

| Package              | Version  | Purpose                    |
|----------------------|----------|----------------------------|
| provider             | ^6.1.1   | State management           |
| shared_preferences   | ^2.2.2   | Local data persistence     |
| uuid                 | ^4.3.3   | Unique complaint IDs       |
| intl                 | ^0.19.0  | Date formatting            |
| image_picker         | ^1.0.7   | Attachment support (ready) |
| path_provider        | ^2.1.2   | File system access         |

---

## 📄 Documentation

- [`docs/analysis_requirements.md`](docs/analysis_requirements.md) — Deep study, real-world scenarios, As-Is/To-Be workflow, functional & non-functional requirements, use cases
- [`docs/testing_documentation.md`](docs/testing_documentation.md) — Unit tests, integration tests, UAT results, edge cases

---

*Built with Flutter | CSE Final Project — Problem 5*
