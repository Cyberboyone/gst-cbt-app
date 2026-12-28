# Play Store listing copy — FUK CBT APP

Copy-paste source for the Google Play Console listing. Keep this file in sync
with the app: **every claim here must be true of the submitted build**
(Play's Deceptive Behavior policy requires the listing, screenshots and
"What's new" notes to match the actual app, especially after a redesign).

## Title (30 chars max)

```
FUK CBT App
```

## Short description (80 chars max)

```
Practice GST courses offline: timed CBT exams, XP, streaks and badges.
```

## Full description

```
FUK CBT APP is a computer-based test (CBT) practice app built for Nigerian
university students preparing for General Studies (GST) and related courses.

Practice offline, anytime — question banks are bundled with the app, so most
features work with no internet connection. No account or sign-in is needed:
pick a nickname and start practising.

COURSES (16)
• GST 102 – Nigerian Peoples & Culture
• GST 111 – Use of English
• GST 301, GST 2202, GST 2208
• COS 101 – Intro to Computer Science
• BIO 101 – General Biology
• PHY 101 – General Physics I, PHY 102 – Electromagnetism
• MTH 101 – Mathematics I, MTH 102 – Mathematics II
• CHM 102 – Introductory Organic Chemistry
• SSC 202, SSC 301, SLC 399
• ENT 312

PRACTICE MODE
Untimed practice with instant feedback and an explanation for every answer,
so you can learn from each question. Hints are available in practice mode.

EXAM MODE
Timed mock exams that simulate real CBT conditions, with a score breakdown
and a result screen when you submit. Passing score is 45%.

TRACK YOUR PROGRESS
Earn XP and coins for correct answers, keep a daily study streak, unlock
badges and levels, and see your best scores and accuracy for every course.
Your progress is saved on your device — no account needed.

## Good to know
• Works offline for practice and exams (question content is in the app).
• Supported by ads, including rewarded hints you choose to watch.
• Your nickname, scores and progress stay on your device (see the Privacy
  Policy in the app's About screen).
```

## "What's new" for the 1.0.5 resubmission (500 chars max)

```
We've redesigned FUK CBT APP! This update brings a refreshed new look and
experience for GST CBT practice and timed mock exams across 16 courses.
Also in this version: third-party Siyayya.com branding has been removed,
and a Privacy Policy link has been added to the About screen.
```

> If the last *published* Play version is much older than 1.0.4, expand this
> to describe the redesign itself (new interface, practice/exam modes,
> XP/streaks/badges, personal best-scores screen). Do not claim features
> that are not in this build (there is no online/national leaderboard and
> no account system).

## Screenshots — resubmission checklist

- [ ] **Retake every screenshot from the 1.0.5 build.** Screenshots from the
      previous design are the usual trigger for a "redesigned app" rejection.
- [ ] Show real screens only: onboarding (nickname), home, a course in
      practice mode, exam mode with timer, result screen, progress/badges.
- [ ] Feature graphic and icon must match the current build
      (`assets/icon.png`); do not reuse old branding.
- [ ] Phone screenshots: at least 2, none with placeholder/lorem text.

## Data safety (Play Console form) — facts to declare

SDKs in the build: Firebase Analytics (`firebase_analytics`), Google AdMob
(`google_mobile_ads`). The app itself has no login and stores nickname,
a locally generated device UUID, XP/coins/streaks/progress **on-device only**.

| Data type | Collected by SDK | Shared for | Encrypted in transit |
|---|---|---|---|
| Device or other IDs (advertising ID / Firebase app-instance ID) | Yes — AdMob, Firebase Analytics | Analytics, advertising | Yes (by Google SDKs) |
| App activity / diagnostics | Yes — Firebase Analytics, AdMob | Analytics, ads measurement | Yes (by Google SDKs) |
| App info and performance (crash/diagnostic data) | Possibly — Google SDKs | Analytics, diagnostics | Yes (by Google SDKs) |

- Data is **not sold**. Optional/personalised ads follow Google's ad policies.
- Deletion: in-app Settings → "Delete All Progress Data", or clearing app
  data / uninstalling. State this in the form's deletion answer.
- Privacy policy URL (publish first, see README): 
  `https://cyberboyone.github.io/gst-cbt-app/privacy-policy.html`

## Reviewer notes (paste into "Release notes"/test instructions)

```
No account or login is required. On first launch enter any nickname to
continue. Question banks are bundled in the app, so practice and exam modes
work offline. Ads: banners on Home, an interstitial on app open/exam
completion (cooldown-limited), and rewarded ads only when the user chooses
a hint. Privacy Policy: About screen → Privacy Policy.
Support & feedback phone (About screen): +234 814 545 5720.
```

## Resubmission checklist (Play Console)

1. Merge the policy-fix PR to `main` and enable GitHub Pages
   (the CI workflow rebuilds APK/AAB on push to `main`).
2. Wait until the privacy policy URL loads, then paste it into
   App content → Privacy policy.
3. Update title/short/full description from this file; upload fresh
   screenshots + feature graphic from the 1.0.5 build.
4. Paste the "What's new" text above on the release.
5. Confirm the Data safety answers match the table above.
6. Submit a **new** build (1.0.5+7 or higher) — do not resubmit the exact
   rejected bundle unchanged.
7. In the appeal/resubmission message, name the policy cited in the
   rejection email and state exactly what changed (new screenshots,
   updated listing, What's New, privacy policy URL, new versionCode).
