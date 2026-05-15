# Firebase Backend Schema

All apps use the same Firebase project and the shared repositories in `packages/firebase_services`.

## Collections

| Collection | Purpose | Key fields |
| --- | --- | --- |
| `users` | Auth-linked identity and role | `email`, `displayName`, `role`, `disabled` |
| `patients` | Patient profile | `userId`, `fullName`, `city`, `age`, `allergies` |
| `doctors` | Doctor profile and verification | `userId`, `specialty`, `pmdcNumber`, `verificationStatus`, `available` |
| `availability_slots` | Doctor schedule | `doctorId`, `startsAt`, `endsAt`, `booked`, `type` |
| `appointments` | Booking and queue lifecycle | `patientId`, `doctorId`, `slotStart`, `status`, `fee` |
| `prescriptions` | Doctor-issued eRx | `appointmentId`, `patientId`, `doctorId`, `medicines`, `status` |
| `medical_records` | Reports and clinical files | `patientId`, `title`, `type`, `fileUrl` |
| `symptom_assessments` | AI triage outputs | `patientId`, `symptoms`, `triageLevel`, `recommendation` |
| `chats/{chatId}/messages` | Secure patient-doctor messaging | `participantIds`, `senderId`, `text`, `createdAt` |
| `notifications` | In-app and push notification queue | `userId`, `title`, `body`, `channel`, `read` |
| `analytics/summary` | Admin dashboard aggregate | `totalPatients`, `totalDoctors`, `appointmentsToday`, `revenueToday` |

## Runtime Configuration

Firebase is configured using dart defines so secrets do not live in source:

```bash
flutter run \
  --dart-define=FIREBASE_API_KEY=... \
  --dart-define=FIREBASE_APP_ID=... \
  --dart-define=FIREBASE_MESSAGING_SENDER_ID=... \
  --dart-define=FIREBASE_PROJECT_ID=... \
  --dart-define=FIREBASE_AUTH_DOMAIN=... \
  --dart-define=FIREBASE_STORAGE_BUCKET=...
```

Without these values, the app uses a local in-memory repository so development builds remain runnable.
