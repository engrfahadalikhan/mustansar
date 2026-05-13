# MediVerse Health Flutter

Flutter telehealth super app organized as a scalable monorepo for patient, doctor, admin, enterprise, and public web surfaces.

## Monorepo Layout

```text
apps/
|-- patient_app/      # Patient/user mobile entrypoint
|-- doctor_app/       # Doctor console entrypoint
|-- admin_panel/      # Admin/enterprise dashboard entrypoint
`-- web_portal/       # Public web portal entrypoint

packages/
|-- shared_models/        # Pure domain models
|-- shared_utils/         # Constants, settings, localization, Riverpod bridge
|-- ui_kit/               # Design system, shared widgets, demo catalog
|-- firebase_services/    # Firebase backend boundary and collection names
|-- auth_module/          # Auth screens and feature ownership package
|-- appointments_module/  # Booking, queues, teleconsult screens and ownership package
`-- chat_module/          # Secure chat feature ownership package

lib/src/
|-- app/       # Compatibility app shell
|-- router/    # Central route table
`-- features/  # Web, patient, doctor, and admin feature surfaces
```

## Main Routes

- `/web` public healthcare website
- `/home` patient mobile app
- `/doctor/dashboard` doctor console
- `/admin/dashboard` super admin dashboard
- `/admin/his` enterprise HIS dashboard
- `/admin/lis` laboratory information system
- `/admin/ris` radiology RIS/PACS
- `/admin/pis` pharmacy information system
- `/admin/billing` billing and finance
- `/admin/insights` MediVerse health insights and analytics

## Included Modules

Doctor search, doctor profile, appointment booking, video consultation, queue tracking, pharmacy, cart, order tracking, lab tests, lab booking, lab tracking, online reports, branches, hospitals, health plans, Ask Doctor, Health Hub, family members, wallet, payment states, emergency flow, AI symptom checker, guided questionnaire, doctor schedule, doctor chat, doctor earnings, patient record viewer, admin users, doctors, appointments, orders, payments, notifications, AI configuration, reports, catalog, HIS, LIS, RIS, PIS, billing, audit-style states and health insights.

## Run

Root compatibility app:

```bash
flutter pub get
flutter run -d chrome
flutter run -d windows
```

Independent apps:

```bash
cd apps/patient_app && flutter run -d chrome
cd apps/doctor_app && flutter run -d chrome
cd apps/admin_panel && flutter run -d chrome
cd apps/web_portal && flutter run -d chrome
```

Melos workspace:

```bash
melos bootstrap
melos run analyze
melos run test
melos run format
```

## Verification

```bash
flutter analyze
flutter test
```
