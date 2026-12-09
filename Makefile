.PHONY: setup gen watch format analyze test run-dev run-web run-staging run-prod build-apk build-ipa clean

## First run after cloning: dependencies + generated code
setup:
	flutter pub get
	$(MAKE) gen

## Generate code (injectable, freezed, json_serializable, l10n)
gen:
	flutter gen-l10n
	dart run build_runner build

## Regenerate on every save while developing
watch:
	dart run build_runner watch

format:
	dart format lib test

analyze:
	dart analyze --fatal-infos

test:
	flutter test --dart-define-from-file=env/dev.json

run-dev:
	flutter run --dart-define-from-file=env/dev.json

## Quick preview in Chrome while developing (the app ships on iOS and Android)
run-web:
	flutter run -d chrome --dart-define-from-file=env/dev.json

run-staging:
	flutter run --dart-define-from-file=env/staging.json

run-prod:
	flutter run --release --dart-define-from-file=env/prod.json

build-apk:
	flutter build apk --release --dart-define-from-file=env/prod.json

build-ipa:
	flutter build ipa --release --dart-define-from-file=env/prod.json

clean:
	flutter clean
	flutter pub get
