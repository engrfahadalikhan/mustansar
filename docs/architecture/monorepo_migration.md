# Pakistan Telehealth Monorepo Migration

This repository has been reorganized as a Flutter monorepo while preserving the existing prototype behavior.

## Structure

```text
telemedicine_system/
|-- apps/
|   |-- patient_app/
|   |-- doctor_app/
|   |-- admin_panel/
|   `-- web_portal/
|-- packages/
|   |-- shared_models/
|   |-- firebase_services/
|   |-- auth_module/
|   |-- appointments_module/
|   |-- chat_module/
|   |-- ui_kit/
|   `-- shared_utils/
|-- lib/
|   `-- src/
|       |-- app/
|       |-- router/
|       `-- features/
|           |-- admin/
|           |-- doctor/
|           |-- patient/
|           `-- web/
`-- melos.yaml
```

## Migration Notes

- `lib/main.dart` is now a compatibility runner that exports the shared app shell for existing tests and commands.
- Shared constants, language settings, app text, and Riverpod migration provider live in `packages/shared_utils`.
- Shared domain data starts in `packages/shared_models`.
- Reusable visual system, routing helpers, catalog demo data, doctor cards, panels, dashboard shell, and detail widgets live in `packages/ui_kit`.
- `packages/firebase_services` defines the Firebase backend boundary and canonical collection names. The original codebase did not contain Firebase client calls, so no Firebase behavior was removed.
- Feature UI has been split from the previous monolithic file into `lib/src/features/*`, with auth screens in `packages/auth_module` and booking/teleconsult screens in `packages/appointments_module`.
- The new independent apps are thin entrypoints over the same app shell and route table so functionality remains consistent while module-specific app ownership is established.
