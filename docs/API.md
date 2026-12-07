# JD Gyms Concept API

The endpoints the member app needs, grouped by feature, with the screens that use them. It is
written for a vendor replacing this prototype backend: match these shapes and the app works
unchanged. The full machine-readable spec is [openapi.json](openapi.json); run the API and
open `/docs` to try any call.

Unofficial concept, not affiliated with JD Gyms. All data is placeholder data.

## Conventions

- Base path `/v1`. JSON in and out. Times are UTC ISO 8601 (`2026-12-07T19:15:00Z`); dates are
  the gym's local date (`2026-12-07`).
- Money is `{"pence": 3499, "display": "£34.99"}`. `pence` is `null` when the price is set by
  the gym, and `display` then reads "Price set by your gym".
- Auth: `Authorization: Bearer <access token>`. Access tokens last 15 minutes. Swap the refresh
  token at `POST /v1/auth/refresh`; refresh tokens rotate on every use. A `401` with code
  `token_expired` means refresh and retry.
- Errors always have this shape, with a stable `code` and a message the app can show as is:

  ```json
  {"error": {"code": "class_full", "message": "This class is full. Join the waitlist instead."}}
  ```

  Validation errors use `422` with `details.fields` naming each bad field.
- Labels such as `time_label`, `spaces_text` or `next_payment_label` are ready to display, so
  wording and date formats live on the server.

## Business rules the server enforces

| Rule | Where | Error code |
|---|---|---|
| A class takes at most `capacity` bookings; an open waitlist offer holds a space | Classes | `class_full` |
| Waitlist is first come, first served | Classes | |
| A freed space is offered to the next person for 15 minutes, then moves on | Classes | `offer_expired` |
| Free cancellation until 2 hours before the start; later cancellations are allowed and recorded as late | Classes | |
| Ratings only after the class ends, once, by people who were booked | Classes | `class_not_ended`, `already_rated` |
| Freeze is 1 to 3 months and starts on the next billing date | Membership | `invalid_freeze_length` |
| Nothing is charged while frozen; the pass and the streak pause | Membership, Pass, Progress | `membership_frozen` |
| Cancelling ends at the end of the paid period with nothing more to pay | Membership | `already_cancelled` |
| Account deletion is blocked while the membership is active and needs `confirm: "DELETE"` | Member | `membership_active`, `confirmation_required` |
| Entry tokens expire after 30 seconds and can be used once | Pass | `code_expired`, `code_used` |
| A failed payment keeps the pass working for 7 days | Pass, Payments | `membership_payment_failed` |
| Magic links work once, for 15 minutes; resend at most every 30 seconds | Auth | `link_used`, `link_expired`, `too_soon` |

## Offline entry codes

The pass works without signal. At sign-in the device receives a `pass_secret`. Each 30-second
step (`unix_seconds // 30`) the app makes:

- QR: `o1.<device_id>.<step>.<mac>`, where `mac` is the first 20 hex characters of
  HMAC-SHA256(key = bytes of the hex `pass_secret`, message = `"<device_id>.<step>"`).
- PIN: six digits, TOTP dynamic truncation of HMAC-SHA256(secret, `"pin.<step>"`).

`POST /v1/pass/validate` accepts these within one step of now, once each. Test vector: secret
`"11" * 32`, device 7, step 59889031 gives `o1.7.59889031.ca86269372d5ac7a40e3` and PIN `585305`.

## Endpoints


### Health

Liveness.

| Method | Path | What it does | Used by | Errors |
|---|---|---|---|---|
| GET | `/v1/health` | Health check | App start (offline detection) |  |

### Auth

Email magic link sign-in, tokens and sign-out.

| Method | Path | What it does | Used by | Errors |
|---|---|---|---|---|
| POST | `/v1/auth/magic-link` | Email me a sign-in link | Welcome, CheckEmail (resend) | 422, 429 |
| POST | `/v1/auth/verify` | Finish sign-in | CheckEmail, deep link | 400, 410, 422 |
| POST | `/v1/auth/refresh` | Refresh tokens | Every screen (HTTP client) | 401, 422 |
| POST | `/v1/auth/logout` | Log out this device | Profile (Log out) | 401 |
| POST | `/v1/auth/logout-all` | Sign out everywhere | Profile, Devices | 401 |

### Join

Plans and creating a membership. Screens: JoinGym to Setup.

| Method | Path | What it does | Used by | Errors |
|---|---|---|---|---|
| GET | `/v1/plans` | Plans at a gym | JoinPlan, ChangePlan | 404, 422 |
| POST | `/v1/members` | Join (create a member) | JoinPay, JoinDone | 400, 402, 404, 409, 422 |
| POST | `/v1/members/me/setup` | Save first-run setup | Setup | 401, 422 |

### Member

Profile, devices, data export and deletion.

| Method | Path | What it does | Used by | Errors |
|---|---|---|---|---|
| GET | `/v1/members/me` | My profile | Home, Profile, Details, Pass | 401 |
| DELETE | `/v1/members/me` | Delete my account | DeleteAccount | 400, 401, 409, 422 |
| PATCH | `/v1/members/me` | Update my details | Details | 401, 409, 422 |
| GET | `/v1/members/me/devices` | Signed-in devices | Devices, Settings | 401 |
| DELETE | `/v1/members/me/devices/{device_id}` | Sign out a device | Devices | 401, 404, 422 |
| POST | `/v1/members/me/export` | Download my data | Privacy | 401 |

### Pass

Rotating entry codes, PIN and the gate check.

| Method | Path | What it does | Used by | Errors |
|---|---|---|---|---|
| GET | `/v1/pass` | Current entry code | Pass, Home | 401, 403 |
| GET | `/v1/pass/pin` | Entry PIN | PassPin | 401, 403 |
| POST | `/v1/pass/validate` | Gate check | Gate hardware (not the app) | 400, 403, 404, 409, 410, 422 |

### Gyms

Gym finder, gym info and live occupancy.

| Method | Path | What it does | Used by | Errors |
|---|---|---|---|---|
| GET | `/v1/gyms` | Find a gym | GymFinder, JoinGym | 400, 422, 401 |
| GET | `/v1/gyms/{gym_id}` | Gym info | GymInfo, ContactGym | 404, 422, 401 |
| GET | `/v1/gyms/{gym_id}/occupancy` | Live occupancy | Home, LiveGym | 401, 404, 422 |
| POST | `/v1/gyms/{gym_id}/quiet-alert` | Tell me when it's quiet | LiveGym | 401, 404, 422 |
| DELETE | `/v1/gyms/{gym_id}/quiet-alert` | Cancel quiet alert | LiveGym | 401, 422 |
| PUT | `/v1/members/me/home-gym` | Set home gym | GymInfo | 401, 404, 422 |

### Classes

Timetable, booking, waitlist and ratings.

| Method | Path | What it does | Used by | Errors |
|---|---|---|---|---|
| GET | `/v1/classes` | Timetable for a day | Classes, ClassFilters | 401, 404, 422 |
| GET | `/v1/classes/{class_id}` | Class detail | ClassDetail, Booked, CancelBooking | 401, 404, 422 |
| POST | `/v1/classes/{class_id}/book` | Book a class | ClassDetail, Classes | 401, 403, 404, 409, 422 |
| POST | `/v1/classes/{class_id}/waitlist` | Join the waitlist | Classes, ClassDetail | 401, 403, 404, 409, 422 |
| GET | `/v1/waitlist/{entry_id}` | Waitlist place | SpotOffered | 401, 404, 422 |
| DELETE | `/v1/waitlist/{entry_id}` | Leave the waitlist | MyBookings | 401, 404, 422 |
| POST | `/v1/waitlist/{entry_id}/claim` | Claim an offered space | SpotOffered | 401, 404, 409, 410, 422 |
| POST | `/v1/waitlist/{entry_id}/pass` | Pass an offered space on | SpotOffered | 401, 404, 409, 422 |
| GET | `/v1/bookings` | My bookings | MyBookings, Home (Up next), Booked | 401, 422 |
| DELETE | `/v1/bookings/{booking_id}` | Cancel a booking | CancelBooking | 401, 404, 409, 422 |
| POST | `/v1/classes/{class_id}/rating` | Rate a class | RateClass | 401, 403, 404, 409, 422 |
| GET | `/v1/ratings/pending` | Class waiting for a rating | Home (rating prompt) | 401 |

### Progress

Visits from door scans, streaks and stats.

| Method | Path | What it does | Used by | Errors |
|---|---|---|---|---|
| GET | `/v1/visits` | Visit history | Progress | 422, 401 |
| GET | `/v1/progress/summary` | Progress summary | Progress, Home (This week) | 401 |

### Rewards

JD Cash, JD Status, offers and referrals.

| Method | Path | What it does | Used by | Errors |
|---|---|---|---|---|
| GET | `/v1/rewards` | JD Cash and earn tasks | Rewards, LinkStatus | 401 |
| GET | `/v1/rewards/transactions` | JD Cash history | Rewards | 401 |
| POST | `/v1/rewards/link-status` | Link JD Status | LinkStatus | 401, 409, 422 |
| DELETE | `/v1/rewards/link-status` | Unlink JD Status | LinkStatus | 401, 409 |
| GET | `/v1/offers` | Member offers | Rewards | 401 |
| GET | `/v1/offers/{offer_id}` | Offer detail | OfferDetail | 401, 404, 422 |
| GET | `/v1/referrals` | Refer a friend | Refer, Profile | 401 |
| POST | `/v1/referrals/share` | Share my code | Refer | 401, 422 |

### Membership

Plan changes, freeze, cancel and rejoin.

| Method | Path | What it does | Used by | Errors |
|---|---|---|---|---|
| GET | `/v1/membership` | My membership | Profile, Home, Freeze, Cancel, CancelDone | 401, 404 |
| POST | `/v1/membership/change-plan` | Change plan | ChangePlan | 401, 404, 409, 422 |
| GET | `/v1/membership/freeze/preview` | Preview a freeze | Freeze | 400, 401, 422 |
| POST | `/v1/membership/freeze` | Freeze my membership | Freeze, FreezeDone | 400, 401, 409, 422 |
| DELETE | `/v1/membership/freeze` | Undo freeze | FreezeDone (Undo), Profile | 401, 409 |
| POST | `/v1/membership/cancel` | Cancel my membership | Cancel, CancelDone | 401, 409, 422 |
| POST | `/v1/membership/rejoin` | Rejoin | CancelDone | 401, 409 |

### Payments

History, receipts, payment method and retries.

| Method | Path | What it does | Used by | Errors |
|---|---|---|---|---|
| GET | `/v1/payments` | Payments and receipts | Payments, PaymentFailed | 401 |
| GET | `/v1/payments/{payment_id}/receipt` | Receipt PDF | Payments | 401, 404, 422 |
| GET | `/v1/payment-method` | Payment method | PaymentMethod | 401 |
| PUT | `/v1/payment-method` | Change payment method | PaymentMethod | 401, 402, 422 |
| POST | `/v1/payments/retry` | Try a failed payment again | PaymentFailed | 401, 409 |

### Notifications

In-app notification centre and preferences.

| Method | Path | What it does | Used by | Errors |
|---|---|---|---|---|
| GET | `/v1/notifications` | Notification centre | Notifications, Home (bell) | 401 |
| POST | `/v1/notifications/read` | Mark as read | Notifications | 422, 401 |
| GET | `/v1/notification-preferences` | Notification preferences | Settings | 401 |
| PUT | `/v1/notification-preferences` | Save notification preferences | Settings, Setup | 422, 401 |

### Privacy

What the app may use.

| Method | Path | What it does | Used by | Errors |
|---|---|---|---|---|
| GET | `/v1/privacy-preferences` | Privacy preferences | Privacy | 401 |
| PUT | `/v1/privacy-preferences` | Save privacy preferences | Privacy | 422, 401 |

### Support

Chat, feedback, gym messages, fault reports and help.

| Method | Path | What it does | Used by | Errors |
|---|---|---|---|---|
| GET | `/v1/support/conversation` | Support conversation | Support | 401 |
| POST | `/v1/support/messages` | Send a support message | Support | 401, 422 |
| POST | `/v1/feedback` | Send app feedback | Feedback | 401, 413, 422 |
| POST | `/v1/gyms/{gym_id}/messages` | Message the gym team | ContactGym | 401, 404, 422 |
| POST | `/v1/gyms/{gym_id}/fault-reports` | Report a broken machine | ContactGym | 401, 404, 413, 422 |
| GET | `/v1/help/articles` | Help articles | Help | 422 |

### Dev

Demo controls. Dev mode only.

| Method | Path | What it does | Used by | Errors |
|---|---|---|---|---|
| POST | `/v1/dev/reset` | Reset demo data | Demo panel |  |
| POST | `/v1/dev/waitlist-offer` | Trigger a waitlist offer | Demo panel | 401 |
| POST | `/v1/dev/quiet` | Trigger a quiet-gym alert | Demo panel | 401 |
| POST | `/v1/dev/fail-payment` | Trigger a failed payment | Demo panel | 401 |
| POST | `/v1/dev/end-class` | Fast-forward a class to ended | Demo panel | 401 |
