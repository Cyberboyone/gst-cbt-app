# FUK CBT APP

A computer-based test (CBT) practice app for Nigerian university students,
built with Flutter. Practice GST and related courses **offline**, sit timed
mock exams, and track XP, streaks, badges and best scores — no account or
sign-in needed.

- **Version:** 1.0.5+7
- **Privacy Policy:** https://cyberboyone.github.io/gst-cbt-app/privacy-policy.html
  (also linked in-app under About → Privacy Policy; source: [`docs/privacy-policy.html`](docs/privacy-policy.html))
- **Play Store listing copy:** [`docs/play-listing.md`](docs/play-listing.md)
- **Support & feedback:** +234 814 545 5720 (About screen in the app)

## Features

- **16 courses** with bundled question banks (GST 102, GST 111, GST 301,
  GST 2202, GST 2208, COS 101, BIO 101, PHY 101/102, MTH 101/102, CHM 102,
  SSC 202/301, SLC 399, ENT 312) — usable offline straight after install.
- **Practice mode** — untimed, with instant feedback and explanations.
- **Exam mode** — timed mock CBT with result breakdown (pass mark 45%).
- **Gamification** — XP, coins, daily streaks, levels and badges; progress
  and best scores per course are stored locally on the device (Hive).
  No login: first launch asks only for a nickname.
- **Ads (AdMob)** — home banners, a cooldown-limited interstitial, and
  rewarded ads for hints. See the Privacy Policy for details.
- **Backup/restore** — export and restore your local progress with a code
  from Settings.

## Tech stack

Flutter (Dart), Provider, Hive (offline-first local storage), Firebase
Analytics, Google AdMob. Android is the primary target
(`compileSdk/targetSdk 36`); iOS project files are included.

## Build

```bash
flutter pub get
flutter build apk --release       # APK
flutter build appbundle --release # AAB for Google Play
```

Release signing resolves inputs from CI environment variables
(`KEYSTORE_PATH`, `KEY_ALIAS`, `KEY_PASSWORD`, `KEYSTORE_PASSWORD`) or a
local `android/key.properties` — see `android/app/build.gradle`.
Pushing to `main` runs `.github/workflows/build.yml`, which builds and
uploads the release APK and AAB.

## Repository layout

| Path | What it is |
|---|---|
| `lib/` | App source (screens, providers, services, config) |
| `assets/questions/` | Bundled per-course question JSON |
| `docs/privacy-policy.html` | Privacy policy (published via GitHub Pages) |
| `docs/play-listing.md` | Play Store listing / What's New / Data safety copy |
| `.github/workflows/build.yml` | CI: release APK + AAB builds |

## Privacy summary

No account, email or password. Nickname, a locally generated device ID,
and all progress/XP/streak data stay **on your device** (delete them anytime
via Settings → "Delete All Progress Data"). Firebase Analytics and AdMob
collect the device/advertising identifiers described in the
[Privacy Policy](https://cyberboyone.github.io/gst-cbt-app/privacy-policy.html).
