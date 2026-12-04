# OJTConnect

A student internship and On-the-Job Training (OJT) matching mobile app built with Flutter.
Students browse and apply for internships; companies publish listings and manage applicants.
Both roles use one app, and the screens shown depend on the account type.

## Status

Firebase is **not** connected yet. The app runs on in-memory demo data
(`lib/data/mock_repository.dart`), so everything resets when you restart it.

## Run

```
flutter pub get
flutter run
```

## Demo accounts (password: `password123`)

| Role | Email |
| --- | --- |
| Student | student@demo.com |
| Employer (Free plan) | company@demo.com |
| Employer (Premium plan) | premium@demo.com |

## Structure

```
lib/
  core/        theme, constants, validators, formatting, resume picker
  models/      users, profiles, internships, applications, notifications
  data/        AppRepository (interface) + MockRepository (demo data)
  providers/   Provider state: auth, internships, applications, notifications
  widgets/     reusable cards, chips, fields, status timeline
  screens/
    auth/      splash, onboarding, login, register
    student/   browse, details, apply, tracking, profile
    company/   dashboard, listings, applicants, profile, subscription
    shared/    settings, access denied
```

## Adding Firebase later

Screens and providers only talk to `AppRepository`. To add Firebase:
create a `FirebaseRepository implements AppRepository` (Auth, Firestore, Storage,
Messaging) and replace `MockRepository()` in `lib/main.dart`.
"# ojt_connectlatest" 
