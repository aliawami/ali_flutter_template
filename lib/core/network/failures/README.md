# Failure Component (Extractable)

This component standardizes how network/auth errors are represented and shown in the UI.

## What it does

- Converts raw transport errors (especially Dio) into typed `AppFailure`.
- Separates internal error details from user-facing messages.
- Keeps feature code independent from Dio-specific handling.
- Provides a stable boundary that can later be extracted into a package.

## Files

- `app_failure.dart`
  - `AppFailureType` enum for known failure classes.
  - `AppFailure` model with `userMessage` for UI-safe display.
- `failure_mapper.dart`
  - Framework-agnostic mapper contract (`FailureMapper`).
- `dio_failure_mapper.dart`
  - `DioFailureMapper` implements `FailureMapper`.
  - `map(Object)` converts `DioException` and unknown errors into `AppFailure`.
  - Handles auth-centric mappings (`invalidCredentials`, `emailNotVerified`, `accountLocked`) and transport/server cases.

## Current mapping rules (summary)

- Timeout/connectivity
  - Connection/send/receive timeout -> `timeout`
  - Connection/bad certificate -> `network`
  - Request cancellation -> `cancelled`
- HTTP status
  - `401` -> `invalidCredentials` / `emailNotVerified` / fallback `unauthorized`
  - `403` -> `accountLocked` / fallback `forbidden`
  - `404` -> `notFound`
  - `422` -> `validation`
  - `429` -> `tooManyRequests`
  - `>=500` -> `server`
  - fallback -> `unknown`

## Why this shape is package-ready

- `AppFailure` is framework-agnostic and reusable in any feature.
- Dio integration is isolated to one mapper file.
- You can later split into:
  - core failure package (types/contracts), and
  - dio adapter package (mapper/interceptors).

## How to use in features

1. Repository catches/throws errors.
2. Controller depends on `FailureMapper` and maps errors via `map(error)`.
3. UI shows `failure.userMessage`.

## Next extraction steps

- Move this folder into a standalone package.
- Add adapter interfaces for non-Dio clients (e.g., GraphQL/HTTP package).
- Add localization support for `userMessage` keys.
