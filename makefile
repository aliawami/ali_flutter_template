dev:
	flutter run --flavor dev --dart-define-from-file=config/dev.json

staging:
	flutter run --flavor staging --dart-define-from-file=config/staging.json

production:
	flutter build apk --flavor production --dart-define-from-file=config/production.json