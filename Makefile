.PHONY: help api seed test test-api test-app lint format openapi app-ios app-android goldens integration icons

IOS_DEVICE ?= iPhone 17 Pro
ANDROID_AVD ?= Medium_Phone_API_36.1
API_HOST ?= 0.0.0.0
API_PORT ?= 8000

help:
	@echo "make api          Run the FastAPI backend on :$(API_PORT) (dev mode, auto reload)"
	@echo "make seed         Reset the database to the deterministic demo data"
	@echo "make app-ios      Boot the iOS simulator and run the app"
	@echo "make app-android  Boot the Android emulator and run the app"
	@echo "make test         Run backend and app tests"
	@echo "make goldens      Regenerate the golden screenshots"
	@echo "make integration  Run the end-to-end test on the iOS simulator (needs make api)"
	@echo "make icons        Redraw the launcher icons and launch images from text"
	@echo "make lint         ruff + flutter analyze"
	@echo "make openapi      Export docs/openapi.json and docs/API.md"

api:
	cd api && uv run uvicorn api.main:create_app --factory --reload --host $(API_HOST) --port $(API_PORT)

seed:
	cd api && uv run python -m api.seed

test: test-api test-app

test-api:
	@if [ -d api/tests ]; then cd api && uv run ruff check . && uv run pytest -q; fi

test-app:
	@if [ -f app/pubspec.yaml ]; then cd app && flutter analyze && flutter test; fi

lint:
	@if [ -f api/pyproject.toml ]; then cd api && uv run ruff check . && uv run ruff format --check .; fi
	@if [ -f app/pubspec.yaml ]; then cd app && flutter analyze; fi

format:
	@if [ -f api/pyproject.toml ]; then cd api && uv run ruff format . && uv run ruff check --fix .; fi
	@if [ -f app/pubspec.yaml ]; then cd app && dart format lib test integration_test; fi

openapi:
	cd api && uv run python -m api.scripts.export_openapi ../docs

icons:
	uv run --project api --with pillow python tool/make_icons.py

goldens:
	cd app && flutter test --update-goldens test/goldens

integration:
	cd app && flutter test integration_test -d "$(IOS_DEVICE)"

app-ios:
	open -a Simulator
	xcrun simctl boot "$(IOS_DEVICE)" 2>/dev/null || true
	cd app && flutter run -d "$(IOS_DEVICE)"

app-android:
	flutter emulators --launch $(ANDROID_AVD)
	cd app && flutter run -d emulator
