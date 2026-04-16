# Failure Component Extraction Plan

## Goal

Extract the failure handling module into reusable packages while keeping app code stable.

## Current State

- In-app component location: `lib/core/network/failures/`
- Existing surface: `failures.dart`
- Contracts:
  - `AppFailure`
  - `AppFailureType`
  - `FailureMapper`
- Adapter:
  - `DioFailureMapper`

## Target Package Split

## 1) `app_failures_core`

- Contents:
  - `AppFailure`
  - `AppFailureType`
  - `FailureMapper`
- No Dio dependency.
- This package is imported by features/controllers/domain.

## 2) `app_failures_dio_adapter`

- Contents:
  - `DioFailureMapper`
  - optional Dio interceptors
- Depends on:
  - `dio`
  - `app_failures_core`

## Extraction Steps

1. Create package repos (or mono-repo packages) and move files.
2. Keep API names identical to avoid app-layer rewrites.
3. Replace local imports with package imports.
4. Keep app-local `failures.dart` as transitional facade if needed.
5. Run full test suite and compare behavior.
6. Remove transitional facade after migration is stable.

## Versioning Strategy

- Start both packages at `0.1.0`.
- Use semver:
  - patch for bugfix mapping changes
  - minor for additive failure types
  - major for breaking API/message policy changes

## Quality Gate Before Extraction

- [ ] Mapper tests cover all required status/error branches.
- [ ] UI uses only `AppFailure.userMessage` (no raw exceptions).
- [ ] At least one consuming feature (auth) fully integrated.
- [ ] CI runs analyze + tests on every change.

## Risks

- Mapping policy drift between apps.
  - Mitigation: keep a shared policy doc and test fixtures.
- Overfitting to one backend error format.
  - Mitigation: support pluggable response message extraction.
- Breaking UX copy on package updates.
  - Mitigation: move toward message keys + app-side localization.

## Future Enhancements

- Add localization key support (`failure.key`) in core model.
- Add telemetry hooks for failure analytics.
- Add adapters for non-Dio clients.
