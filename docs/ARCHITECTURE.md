# Architecture

JD Gyms Concept is two programs: a Flutter app (`app/`) and a FastAPI backend (`api/`).
The backend exists to pin down exactly which APIs the app needs, so a real vendor system
could replace it without changing the app.

```
app (Flutter)  ──HTTPS/JSON──▶  api (FastAPI, SQLite)
   │                                  │
   ├─ Hive: last good responses       └─ /v1/dev/* drives the demo (dev mode only)
   └─ Keychain/Keystore: tokens, pass secret
```

## Backend (`api/`)

- `api/main.py` builds the app. Every route sits under `/v1`; the OpenAPI document is
  exported to `docs/openapi.json` and summarised in `docs/API.md` (`make openapi`).
- `api/routers/` has one module per area (auth, join, member, passes, gyms, classes,
  progress, rewards, membership, payments, notifications, privacy, support, dev).
  Business rules live in `api/services/`.
- Data is SQLite through `api/db.py`. `make seed` (or `POST /v1/dev/reset`) rebuilds the
  deterministic demo data: Alex Morgan, member JD 1048 2231, home gym Wigan.
- `api/clock.py` is the only source of "now", so rules such as late cancellation and
  waitlist expiry can be tested at any moment. Stored times are UTC; the gym's zone is
  Europe/London.
- Errors always look like `{"error": {"code": "...", "message": "..."}}`. Money is in pence
  with a ready-to-show `display` string.
- Auth is an emailed magic link or six-digit code. In dev mode the response carries the code
  so the app's simulated email can finish sign-in. Access tokens last 15 minutes and are
  refreshed with a refresh token.
- Tests: `api/tests`, run with `make test-api` (ruff and pytest).

## App (`app/lib`)

```
lib/
  main.dart          opens storage, loads saved credentials, starts the app
  app.dart           MaterialApp.router, light and dark themes
  core/
    api/             Dio client, token refresh, cachedGet (offline fallback)
    config/env.dart  API address (--dart-define=API_BASE_URL=...)
    device/          biometrics, calendar/share/clipboard, screen brightness
    notifications/   local notifications; a tap opens the route in the payload
    router/          go_router: tab shell, deep links, redirect when signed out
    session/         signed in, locked (Face ID) or signed out
    storage/         Hive cache and secure storage
    theme/           AppTheme ThemeExtension generated from design-reference/tokens.json
    util/clock.dart  the app's single "now", fixed in tests and goldens
    widgets/         shared components: cards, rows, buttons, sheets, states
  features/<area>/
    data/            Riverpod providers and a repository for writes
    domain/          freezed models (generated from the OpenAPI schemas)
    presentation/    screens and their private widgets
```

### State and data

- Riverpod holds all state. Each screen watches providers from its feature's `data/`
  folder; writes go through a repository that calls the API and invalidates what changed.
- `cachedGet` fetches a GET and saves the JSON in Hive. With no connection it returns the
  saved copy marked `fromCache`, and `AsyncView` shows an offline banner above it. With
  nothing saved, the screen shows an error with Retry. Every data screen has loading,
  empty, error and offline states.
- Models are freezed classes. `tool/gen_models.py` writes them from `docs/openapi.json`;
  `dart run build_runner build` generates the rest.

### Pass

The entry pass works without a signal. At sign-in the API issues a per-device secret, kept
in secure storage. The phone makes a new QR code every 30 seconds and a six-digit PIN from
that secret (HMAC-SHA256, see `features/pass/domain/pass_codes.dart`). The API checks the
same codes at the gate, as in `api/services/passcodes.py`.

### Navigation

- `core/router/routes.dart` lists every path. Tabs (Home, Classes, Rewards, Profile) sit in a
  stateful shell; other screens are pushed over it.
- Notifications and links carry a route, so any screen can open on its own. Back buttons fall
  back to a sensible parent when there is nothing to pop.
- When the app opens signed out, the requested route is kept and opened after sign-in.

### Look and accessibility

- Colours come only from `AppTheme` (`context.tok`). Feature code has no hard-coded colours;
  green always carries near-black text. Device mock-ups use `PreviewColors`.
- Cards have a 1px hairline, radius 20 and no shadow.
- Tap targets are at least 44pt, controls carry semantics labels, layouts grow at 130% text,
  and `Motion` turns animations and page transitions off when the system asks for reduced
  motion.
- Anything outside this prototype opens a "Not in this prototype" sheet, so no button is dead.

### Simulated, by design

There are no payment, wallet, watch, analytics or tracking SDKs. Card payments, Apple and
Google Pay, Wallet passes, watch apps, widgets and Live Activities are simulated, and the
last four are shown as previews in Settings → Wallet, watch and widgets.

## Tests

| Where | What |
| --- | --- |
| `api/tests` | API rules and responses (pytest) |
| `app/test/core`, `app/test/features` | widgets and screens against recorded API responses |
| `app/test/features/offline` | saved data and banners on every data screen |
| `app/test/a11y` | main screens at 130% text: no overflow, 44pt labelled targets |
| `app/test/goldens` | Home, Classes, Pass and Profile, light and dark |
| `app/integration_test` | sign in and walk the tabs on a simulator against the local API |

Fixtures in `app/test/fixtures` are real API responses saved by `tool/capture_fixtures.py`;
their dates move to the day the tests run. Goldens fix the clock and load the bundled fonts,
and are rendered on macOS: regenerate them with `make goldens` after a visual change.

The launcher icons and launch images are drawn from text by `tool/make_icons.py`
(`make icons`): the letters JD in Manrope ExtraBold on the brand green. No logo files are used.
