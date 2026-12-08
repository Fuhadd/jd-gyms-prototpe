# JD Gyms Concept

An unofficial concept for a redesigned JD Gyms member app. Not affiliated with JD Gyms.

- `app/` Flutter app for iPhone and Android
- `api/` FastAPI backend that shows exactly which APIs the app needs
- `docs/` [architecture](docs/ARCHITECTURE.md), [demo script](docs/DEMO.md) and [API reference](docs/API.md)
- `design-reference/` the screen designs (read-only)

All data is placeholder data. Payments, Wallet passes, watch apps, widgets and Live
Activities are simulated. There are no payment, analytics or tracking SDKs.

## Run it

Needs Python 3.11+ with [uv](https://docs.astral.sh/uv/), Flutter 3.35 (stable) and Xcode or
Android Studio.

1. `make seed` creates the demo database.
2. `make api` starts the backend on http://localhost:8000 (OpenAPI at `/docs`).
3. `make app-ios` or `make app-android` runs the app.
4. Sign in as `alex@example.com`, then follow [docs/DEMO.md](docs/DEMO.md).

## Check it

1. `make test` runs the API and app tests, including goldens and accessibility checks.
2. `make integration` runs the end-to-end test on the iOS simulator (with `make api` running).
3. `make lint` runs ruff and the Flutter analyzer.

`make help` lists every target, including `goldens` and `openapi`.
