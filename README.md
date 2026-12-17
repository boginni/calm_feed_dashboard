# Calm Feed dashboard

The dashboard of [Calm Feed](../../src/chrome_extensions/safe_browsing): a browser extension that filters
anxiety-inducing posts on YouTube, X and Instagram, judged by a local AI, your own API key, or the Calm Feed relay.

- **Your dashboard:** this month's AI checks against your limit, the last 30 days by where each verdict came
  from (already judged, a PC, free APIs, a paid API, keywords only), which sources to use, your devices (each
  browser signed in, with what it checked; forget one), and your PCs lending their GPU.
- **Admin** (custom claim `admin: true`, set with `safe_browsing/relay/tools/set_admin.py`): the relay's
  health, everyone's usage and API cost, each AI API's allowance and errors, the PCs, and every user's access.

Firebase project `calm-feed-6ddf9`, shared with the landing page. The relay writes the data; this app reads it
with the signed-in user's token, so `firestore.rules` decides what each person sees. Titles and verdicts are
never stored online: only counts and settings. Schema: `safe_browsing/relay/README.md`.

## Structure

```
lib/src/
  domain/      entities (usage, devices, hosts, providers, relay status, profiles), repository contracts
  external/    Firestore over REST (firestore_datasource.dart), models, repositories
  ui/          dashboard/, everyone/, privacy/, admin/ (lists), provider_editor/, host_editor/, relay_editor/,
               usage/ (shared chart), auth/ (from feature_lib), settings/, splash/
packages/      app_l10n (en, pt), app_assets, app_design_system (stacked bar chart, section panel, metrics strip, dense table)
firestore.rules, firebase.json   rules, emulators, hosting
```

Sign-in is `feature_auth` + `feature_auth_firebase` from `../feature_lib`; `Result`/`Failure` and typed routes
from `../feature_support_lib`. Conventions: `CLAUDE.md`.

## Running

```bash
flutter pub get
flutter run -d chrome --dart-define-from-file=debug.env      # the real project (debug.env from example.env)
```

**Against the emulators** (Java needed), with the rules:

```bash
firebase emulators:start --only auth,firestore --project demo-calm-feed
flutter run -d chrome --dart-define-from-file=emulator.env
```

To fill them with data, run the relay against them (`safe_browsing/relay/README.md`, "Testing").

## Firebase setup (once)

1. **Authentication → Sign-in method → Email/Password → Enable** (console).
2. **Firestore:** create the database (`southamerica-east1`), then publish the rules: `firebase deploy --only firestore:rules`.
3. **Hosting:** `firebase hosting:sites:create calm-feed-dashboard`, then `flutter build web --release --dart-define-from-file=release.env` and `firebase deploy --only hosting`.
4. Make yourself an admin: `python3 relay/tools/set_admin.py <your email>` on the relay's machine, then sign out and in.

## Icon

The landing's leaf (`../calm_feed_landing/icons/calm_feed_1024.png`) inside a usage gauge, drawn at `icons/calm_feed_dashboard_1024.png`; the icons in `web/`, `icons/web/`, `android/` (adaptive, with a monochrome layer) and `ios/` come from the same drawing.
