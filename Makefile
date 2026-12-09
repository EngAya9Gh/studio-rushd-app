.PHONY: setup gen l10n watch format analyze test run-dev run-web run-staging run-prod build-apk build-ipa clean

## First run after cloning: dependencies + generated code
setup:
	flutter pub get
	$(MAKE) gen

## Generate code (translations, injectable, freezed, json_serializable)
gen: l10n
	dart run build_runner build

## Translations: lib/l10n/arb/*.arb -> lib/l10n/gen (committed).
## The options live here, not in l10n.yaml: with an l10n.yaml, `flutter run`
## treats the generated files as build outputs and deletes them when the
## build configuration changes (e.g. Chrome without env, then tests with env).
l10n:
	flutter gen-l10n --arb-dir=lib/l10n/arb --template-arb-file=app_ar.arb \
		--output-dir=lib/l10n/gen --output-localization-file=app_localizations.dart \
		--no-nullable-getter
	dart format lib/l10n/gen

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
