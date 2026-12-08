# Demo script

About ten minutes. Start the backend and the app first (see the README). Everything you see
is placeholder data for Alex Morgan, member JD 1048 2231, home gym Wigan.

## Before you start

- `make seed` gives a clean start. The demo panel can also reset everything later.
- On a simulator, Face ID is under Features → Face ID → Enrolled, then Matching Face.

## 1. Welcome and sign in

1. The welcome screen shows "Unofficial concept, not affiliated with JD Gyms" at the foot.
2. Tap **Email me a sign-in link**, enter `alex@example.com` and tap **Send link**.
3. Tap **Open mail app**. A simulated email opens with the link and the six-digit code.
4. Tap **Sign in to JD Gyms Concept**. Next time the app opens with Face ID.

Joining instead: tap **Join from £34.99** on the welcome screen. Wigan is shown as the gym.
Choose a plan, add details and pay with any test card. A card ending 0002 is declined, to
show the error. Apple Pay and Google Pay are simulated.

## 2. Home and the pass

1. Home shows the pass, how busy Wigan is right now, this week's visits and your next class.
2. Tap **Tap to scan in**. The QR code changes every 30 seconds and the screen brightens.
3. Tap **Show PIN instead** for the six-digit code. Both work without a signal.

## 3. Classes

1. Open **Classes**. Filter by type or time of day.
2. Open a class with spaces and tap **Book my space**. It goes into your calendar and a
   reminder is set.
3. Open a full class and tap **Join the waitlist** to see your place in the queue.
4. Open **My bookings** to cancel. Cancelling close to the start is allowed but marked late.

## 4. Rewards, progress and profile

- **Rewards**: JD Cash (up to 10% back at JD and 100+ brands), JD Status, offers and
  referrals.
- **Home → This week** opens progress: streak, month stats and the visit heat map.
- **Profile**: personal details, change plan, freeze (1 to 3 months, no payment while
  frozen), payments and receipts, settings, help, and cancel membership.

## 5. The demo panel

Open **Profile → Settings**, scroll to the bottom and tap the version line seven times.

| Moment | What happens |
| --- | --- |
| Offer a waitlist space | A notification arrives; the offer counts down until you claim it |
| Make the gym quiet | Wigan drops to quiet and a quiet-gym alert arrives |
| Fail the last payment | Home shows the payment problem with retry and update card |
| End your next class | You're asked how the class went |

- **Pretend to be offline** makes every request fail. Screens keep their saved data under an
  offline banner, and the pass still works.
- **Previews** show the Wallet pass, the watch, home-screen widgets, the lock-screen countdown
  and the Dynamic Island. These are simulated.
- **Reset demo data** puts everything back and signs you out.

## If something goes wrong

- "Can't reach the server": check `make api` is running. On a real phone, build with
  `--dart-define=API_BASE_URL=http://<your-laptop-ip>:8000`.
- The Android emulator reaches your computer at `10.0.2.2`, which the app uses on its own.
