# ali_flutter_template

Opinionated Flutter starter template with feature-first structure, flavor-based configuration, and minimal networking and routing setup.

## Template Features

- Feature-based folder structure (`lib/features/<feature>/...`)
- Three flavors with separate config files:
  - `dev` -> `config/dev.json`
  - `staging` -> `config/staging.json`
  - `production` -> `config/production.json`
- Minimal **Dio** setup via `lib/core/network/api_client.dart`
  - Base URL from Dart define: `API_BASE_URL`
  - Default timeouts and JSON accept header
  - Typed failure mapping component in `lib/core/network/failures/`
- Minimal **Go Router** setup via `lib/core/router/app_router.dart`
  - Routes: `/` (`HomeScreen`) and `/login` (`LoginScreen`)
- Auth feature starter with `flutter_hooks`:
  - `lib/features/auth/presentation/screens/login_screen.dart`
  - Hook-based text controllers and password visibility toggle
  - Riverpod auth controller + repository contract/fake implementation
- Riverpod + code generation foundation for scalable state management
- Shared core layer for app-wide concerns (`core/theme`, `core/router`, `core/network`)

## Dependencies

### Runtime dependencies

- `flutter` (SDK)
- `cupertino_icons`
- `hooks_riverpod`
- `flutter_hooks`
- `riverpod_annotation`
- `go_router`
- `dio`
- `freezed_annotation`
- `json_annotation`
- `google_fonts`
- `flutter_security_detection`

### Dev dependencies

- `flutter_test` (SDK)
- `flutter_lints`
- `riverpod_generator`
- `build_runner`
- `freezed`
- `json_serializable`

## Run Flavors

Use the `makefile` shortcuts:

- `make dev` -> run app with `config/dev.json`
- `make staging` -> run app with `config/staging.json`
- `make production` -> build Android APK with `config/production.json`

### Equivalent Flutter commands

```bash
flutter run --flavor dev --dart-define-from-file=config/dev.json
flutter run --flavor staging --dart-define-from-file=config/staging.json
flutter build apk --flavor production --dart-define-from-file=config/production.json
```

## Documentation Templates

- See `docs/README.md` for project templates:
  - progress
  - architecture
  - roadmap
  - test plan
  - failure component extraction plan
