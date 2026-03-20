.PHONY: all format analyze test test-app test-app-ci fix clean run

# Device to run on: chrome, macos, ios, android (default: chrome)
DEVICE ?= chrome
# Port for Flutter web dev server
WEB_PORT ?= 3000

# Shorthand for running commands in the app directory
APP = cd apps/myapp

## Run all checks (format, analyze, test)
all: format analyze test

## Run the app (use DEVICE=macos, DEVICE=ios, etc.)
run:
	$(APP) && flutter run -d $(DEVICE)

## Format all Dart code
format:
	dart format .

## Run the analyzer across all packages
analyze:
	flutter analyze apps/

## Run all tests
test: test-app

## Run app tests
test-app:
	$(APP) && flutter test

## Run app tests for CI (injects build info)
test-app-ci:
	$(APP) && flutter test \
		--dart-define=COMMIT_HASH=$$(git rev-parse --short HEAD) \
		--dart-define=BUILD_DATE="$$(date -u +'%Y-%m-%d %H:%M UTC')"

## Apply auto-fixes
fix:
	dart fix --apply

## Delete build artifacts
clean:
	$(APP) && flutter clean
