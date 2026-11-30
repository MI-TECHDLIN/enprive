# Enprive

**Understand what an app's privacy policy says, and compare it with what your phone shows, without handing over your app list.**

Privacy policies are long, full of legal words, and hard to read on a phone. Yet children use new learning apps, games, and classroom tools every week. Parents and teachers are often left guessing what an app asks to collect or share.

Enprive is a calm Android privacy companion built for **Google #BuildHybridAI 2026**. It reads a policy with you, highlights the exact sentences that matter, puts them beside the permissions Android reports on your phone, and tells you plainly what is still unknown. Deni, a friendly pebble-shaped helper, explains things in plain words.

<p align="center">
  <img src="docs/images/deni-mascot.webp" alt="Deni, Enprive's friendly teal pebble mascot, smiling with one arm held out to welcome you" width="200">
</p>

---

## Try it

The signed Android build of **Enprive 1.0.0** is ready to download from the [GitHub Releases page](https://github.com/MI-TECHDLIN/enprive/releases/tag/v1.0.0) ([download `enprive-1.0.0-release.apk`](https://github.com/MI-TECHDLIN/enprive/releases/download/v1.0.0/enprive-1.0.0-release.apk)).

- **Requirements:** Android 8.0 or newer. It has been tested on an Android 16 emulator and not yet on a physical phone.
- **What works in the downloaded APK:** Cloud checks are protected by Google Play Integrity, so they work only on a copy installed from Google Play. A sideloaded APK uses the on-device scanner and shows a clear message when cloud is unavailable. If you have a Gemini Nano phone and want to try on-device AI, see [`docs/gemini-nano-testing.md`](docs/gemini-nano-testing.md).
- **Verify the download (SHA-256):** `da374d847f38a00f7750e947f1257e56dbcfe258adbcf47b66a219eb31746517`

---

## See the app

Watch the 3 minute demo: https://youtu.be/znzfDOz9GXA

All screenshots come from the Android emulator (`Pixel_9`) using a made-up demo app (`SunnyMath`) and pasted synthetic policy text. No real app lists, personal data, or tokens are shown.

<table>
  <tr>
    <td align="center" width="50%"><img src="docs/images/enprive-home.webp" alt="Enprive home screen in the soft paper-white light theme, showing Deni the mascot, Check an app and Paste terms or URL buttons, Quick Settings Companion, and the bottom navigation bar" width="260"><br><b>1. Home (paper-white light theme)</b><br>Start an app or policy check on calm paper-white surfaces.</td>
    <td align="center" width="50%"><img src="docs/images/enprive-home-dark.webp" alt="Enprive home screen in dark mode, showing Deni the mascot, Check an app and Paste terms or URL buttons, Quick Settings Companion, and the bottom navigation bar on dark surfaces" width="260"><br><b>2. Home (dark mode)</b><br>The same home screen in low-glare dark mode.</td>
  </tr>
  <tr>
    <td align="center" width="50%"><img src="docs/images/enprive-consent.webp" alt="Consent sheet for SunnyMath listing what would be sent, showing one hidden email address replaced with an EMAIL tag, the exact text preview, and Review on this phone and Use cloud for this check buttons" width="260"><br><b>3. Check with consent sheet</b><br>See the exact text with personal details hidden, then stay offline or allow cloud for one check.</td>
    <td align="center" width="50%"><img src="docs/images/enprive-result.webp" alt="Review result for SunnyMath showing two verified findings across Third-Party Sharing and Location and Tracking, Ask Deni button, Deni's plain-language summary, and Listen and Expressive voice controls" width="260"><br><b>4. Review result</b><br>Findings grouped by topic with Deni's plain-language summary and listen-aloud options.</td>
  </tr>
  <tr>
    <td align="center" width="50%"><img src="docs/images/enprive-evidence.webp" alt="Finding inspection sheet for Tracks location in the background keeping three layers apart: Matched in policy with the highlighted exact quote, In plain language, and On this phone showing local Android permission state" width="260"><br><b>5. Evidence layers</b><br>Exact policy quote, plain-language explanation, and phone permissions stay clearly separate.</td>
    <td align="center" width="50%"><img src="docs/images/enprive-ask-maker.webp" alt="Ask the app maker sheet for SunnyMath showing a detected demo contact email, prefilled editable letter with verified policy quotes, a note that Enprive never sends messages for you, and Copy, Share, and Open in email app buttons" width="260"><br><b>6. Ask the app maker</b><br>Turns verified policy quotes into a polite draft you edit and send yourself.</td>
  </tr>
  <tr>
    <td align="center" width="50%"><img src="docs/images/enprive-change-alerts.webp" alt="What changed in SunnyMath sheet showing version 1.0 to 1.1 with newly requested Precise location, Approximate location, and Camera permissions, before and now states, plain explanations, and Mark as seen and Review this app buttons" width="260"><br><b>7. Something changed sheet</b><br>On-device before-and-now breakdown when a saved app asks for new permissions.</td>
    <td align="center" width="50%"><img src="docs/images/enprive-lesson.webp" alt="Learn lesson 1 showing the Watch and read cards: a Video card for a 73-second YouTube lesson and an Article card for a 4-minute Medium article, both noting that nothing loads until you tap, with a pinned Listen button at the bottom" width="260"><br><b>8. Learn: Watch and read</b><br>Offline lessons paired with optional YouTube video and Medium article cards.</td>
  </tr>
  <tr>
    <td align="center" width="50%"><img src="docs/images/enprive-settings-ai.webp" alt="Settings screen showing the On-device AI status row reading Not supported on this phone, using the offline scanner, plus Check readiness, explanation depth, Appearance switcher, and permission change alerts toggle" width="260"><br><b>9. Settings: On-device AI row</b><br>Reports honestly when a device uses the offline scanner instead of Gemini Nano.</td>
    <td align="center" width="50%"><img src="docs/images/enprive-ar-home.webp" alt="Enprive home screen in Arabic laid out right to left, showing Deni, Arabic check buttons, Quick Settings Companion card, and mirrored bottom navigation" width="260"><br><b>10. Arabic (right to left)</b><br>Right-to-left Arabic alongside 11 other languages built into the app.</td>
  </tr>
</table>

Want to watch the four short lesson videos or read the five companion articles? Jump to [Watch and read](#watch-and-read) below.

---

## Who it is for

- **Parents and guardians** checking an app before or after a child uses it at home.
- **Teachers and school staff** doing a quick first look at classroom and learning apps.
- **Children and young learners** exploring simple, offline privacy habits alongside an adult.

---

## How a check works

1. **Choose what to check.** Pick an installed app, paste policy text, enter a public policy link, import a PDF, TXT, or DOCX file, or share text, a link, or a file to Enprive from another Android app.
2. **Enprive reads it.** It first tries the AI that lives on your phone (Gemini Nano). If that is not available or the policy is too long, it asks you what to do.
3. **You decide.** The consent sheet shows the exact text that would leave your phone, with personal details such as emails and phone numbers already hidden. Choose **Review on this phone**, or **Use cloud for this check**. The choice covers one check only.
4. **Every quote is verified.** Enprive compares each quote word for word with the policy text. A quote that does not match is never shown as verified.
5. **You read the result.** Findings are grouped by topic, each with its source quote, a plain-language explanation from Deni, and what Android permissions show on your phone, kept clearly separate.
6. **You decide whether to keep it.** Nothing is saved until you tap **Save**. If you close an unsaved review, Enprive asks first.

Enprive keeps four kinds of information apart so you can always see where a statement came from: **Matched in policy** (exact quote), **Seen on this phone** (local Android permission state), **Deni's explanation** (plain-language interpretation), and **Not found in policy / Still unknown**.

---

## What Enprive does

- **Ask the app maker in one tap.** A confusing privacy policy should not leave you stuck with worry. After any check, or from a saved receipt, Enprive drafts a short, polite message to the company with clear questions and the exact lines from their own policy as proof. Your phone writes the draft offline first, can polish the wording on your phone or in the cloud only if you say yes, and lets you edit every word before you copy, share, or open it in your email app. Enprive never sends anything for you.
- **Check an installed app or any privacy policy** from paste, link, PDF, TXT, DOCX, or an Android share.
- **See policy text next to phone permissions.** Quotes from the policy sit beside the Android permissions the app requests, clearly separate from each other.
- **Link an app and a policy from either direction.** Enprive looks for name or App ID clues and warns you when a policy may belong to a different app. Text and web links never prove who owns a policy.
- **Ask Deni and listen aloud.** Read on screen, listen offline with your phone's voice, or choose an expressive cloud voice for a single check after giving consent.
- **Save receipts only when you choose.** Saved reviews live in a local SQLite database on your phone (`enprive_receipts.db`).
- **Something changed? Enprive tells you.** Apps change quietly with updates, and privacy problems usually arrive that way, not on install day. Once you save a check for an app on your phone, Enprive keeps watch about once a day and whenever you open it. If an update asks for something new like Location, Camera, or Microphone, you hear about it in plain words the day it appears, with a before and now view and one tap to check the app again. It all stays on your phone, with no account and nothing sent anywhere.
- **Learn offline with 11 illustrated lessons**: privacy policies, Android permissions, ads and third parties, reading Enprive's evidence, data collection, retention and deletion, unclear policies, safe-sharing habits for kids, children's accounts and privacy protections, location/camera/microphone defaults, and asking an app maker clear questions. Lessons 1 to 4 include optional **Watch and read** cards for companion videos and articles, and Learn home includes a **Behind the app** article card.
- **Quick Settings Companion.** Add the **Enprive Check** tile to Android Quick Settings to check the app on screen when a permission prompt appears.

---

## Watch and read

Short videos and plain-language articles on how privacy policies and phone permissions work for families and classrooms. These videos and articles also appear inside the app's Learn section as optional "Watch and read" and "Behind the app" cards (nothing loads until you tap).

### Videos

- Watch the 3 minute demo: https://youtu.be/znzfDOz9GXA
- [Lesson 1: What a privacy policy is](https://youtu.be/IRBUYB0n4-w)
- [Lesson 2: Android permissions explained](https://www.youtube.com/watch?v=M_fX4B4PPks)
- [Lesson 3: Who else gets your child's app data](https://youtu.be/yl2288TkOLE)
- [Lesson 4: How to read Enprive's four layers of evidence](https://www.youtube.com/watch?v=bisugChbCbM)

### Articles

- [What a privacy policy is and what it cannot prove](https://medium.com/@ezechukwumiracle52/what-a-privacy-policy-is-and-what-it-cannot-prove-143e055bad27)
- [Android permissions explained for parents and teachers](https://medium.com/@ezechukwumiracle52/android-permissions-explained-for-parents-and-teachers-29296eac7b23)
- [Who else gets data: ads, analytics and outside companies](https://medium.com/@ezechukwumiracle52/who-else-gets-data-ads-analytics-and-outside-companies-42d76ca1fe9c)
- [How to read Enprive's evidence](https://medium.com/@ezechukwumiracle52/how-to-read-enprives-evidence-ba167d9a5765)
- [Why I built Enprive](https://medium.com/@ezechukwumiracle52/why-i-built-enprive-e94d76ef3640)

---

## Our privacy promises

- **Your phone first.** App lists, permission snapshots, document parsing, and saved receipts stay on your phone.
- **Consent for every cloud check.** Nothing goes to the cloud without your explicit yes, one check at a time, with no automatic retries.
- **Personal details hidden.** Emails, phone numbers, addresses, names, IDs, and IP addresses are replaced with placeholders on your phone before any cloud request.
- **Your app list never leaves.** Installed apps and phone permissions are never sent to the cloud.
- **Saved only when you tap Save.** Drafts stay temporary.
- **No ads, no data brokers, no selling your review activity.**

## What Enprive will never do

- **Never calls an app "safe", "approved", or "compliant".** When nothing concerning appears, Enprive says: *"No concern identified in the reviewed evidence. This is not a safety certification."*
- **Never claims a phone permission proves data use.** An allowed permission shows what an app can access, not what it collects or sends.
- **Never gives legal advice** or checks school compliance.

## Honest limits today

- **Cloud checks depend on quota.** Cloud summaries and expressive voice run on a free tier. When the service is busy, Enprive falls back honestly to the offline scan and your phone's own voice.
- **On-device AI depends on your phone.** On phones that support Gemini Nano, such as Pixel 10 and Galaxy S25 and newer, Enprive uses on device AI. On other phones it uses the offline scanner, or a cloud check only with your yes.
- **Translations are AI-drafted.** All 12 languages are complete, and Settings shows a notice while native speakers review them.
- **Real-phone accessibility checks are pending** (TalkBack, Switch Access).

---

## Languages

English, Arabic (right to left), Spanish, French, Hindi, German, Italian, Portuguese, Russian, Japanese, Korean, and Simplified Chinese: **12 languages** in total. The wording rules are in [`docs/l10n_glossary.md`](docs/l10n_glossary.md).

---

## How it is built (architecture)

In plain words: a Flutter app draws every screen. Two coordinators do the thinking. The **intake coordinator** gets the policy text in and checks it. The **review coordinator** analyses it, asks for consent, and checks the evidence. A small Kotlin layer talks to Android for things Flutter cannot do alone, such as receiving shared files, reading DOCX files, listing app permissions, and calling Firebase AI.

```mermaid
flowchart TD
    UI["Flutter UI<br/>screens, widgets, Deni, Learn"]
    Intake["PolicyIntakeCoordinator<br/>get text in and validate it"]
    Review["ReviewCoordinator<br/>analysis, consent, evidence"]
    Bridge["Kotlin native bridge<br/>MainActivity and helpers"]
    Share["Android share and<br/>process-text intents"]
    Docx["DocumentTextExtractor<br/>DOCX and PDF text"]
    Nano["Gemini Nano<br/>on device, tried first"]
    Consent{"Cloud consent sheet<br/>one check at a time"}
    Redact["PiiRedactor<br/>hide personal details"]
    Cloud["Firebase AI Logic<br/>with App Check"]
    Scan["DeterministicClauseScanner<br/>offline fallback"]
    Validate["EvidenceValidator<br/>every quote checked"]
    Receipts[("ReceiptRepository<br/>SQLite, only on Save")]
    Learn["Learn lessons registry<br/>buildLearnLessons"]
    L10n["Localization<br/>12 ARB files"]

    UI --> Intake
    Share --> Bridge
    Bridge --> Docx
    Intake <--> Bridge
    Intake --> Review
    Review --> Nano
    Nano -- "not available" --> Consent
    Consent -- "stay on phone" --> Scan
    Consent -- "use cloud" --> Redact
    Redact --> Cloud
    Nano --> Validate
    Cloud --> Validate
    Scan --> Validate
    Validate --> UI
    UI -- "tap Save" --> Receipts
    UI --- Learn
    UI --- L10n
    Review <--> Bridge
```

| Piece | What it does | Where it lives |
| --- | --- | --- |
| Flutter UI layer | All screens and widgets, light and dark themes, Deni's poses | [`lib/screens/`](lib/screens), [`lib/widgets/`](lib/widgets) |
| Intake coordinator | Brings policy text in from paste, link, PDF, TXT, DOCX, or share, and validates it | [`policy_intake_coordinator.dart`](lib/services/intake/policy_intake_coordinator.dart), [`policy_url_retriever.dart`](lib/services/network/policy_url_retriever.dart) |
| Review coordinator | Runs the analysis, handles consent, and sends results through evidence validation | [`review_coordinator.dart`](lib/domain/review/review_coordinator.dart) |
| Local-first hybrid AI | Gemini Nano on the phone first, then your choice: offline scan or a consented cloud check | [`HybridAiPolicy.kt`](android/app/src/main/kotlin/com/example/enprive/HybridAiPolicy.kt), [`hybrid_ai_bridge.dart`](lib/services/platform/hybrid_ai_bridge.dart) |
| Cloud path | Firebase AI Logic protected by App Check limited-use tokens, after local redaction | [`MainActivity.kt`](android/app/src/main/kotlin/com/example/enprive/MainActivity.kt), [`EnpriveApplication.kt`](android/app/src/main/kotlin/com/example/enprive/EnpriveApplication.kt), [`pii_redactor.dart`](lib/domain/privacy/pii_redactor.dart) |
| Offline fallback | Deterministic clause scanner, no AI and no network | [`deterministic_clause_scanner.dart`](lib/domain/review/deterministic_clause_scanner.dart) |
| Evidence validation | Rejects any quote that is not in the captured policy text | [`evidence_validator.dart`](lib/domain/evidence/evidence_validator.dart) |
| Receipts | Local SQLite storage, written only when you tap Save | [`receipt_repository.dart`](lib/services/storage/receipt_repository.dart) |
| Kotlin native bridge | Android share and process-text intents, DOCX extraction, permission inspection | [`IncomingShareRouter.kt`](android/app/src/main/kotlin/com/example/enprive/IncomingShareRouter.kt), [`DocumentTextExtractor.kt`](android/app/src/main/kotlin/com/example/enprive/DocumentTextExtractor.kt), [`AppPackageInspector.kt`](android/app/src/main/kotlin/com/example/enprive/AppPackageInspector.kt) |
| Learn lessons registry | Builds the 11 offline lessons and optional Watch and read cards from localized text | [`learn_lesson.dart`](lib/domain/learn/learn_lesson.dart) |
| Localization | One ARB file per language, generated Flutter localizations | [`lib/l10n/`](lib/l10n) |

Enprive also calculates a document fingerprint (FNV-1a 64-bit and SHA-256, visible under **Advanced details**) from the exact text it checked. If even one letter of the policy changes later, the fingerprint changes too.

---

## Where things stand

Enprive is currently **paused for physical-device testing** on a signed release build.

| Area | Current status |
| --- | --- |
| Core app, intake, two-way linking, Deni, 11 Learn lessons (with Watch and read cards), Ask the app maker, Something changed alerts, Quick Settings Companion, SQLite receipts | Built and merged on `main`; checked by automated suites (`flutter test` 517 tests, Kotlin JVM tests, `flutter analyze` 0 issues) and live walkthroughs on the Android 16 emulator (`Pixel_9` AVD). |
| Firebase App Check | Enforcement is **on** for Firebase AI Logic (replay protection is off). In the last 7 days, 30 of 35 requests (86%) were verified. The rest came from debug and test runs before their tokens were registered, and were rejected. Production Play Integrity on a signed release build on a physical device is still to be verified. See the [screenshot below](#firebase-app-check-in-the-console). |
| On-device AI | On phones that support Gemini Nano, such as Pixel 10 and Galaxy S25 and newer, Enprive uses on device AI. On other phones it uses the offline scanner, or a cloud check only with your yes. Settings shows this status honestly via the **On-device AI** row. |
| Cloud summary and expressive voice | Consent gating, local redaction, single-attempt enforcement, and offline fallback are verified. Free-tier capacity limits sometimes force the fallback. |
| Accessibility on a real phone | Pending (TalkBack, Switch Access, audio playback). |
| Translations | All 12 languages complete (895 keys each), AI-drafted, native-speaker review pending for the 11 translations. |

### Firebase App Check in the console

<p align="center">
  <img src="docs/images/enprive-app-check-metrics.png" alt="Firebase console for Firebase AI Logic showing App Check Basic enforced and Replay off, with request metrics for the last 7 days: 86 percent verified (30 of 35), 0 outdated client, 6 percent unknown origin (2 of 35), 9 percent invalid (3 of 35)" width="640">
</p>

Firebase console, last 7 days: App Check is enforced for Firebase AI Logic, and 30 of 35 requests were verified.

---

## After the hackathon

All hackathon features are merged on `main`, and the next goal is to bring Enprive to families and teachers on Google Play calmly and honestly, without rushing past real-device checks or promising release dates before the work is done.

### Launch on Google Play

Before Enprive goes live on Google Play, these steps still need to be completed and verified:

1. **Play App Bundle and Firebase fingerprints.** A signed release APK is already published on the [GitHub Releases page](https://github.com/MI-TECHDLIN/enprive/releases/tag/v1.0.0), and `android/app/build.gradle.kts` is wired to read release signing credentials from `android/key.properties` or `ENPRIVE_RELEASE_*` environment variables. For Google Play, the next steps are producing a signed release App Bundle and registering the release and Play App Signing SHA-256 certificate fingerprints in Firebase.
2. **Play Integrity for App Check on the release build.** Release and debug App Check installers are already separated in source sets: the debug provider stays strictly in `android/app/src/debug/` for debug builds only, while `android/app/src/release/` wires Play Integrity with no debug provider bundled. Next is linking Google Play Console to Firebase App Check and verifying live Play Integrity tokens on a signed release build running on real hardware.
3. **Play Console listing, Data safety form, and public privacy policy.** Write the plain-language Google Play store listing, complete the Play Console Data safety declaration accurately (reflecting local-only app inspection and optional per-check consented cloud summaries), and publish a public privacy policy page for Enprive itself.
4. **Staged rollout: internal testing, then closed testing, then production.** Ship first to an internal testing track to verify signing, installation, updates, and Play Integrity; then open a closed testing track with invited parents and teachers to catch rough edges on real phones before promoting to production.
5. **Real-phone checks (Gemini Nano and TalkBack).** Run the first physical-device Gemini Nano walkthrough on a supported phone (such as Pixel 10 or Galaxy S25+) following [`docs/gemini-nano-testing.md`](docs/gemini-nano-testing.md), and complete a full hands-on TalkBack and Switch Access accessibility pass along with real-device audio playback checks.
6. **Human review of the 11 translations.** All 11 non-English translations (Arabic, Spanish, French, Hindi, German, Italian, Portuguese, Russian, Japanese, Korean, and Simplified Chinese, 895 keys each) are AI-drafted today. Native speakers need to review the wording for tone, clarity, and privacy calibration before removing the draft notice in Settings.
7. **Reliable cloud AI capacity.** Move optional cloud summaries and expressive voice off free-tier limits by enabling production quota or billing with a budget alert in place, while keeping the offline scanner and phone voice as honest fallbacks.
8. **Education validation sprint.** Work directly with schools, teachers, and parents to test how Enprive fits real classroom and family app choices before building larger institutional workflows.

### Planned features (not built)

These three ideas are **planned, not built**:

1. **Shareable family or class report.** A one page, plain language summary a teacher can send to parents or a school, building on receipts and export.
2. **Shared library of popular kids' apps.** Ready made checks of well known apps so parents get instant answers. This would be the first feature to need optional sign in and cloud storage, so it needs careful privacy rules and moderation.
3. **"What actually leaves the phone."** Watching an app's live network traffic to fill the "still unknown" evidence layer. This is a research project.

---

## Run and test it

### Requirements

- Flutter SDK supporting Dart `^3.13.7` (see [`pubspec.yaml`](pubspec.yaml))
- Android SDK with `minSdk = 26` and JDK 17 (see [`android/app/build.gradle.kts`](android/app/build.gradle.kts))
- An Android phone (Android 8.0+) or an Android emulator

The Android application ID is `com.mitechdlin.enprive` (Kotlin package namespace `com.example.enprive`).

### Build, run, and test

```bash
# Install Dart and Flutter packages
flutter pub get

# Static analysis (expected: 0 issues)
flutter analyze

# Full Dart and Flutter unit and widget test suite
flutter test

# Native Android Kotlin JVM unit tests
( cd android && ./gradlew :app:testDebugUnitTest --console=plain )

# Run a debug build on a connected Android device or emulator
flutter run

# Build an arm64 debug APK
flutter build apk --debug --target-platform android-arm64
```

For real-phone Gemini Nano testing steps, supported device lists, Logcat tags, and a pass/fail checklist, see [`docs/gemini-nano-testing.md`](docs/gemini-nano-testing.md).

### Signing and secrets

Release signing keys (`android/key.properties`), private keystores, and Firebase App Check debug tokens are never committed to this repository. Without local signing credentials provided via `android/key.properties` or `ENPRIVE_RELEASE_*` environment variables, `flutter build apk --release` produces an unsigned artifact. If you want to test cloud calls on your own debug device against Firebase App Check, register your device's debug token locally in your Firebase Console rather than committing any token to the repo.

---

## For hackathon judges (#BuildHybridAI 2026)

Watch the 3 minute demo: https://youtu.be/znzfDOz9GXA

To try it in two minutes, tap **Paste terms or URL** on the Check tab and paste this made-up example policy:

> We may share device information, such as your device model, advertising ID, and how you use the app, with advertising partners so they can show you ads. We also use analytics providers to measure how the app is used. We keep this information for as long as your account is active. To ask about your data, write to privacy@example.com.

Then choose **Review on this phone**. Enprive hides the email address first, flags the advertising sharing sentence as a finding, and shows the exact quote. App Check status is in the [console screenshot above](#firebase-app-check-in-the-console).

A quick map of where the hybrid AI and privacy-boundary mechanics live in the codebase:

| Capability | Where to look |
| --- | --- |
| On-device Gemini Nano 4 (`ONLY_ON_DEVICE`, `OnDeviceModelOption.PREVIEW`) & hybrid routing | [`MainActivity.kt`](android/app/src/main/kotlin/com/example/enprive/MainActivity.kt), [`HybridAiPolicy.kt`](android/app/src/main/kotlin/com/example/enprive/HybridAiPolicy.kt) |
| Consented cloud analysis (`gemini-3.8-flash`), per-check consent UI & local PII redaction | [`review_coordinator.dart`](lib/domain/review/review_coordinator.dart), [`pii_redactor.dart`](lib/domain/privacy/pii_redactor.dart), [`cloud_consent_sheet.dart`](lib/widgets/cloud_consent_sheet.dart) |
| Expressive Gemini TTS (`gemini-3.8-flash-tts`, voice `Puck`) + offline Android TTS fallback | [`DeniVoicePlayer.kt`](android/app/src/main/kotlin/com/example/enprive/DeniVoicePlayer.kt), [`DeniVoicePolicy.kt`](android/app/src/main/kotlin/com/example/enprive/DeniVoicePolicy.kt), [`deni_voice_summary.dart`](lib/domain/voice/deni_voice_summary.dart) |
| Firebase App Check (`useLimitedUseAppCheckTokens = true`, debug vs Play Integrity isolation) | [`EnpriveApplication.kt`](android/app/src/main/kotlin/com/example/enprive/EnpriveApplication.kt), [debug installer](android/app/src/debug/kotlin/com/example/enprive/AppCheckProviderInstaller.kt), [release installer](android/app/src/release/kotlin/com/example/enprive/AppCheckProviderInstaller.kt) |
| Deterministic quote validation, policy sufficiency & offline clause scanner | [`evidence_validator.dart`](lib/domain/evidence/evidence_validator.dart), [`policy_sufficiency.dart`](lib/domain/review/policy_sufficiency.dart), [`deterministic_clause_scanner.dart`](lib/domain/review/deterministic_clause_scanner.dart) |
| Local-only Android permission inspection & comparison | [`AppPackageInspector.kt`](android/app/src/main/kotlin/com/example/enprive/AppPackageInspector.kt), [`permission_comparator.dart`](lib/domain/permissions/permission_comparator.dart) |
| Explicit local SQLite receipt storage | [`receipt_repository.dart`](lib/services/storage/receipt_repository.dart) |
| Full engineering history & pause checkpoint | [`journal.md`](journal.md) |

---

## What this README does not promise

Enprive is an informational privacy reading companion, **not** legal advice, **not** a school compliance certification tool, and **not** a network traffic monitor. Reading a policy and checking Android permissions cannot prove what an app's servers do in the background. Any item marked pending in **Where things stand** or listed under **After the hackathon** (including physical-device Gemini Nano, Play Integrity on a signed release build, and Google Play launch steps) is not yet complete.

---

## Feedback and contributing

Bug reports, plain-language suggestions, and native-speaker translation reviews are very welcome. Please open an issue or pull request against `main`, and read [`AGENTS.md`](AGENTS.md) and [`journal.md`](journal.md) to match the project's privacy guardrails and engineering log conventions.

---

## License

Enprive is released under the **MIT License**. See [`LICENSE`](LICENSE) for the full license text and [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) for bundled font and open-source library attributions.
