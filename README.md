# JD Gyms Concept

An unofficial concept for a redesigned JD Gyms member app. Not affiliated with JD Gyms.

- `app/` Flutter app for iPhone and Android
- `api/` FastAPI backend that shows exactly which APIs the app needs
- `docs/` API reference, architecture and a demo script
- `design-reference/` the 48 screen designs (read-only)

All data is placeholder data. Payments, Wallet passes and watch apps are simulated.

## Run it

Needs Python 3.11+ with [uv](https://docs.astral.sh/uv/), Flutter (stable) and Xcode or Android Studio.

1. `make seed` creates the demo database.
2. `make api` starts the backend on http://localhost:8000 (OpenAPI at `/docs`).
3. `make app-ios` or `make app-android` runs the app.
4. `make test` runs every test.

More detail is added as the project grows.
