# Enprive Engineering Journal (`journal.md`)

> **PRIMARY OPERATIONAL PROTOCOL (MANDATORY)**
> 1. **Before Every Iteration**: Every agent, subagent, or collaborator **MUST** read `journal.md` first to understand the current state, active branch, architectural invariants, past challenges, and next queued milestone.
> 2. **After Every Iteration**: Before closing a task, switching models, or opening a PR, **MUST** append or update the entry in `journal.md` with:
>    - **Date & Iteration ID**
>    - **Branch & Commit(s)**
>    - **Model(s) Used**
>    - **What Was Built / Changed**
>    - **Challenges & Root-Cause Fixes**
>    - **Verification Results (`flutter analyze`, `flutter test`, Gradle)**
>    - **Next Immediate Action & Recommended Model**

---

## Iteration 75: Link the 3 minute hackathon demo video (https://youtu.be/znzfDOz9GXA) in README (2026-11-30)

## Iteration 74: Devpost Gallery Images in docs/images/devpost (2026-11-30)

- **Date**: 2026-11-30
- **Branch / Commits**: `fm/enprive-devpost-gallery` (based on `main` `04d9e1e`)
- **Models Used**: Claude Opus 5.5
- **What Was Built / Changed** (docs only; no app code modified):
  - Added the nine finished Devpost gallery images (1500x1000 PNG, demo data only) as `docs/images/devpost/01-home.png`, `02-consent.png`, `03-result.png`, `04-quote.png`, `05-ask-maker.png`, `06-alerts.png`, `07-learn.png`, `08-phone-first-ai.png` and `09-languages.png`, so the #BuildHybridAI 2026 submission gallery is versioned with the project.
- **Challenges & Root-Cause Fixes**: None.
- **Verification**:
  - Checked all nine files are 1500x1000 PNGs and spot checked them visually for demo data only (SunnyMath demo app, `privacy@sunnymath-demo.org`).
  - Verified zero em dashes (`\u2014`) and zero en dashes (`\u2013`) in this `journal.md` entry.
  - Docs only; no Dart, Kotlin, or Gradle files modified.
- **Next Immediate Action**: Merge the ready PR once checks are green.
- **Recommended Model for Next Turn**: Claude Opus 5.5

---

## Iteration 73: Link v1.0.0 Signed Release APK in README (2026-11-30)

- **Date**: 2026-11-30
- **Branch / Commits**: `fm/enprive-readme-release` (based on `main` `f0ee959`)
- **Models Used**: Gemini 4 Neon
- **What Was Built / Changed** (docs only; no app code modified):
  - Added a `## Try it` section near the top of `README.md` linking to the published `v1.0.0` GitHub Release page (`https://github.com/MI-TECHDLIN/enprive/releases/tag/v1.0.0`) and direct signed APK download (`https://github.com/MI-TECHDLIN/enprive/releases/download/v1.0.0/enprive-1.0.0-release.apk`).
  - Noted Android 8.0+ support, honest emulator-only testing status (Android 16 emulator, not yet tested on a physical phone), Play Integrity cloud limitation on sideloaded APKs (falls back to the on-device scanner with a clear message), link to `docs/gemini-nano-testing.md`, and the APK SHA-256 checksum (`da374d847f38a00f7750e947f1257e56dbcfe258adbcf47b66a219eb31746517`).
  - Updated item 1 under `### Launch on Google Play` in `README.md` so it accurately reflects that a signed release APK is already published on GitHub while a Play App Bundle and Play Console listing remain to be done.
- **Challenges & Root-Cause Fixes**: None.
- **Verification**:
  - Verified both the release page URL and direct APK download URL resolve with HTTP 200 via `curl -sIL`.
  - Verified zero em dashes (`\u2014`) and zero en dashes (`\u2013`) in `README.md` and this `journal.md` entry.
  - Docs only; no Dart, Kotlin, or Gradle files modified.
- **Next Immediate Action**: Push `fm/enprive-readme-release` and open a ready-for-review PR against `main`.
- **Recommended Model for Next Turn**: Claude Opus 5.5

---

## Iteration 72: Signed Release APK Verification, Emulator Smoke Test & Draft GitHub Release (2026-11-30)

- **Date**: 2026-11-30
- **Branch / Commits**: `fm/enprive-release-apk` (APK built from `main` `b307575`; `main` then advanced to `631ab05` with docs only, so the APK matches `631ab05`)
- **Models Used**: Claude Opus 5.5
- **What Was Built / Changed** (journal only; no app code modified):
  - Built the signed universal release APK (`flutter build apk --release`, R8 minify + resource shrink) using the `ENPRIVE_RELEASE_*` signing environment read by `android/app/build.gradle.kts`.
  - Verified the artifact: v2 signature with the release certificate (SHA-256 `8a7819e0a79b74fa338e8abcd9b9828ecb5c4f1b0ca94836a49e827e27508f21`), `com.mitechdlin.enprive` 1.0.0 (1), minSdk 26, targetSdk 36, APK SHA-256 `da374d847f38a00f7750e947f1257e56dbcfe258adbcf47b66a219eb31746517`, no `DebugAppCheckProviderFactory` or `com.google.firebase.appcheck.debug` classes, release installer assigns `PlayIntegrityAppCheckProvider`, not debuggable, no cleartext or network security config, only the normal public Firebase config.
  - Created a DRAFT GitHub release `Enprive 1.0.0 (hackathon build)` (tag `v1.0.0-hackathon` on publish, target `631ab05`) with the APK and its SHA-256 file.
- **Verification** (emulator only, `Pixel_9`, API 36, sideloaded release build):
  - PASS: cold start (2.8 s), onboarding, pasted synthetic policy with `[EMAIL]` redaction on the consent sheet, offline scanner with network disabled, Ask the app maker draft, Learn Lesson 1 video (YouTube) and article (Medium) cards, Settings On-device AI row (not supported), Arabic RTL and back.
  - Cloud path: Play Integrity token is rejected for a non Play install (`ServerException`), and the app falls back to the on-device result with the "The cloud check could not finish" banner and a retry action; no crash.
- **Challenges & Root-Cause Fixes**:
  - `adb shell input text` dropped characters after roughly 200 characters on a single call; appending the remainder in short chunks restored the full synthetic policy (same root cause noted in Iteration 71).
- **Follow-ups (not blocking)**: cloud fallback banner is below the fold on the result screen; Lesson 1 video thumbnail has the play button over its baked in title and still shows "Lesson 1 of 8"; onboarding screen 1 shows a back arrow.
- **Next Immediate Action**: Owner reviews and publishes the draft release; Play Console internal testing track to exercise Play Integrity and the cloud path end to end.
- **Recommended Model for Next Turn**: Claude Opus 5.5

---

## Iteration 71: README In-App Visual Tour & Post-Hackathon Google Play Launch Plan (2026-11-30)

- **Date**: 2026-11-30
- **Branch / Commits**: `fm/enprive-readme-tour` (based on `main` `b307575`)
- **Models Used**: Gemini 4 Neon
- **Skills & References Used**: `README.md`, `docs/gemini-nano-testing.md`, `docs/l10n_glossary.md`, `android/app/build.gradle.kts`, `android/app/src/{debug,release}/kotlin/com/example/enprive/AppCheckProviderInstaller.kt`
- **What Was Built / Changed** (docs and images only; no app code modified):
  - **Fresh Real-App Screenshots (`docs/images/`)**:
    - Built the final arm64 debug APK from `origin/main` (`b307575`) and ran it on `emulator-5554` (`Pixel_9`, API 36) using only synthetic demo data (a minimal two-version synthetic demo APK `SunnyMath` / `com.demo.sunnymath` v1.0 -> v1.1 and pasted synthetic policy text with `privacy@sunnymath-demo.org`; zero real app lists, personal data, or tokens).
    - Replaced stale screenshots (including green-bordered Nov 26 captures and the old Lesson 1 of 8 screen) and added new captures (`enprive-home-dark.webp`, `enprive-settings-ai.webp`), while reusing still-accurate assets (`enprive-ar-home.webp`, `deni-mascot.webp`, `enprive-app-check-metrics.png`).
    - Visually inspected every raw PNG and every final optimized WebP before committing: `enprive-home.webp` (33.8 KB), `enprive-home-dark.webp` (33.5 KB), `enprive-consent.webp` (42.2 KB), `enprive-result.webp` (41.4 KB), `enprive-evidence.webp` (50.7 KB), `enprive-ask-maker.webp` (44.2 KB), `enprive-change-alerts.webp` (46.1 KB, live v1.0 to v1.1 `What changed` sheet), `enprive-lesson.webp` (44.7 KB, Lesson 1 with Watch and read YouTube + Medium cards), and `enprive-settings-ai.webp` (35.9 KB, honest emulator On-device AI status row). Total top-level `docs/images/` size is 594.9 KB (well under 300 KB per image and 4 MB total).
  - **README In-App Tour (`README.md`)**:
    - Replaced `## See it` with `## See the app`, presenting a balanced 2x5 table (starting with paper-white light theme directly beside dark mode, followed by consent sheet, review result, evidence layers, Ask the app maker, Something changed sheet, Learn Watch and read cards, Settings On-device AI status row, and Arabic RTL) with descriptive alt text and one-line captions.
    - Kept `## Watch and read` (4 videos and 5 Medium articles) intact, added a direct pointer to it from `## See the app`, and added `<!-- Demo video: coming soon -->` solely as an HTML placeholder comment.
    - Synced factual counts in `README.md` with current `main` (11 Learn lessons, 517 Flutter tests, 895 localization keys across 12 languages) and removed duplicated inline screenshots from `## What Enprive does`.
  - **Post-Hackathon Google Play Launch Plan (`README.md`)**:
    - Expanded `## After the hackathon` in plain language with no promised dates, adding `### Launch on Google Play` covering signed release build + Firebase SHA-256 fingerprint registration, release-only Play Integrity App Check verification (keeping the debug provider restricted to debug builds), Play Console listing + Data safety form + public privacy policy page, internal -> closed -> production testing rollout, real-phone Gemini Nano (`docs/gemini-nano-testing.md`) and TalkBack passes, human review of the 11 non-English translations, production cloud AI quota/billing with budget alert, and the education validation sprint with schools and teachers.
    - Preserved the three future feature ideas under `### Planned features (not built)` clearly marked **planned, not built**, and removed the outdated dated `## Roadmap` block.
- **Challenges & Root-Cause Fixes**:
  - *Challenge 1*: First `adb shell input text` call dropped trailing characters of a long single-string policy paste, omitting the email address and later clauses.
  - *Fix*: Split the synthetic policy input into five short chunks so every clause and `privacy@sunnymath-demo.org` pasted verbatim, producing the `[EMAIL]` redaction preview on the consent sheet and auto-detected email on `Ask the app maker`.
  - *Challenge 2*: Building a minimal synthetic `SunnyMath` demo APK with `aapt2` without `classes.dex` initially failed Android package install (`INSTALL_FAILED_INVALID_APK: code is missing`).
  - *Fix*: Added `android:hasCode="false"` to the synthetic manifest, signed both v1.0 and v1.1 with an ephemeral demo keystore under `/Users/mi-tech/firstmate/data/enprive-readme-tour/`, verified live v1.0 -> v1.1 detection in Enprive's `What changed` sheet, then uninstalled the demo APK and shut down `emulator-5554`.
- **Verification**:
  - Docs and image assets only (zero Dart, Kotlin, or Gradle changes; `flutter build apk --debug --target-platform android-arm64` succeeded cleanly before capture).
  - Verified zero em dashes (`\u2014`) and zero en dashes (`\u2013`) in `README.md` and the Iteration 71 `journal.md` entry.
  - Verified every relative markdown link and image path in `README.md` resolves cleanly to an existing file or heading anchor, every image in `docs/images/` is under 300 KB, total tour image footprint is under 4 MB, and no secrets, real app lists, or personal data appear in any file or screenshot.
- **Next Immediate Action**: Push `fm/enprive-readme-tour` and open a ready-for-review PR against `main`.
- **Recommended Model for Next Turn**: Gemini 4 Argon

---

## Iteration 70: Shared M3 Expressive Learn Resource Cards for Medium Articles & Videos (2026-11-29)

- **Date**: 2026-11-29
- **Branch / Commits**: `fm/enprive-article-cards` (merged with `origin/main` `8fcda3c`)
- **Models Used**: Gemini 4 Neon
- **Skills & References Used**: `.agents/skills/flutter-apply-architecture-best-practices/SKILL.md`, `.agents/skills/mobile-app-ui-design/SKILL.md`, `docs/l10n_glossary.md`
- **What Was Built / Changed**:
  - **Shared M3 Expressive Learn Resource Card Family (`lib/widgets/learn/learn_resource_card.dart`, refactored `lib/widgets/learn/learn_video_card.dart`)**:
    - Built `LearnResourceCard` on top of `EnpriveMaterialCardSurface` (`EnpriveCardVariant.outlined`, `EnpriveRadii.card` 20dp corners, `M3ECard` focus ring, hover/press corner morph, quiet under reduced motion, paper-white + hairline outline in light, tonal surface in dark).
    - Delivered two coordinated variants sharing one editorial family:
      - **Video** (`LearnVideoCard`): bundled 16:9 preview image with centered circular teal play medallion, `Video` tonal pill + short duration chip, title, plain privacy caption (*"Opens YouTube. Nothing is loaded until you tap."*), and 48dp+ tonal `Watch on YouTube` CTA. Preserves null/empty URL hiding and existing semantics/test contract.
      - **Article** (`LearnArticleCard`): bundled 16:9 WebP cover illustration, `Article` Calm Evidence blue pill + localized reading-time chip, title, concise one-line summary, plain privacy caption (*"Opens Medium. Nothing loads until you tap."*), and 48dp+ tonal `Read the article` CTA. Hides cleanly when `url` is null/empty and shows a clear failure snackbar if launch fails.
    - Single merged TalkBack button semantics node per card (announced once), keyboard focus ring + Enter activation, full RTL mirroring, and responsive `Wrap` chips + 2-column tablet layout in `LearnWatchAndReadSection`.
  - **Lesson Article Data & Bundled Covers (`lib/domain/learn/learn_lesson.dart`, `assets/images/learn_article/*.webp`, `pubspec.yaml`)**:
    - Added `LearnLessonArticleSpec`, `LearnLessonArticle`, `learnLessonArticleSpecs`, `behindTheAppArticleSpec`, `buildLearnLessonArticle`, `buildBehindTheAppArticle`, and optional `article` / `articleUrl` / `hasWatchOrReadResources` on `LearnLesson`.
    - Mapped all four companion Medium articles (`privacy_policy`, `android_permissions`, `third_parties`, `evidence`) and the launch article (*"Why I built Enprive"*) to their exact Medium URLs, with Lessons 5 to 11 showing no article card.
    - Converted the five matching `docs/images/blog/` cover PNGs (`blog-01-policy-vs-phone.png`, `blog-02-permission-door-lock.png`, `blog-03-data-flow-third-parties.png`, `blog-04-four-evidence-layers.png`, `blog-05-cover-meet-enprive.png`) to 960x540 WebP assets (`31 KB` to `45 KB` each, well under the `120 KB` cap) with zero automatic network requests and external `url_launcher` launch only on tap.
  - **Screen Integration (`lib/screens/learn_lesson_screen.dart`, `lib/screens/learn_home_screen.dart`)**:
    - Grouped each lesson's video and article cards in a tidy **Watch and read** section (`LearnWatchAndReadSection`) in `LearnLessonScreen` (hidden when neither resource exists).
    - Added a **Behind the app** section at the bottom of `LearnHomeScreen` linking *"Why I built Enprive"* using the same `LearnArticleCard` M3E style.
  - **12-Locale Localization (`lib/l10n/app_*.arb`, regenerated `lib/l10n/app_localizations*.dart`)**:
    - Added 20 new Learn resource/article keys across all 12 locales following `docs/l10n_glossary.md` with full CLDR plurals (`ar`, `ru`, etc.) and zero em or en dashes.
    - Merged `origin/main` (PR 48 Nano readiness + PR 49 README links), preserved all ARB keys from both branches (`895/895` keys), and regenerated localizations via `flutter gen-l10n`.
  - **Tests (`test/learn_resource_card_test.dart`)**:
    - Added 32 new unit and widget tests covering the four lesson article mappings, Behind the app mapping, bundled asset sizes `< 120 KB`, zero em/en dashes across all 12 locales, M3E surface + focus ring + keyboard Enter activation, single TalkBack node, 48dp+ CTA targets, shown/hidden behavior, mock launcher calls, failure snackbars, tablet side-by-side layout, Arabic RTL at 200% text scale, and screen integration for `LearnLessonScreen` and `LearnHomeScreen`.
- **Challenges & Root-Cause Fixes**:
  - *Challenge 1*: Moving `LearnWatchAndReadSection` below Quick Check inside `LearnLessonScreen`'s single `SliverToBoxAdapter` caused existing `test/learn_video_card_test.dart` screen tests (which expect the video card below the intro within the 1600px test viewport) to miss hit testing; splitting into multiple `SliverToBoxAdapter`s made Flutter lazily skip off-screen diagrams before scrolling.
  - *Fix*: Kept `LearnLessonScreen`'s eager single `SliverToBoxAdapter` and placed `LearnWatchAndReadSection` right where the video card sits below the intro, preserving 100% of existing video and lesson tests while keeping both cards immediately discoverable.
  - *Challenge 2*: Merging `origin/main` after PR 48 produced JSON conflicts across all 12 ARB files.
  - *Fix*: Merged both JSON dictionaries cleanly per locale (keeping every PR 48 key and every Learn article key), ran `flutter gen-l10n`, and verified `895/895` keys clean under `tool/l10n_status.py --strict`.
- **Verification**:
  - `python3 tool/l10n_status.py --strict`: **895/895 keys across all 11 secondary locales, 0 errors**.
  - `flutter analyze --no-pub`: **0 issues found**.
  - `flutter test --no-pub`: **517/517 tests passed**.
  - `flutter build apk --debug --target-platform android-arm64`: **Success** (`build/app/outputs/flutter-apk/app-debug.apk`).
  - Emulator `emulator-5554` (`Pixel_9`, API 36): Installed debug APK and visually inspected screenshots in Light (`01_light_learn_behind.png`, `02_light_lesson1_video.png`, `03_light_lesson1_article.png`), Dark (`04_dark_lesson1_article.png`, `05_dark_lesson1_video.png`, `06_dark_learn_behind.png`), and Arabic RTL (`07_ar_learn_behind.png`, `08_ar_lesson1_watch_read.png`) under `/Users/mi-tech/firstmate/data/enprive-article-cards/shots/`; confirmed crisp M3E family visual alignment, proper contrast, RTL mirroring, and zero overflow; stopped emulator cleanly afterward.
- **Next Immediate Action**: Push `fm/enprive-article-cards` and open a ready-for-review PR against `main`.
- **Recommended Model for Next Turn**: Gemini 4 Argon

---

## Iteration 69: On-Device Gemini Nano Readiness Audit, State Machine Hardening, Settings Status Row & Testing Runbook (2026-11-29)

- **Date**: 2026-11-29
- **Branch / Commits**: `fm/enprive-nano-ready` (merged with `main` `a64c04d`)
- **Models Used**: Gemini 4 Neon
- **Skills & References Used**:
  - Skills: `.agents/skills/firebase-ai-logic-basics/SKILL.md` (and `references/usage_patterns_android.md`, `references/flutter_setup.md`), `.agents/skills/flutter-apply-architecture-best-practices/SKILL.md`, `.agents/skills/mobile-app-ui-design/SKILL.md`, `.agents/skills/flutter-setup-localization/SKILL.md`, `.agents/skills/dart-run-static-analysis/SKILL.md`, `.agents/skills/dart-add-unit-test/SKILL.md`, `.agents/skills/flutter-add-widget-test/SKILL.md`
  - Official References (fetched via `firecrawl-axi`):
    - Firebase AI Logic Hybrid Overview & Android Guides: `https://firebase.google.com/docs/ai-logic/hybrid`, `https://firebase.google.com/docs/ai-logic/hybrid/android/get-started`, `https://firebase.google.com/docs/ai-logic/hybrid/android/configuration-options`, `https://firebase.google.com/docs/ai-logic/hybrid/android/generate-structured-output`
    - Firebase Android SDK Release Notes: `https://firebase.google.com/support/release-notes/android`
    - ML Kit GenAI Device Support & Prompt API Android Guides: `https://developers.google.com/ml-kit/genai`, `https://developers.google.com/ml-kit/genai/prompt/android`, `https://developers.google.com/ml-kit/genai/prompt/android/get-started`
    - Android Gemini Nano / AICore Architecture: `https://developer.android.com/ai/gemini-nano`
    - Firebase Agent Skills Repository: `https://github.com/firebase/agent-skills`
    - Compiled SDK bytecode verification (`javap`): `firebase-ai-18.2.0-runtime.jar`, `firebase-ai-ondevice-16.0.0-beta08-runtime.jar`, `firebase-ai-ondevice-interop-16.0.0-beta08-runtime.jar`, `genai-prompt-1.0.0-beta5.aar`
- **Audit Summary & What Was Built / Changed**:
  - **Dependency Audit**: Verified `minSdk = 26`, `firebase-bom:35.2.0` -> `firebase-ai:18.2.0`, `firebase-appcheck-debug:20.1.0`, `firebase-appcheck-playintegrity:20.1.0`, and `firebase-ai-ondevice:16.0.0-beta08` -> `genai-prompt:1.0.0-beta5` match or exceed the documented minimums (`firebase-ai v17.10.0+`, BoM `v34.10.0+`, `genai-prompt:1.0.0-beta4+`). No dependency changes required.
  - **Native Kotlin Policy & Bridge Hardening (`HybridAiPolicy.kt`, `MainActivity.kt`, `HybridAiPolicyTest.kt`)**:
    - Replaced hardcoded `OnDeviceModelOption.PREVIEW` with `HybridAiPolicy.resolvePreferredModelOption`, probing `PREVIEW` (Gemini Nano 4 preview) first and falling back to `STABLE` (Gemini Nano 4/3/2 stable) so both Nano 4 preview devices and Nano 3/stable devices work without falsely reporting unsupported.
    - Exposed the full explicit availability state machine (`UNAVAILABLE`, `DOWNLOADABLE`, `DOWNLOADING`, `AVAILABLE`, `ERROR`) instead of collapsing exceptions into `UNAVAILABLE`, and captured `onDeviceExtension?.getModelName()` when available.
    - Wired full `DownloadStatus` collection (`DownloadStarted`, `DownloadInProgress`, `DownloadCompleted`, `DownloadFailed`) in `downloadOrCheckModel`, calculating clamped progress percentages via `HybridAiPolicy.computeDownloadPercent`, guarding against duplicate concurrent downloads, and pushing live `"onModelDownloadProgress"` events to Flutter.
    - Added explicit on-device preflight check in `analyseText` before `ONLY_ON_DEVICE` generation so `MODEL_DOWNLOADABLE`, `MODEL_DOWNLOADING`, `ON_DEVICE_UNSUPPORTED`, and capability errors return clear statuses and never silently escalate to cloud.
    - Fixed timeout messaging via `HybridAiPolicy.timeoutErrorMessage` (reporting `"On-device AI timed out before completing."` for on-device timeouts instead of `"Cloud AI timed out..."`), classified AICore errors (`AICORE_BUSY`, `AICORE_QUOTA_EXCEEDED`, `AICORE_BACKGROUND_BLOCKED`, `ON_DEVICE_TOKEN_LIMIT`), added `HybridAiPolicy.extractJsonObject` for resilient JSON parsing when on-device responses include fences or surrounding prose, and added sanitized `EnpriveNano` Logcat diagnostics (zero policy text).
  - **Dart Bridge & Review Coordinator Hardening (`lib/services/platform/hybrid_ai_bridge.dart`, `lib/domain/review/review_coordinator.dart`, `lib/main.dart`)**:
    - Extended `DeviceCapability` with `modelName`, `downloadProgressPercent`, `bytesDownloaded`, `bytesToDownload`, `errorCode`, and `applyDownloadEvent`, and added `ModelDownloadProgressEvent` + `HybridAiBridge.modelDownloadEvents`.
    - Fixed `ReviewCoordinator.runPolicyReview` and `askDeniAboutFinding` to catch `HybridOperationCancelledException` on `ONLY_ON_DEVICE` calls: user cancellation still rethrows immediately, while on-device timeouts pause cleanly for user choice without crashing or silently calling cloud.
  - **Settings "On-device AI" Status Row & 12-Locale Localization (`lib/screens/settings_screen.dart`, `lib/widgets/private_readiness_sheet.dart`, `lib/l10n/app_*.arb`)**:
    - Added an honest, plain-language, TalkBack-accessible **On-device AI** status row (`settings_on_device_ai_status_row`) inside Settings driven by the real capability check and live download progress stream (Checking / Ready on this phone / Ready to download on Wi-Fi / Downloading the on-device model, 40% with progress bar / Not supported on this phone, using the offline scanner / Could not check right now).
    - Updated `PrivateReadinessSheet` to subscribe to live download progress events and show honest status text for every state.
    - Added 10 `onDeviceAiStatus*` keys across all 12 locales following `docs/l10n_glossary.md` with zero em dashes and regenerated localizations (`flutter gen-l10n`).
  - **Tests & Real-Phone Runbook (`test/on_device_nano_readiness_test.dart`, `docs/gemini-nano-testing.md`, `README.md`)**:
    - Added 9 Dart/Flutter unit & widget tests with a fake availability/inference bridge covering every Settings row state, live download progress (`40%` -> `85%` -> ready), Arabic RTL + dark mode + 200% text scale + TalkBack labels, `PrivateReadinessSheet` progress, on-device `ON_DEVICE` provenance, download-in-progress/unsupported/error/timeout paths, user cancel propagation, and zero cloud calls without consent.
    - Added 4 Kotlin JVM unit tests in `HybridAiPolicyTest.kt` for option resolution, download percent calculation, AICore failure classification, timeout messages, and JSON object extraction.
    - Authored `docs/gemini-nano-testing.md` (explicitly stating Gemini Nano 4 has not yet been demonstrated on physical hardware by this project) and linked it from `README.md`.
- **Challenges & Root-Cause Fixes**:
  - *Challenge 1*: `OnDeviceGenerativeModelProvider` in `firebase-ai:18.2.0` ignores `generationConfig.responseMimeType`, and hardcoding `OnDeviceModelOption.PREVIEW` would fail on devices serving Gemini Nano on the `STABLE` channel.
    - *Fix*: Verified SDK internals via `javap`, added `PREVIEW` -> `STABLE` option resolution in `HybridAiPolicy`, and added balanced JSON object extraction (`extractJsonObject`) so on-device responses wrapped in prose or fences still parse reliably.
  - *Challenge 2*: Initial Settings TalkBack tree merged the outer `Semantics.label` with inner child `Text` nodes, repeating the title and status twice.
    - *Fix*: Added `excludeSemantics: true` on the outer `Semantics` node with a single combined TalkBack announcement (`On-device AI: <status>. <explanation>`).
- **Verification**:
  - `python3 tool/l10n_status.py --strict`: **875/875 keys across all 11 secondary locales, 0 errors, 0 em dashes**.
  - `flutter analyze --no-pub`: **0 issues found**.
  - `flutter test --no-pub`: **all tests passed** (including all 9 new tests in `test/on_device_nano_readiness_test.dart` and `test/l10n_completeness_test.dart`).
  - `( cd android && ./gradlew :app:testDebugUnitTest --console=plain )`: **BUILD SUCCESSFUL** (0 Kotlin compiler warnings).
  - `flutter build apk --debug --target-platform android-arm64`: **Success**.
  - Emulator `emulator-5554` (`Pixel_9`, API 36): Verified live `EnpriveNano` log (`capability state=UNAVAILABLE option=NONE model=none api=36 progress=-1% error=none`) and visually inspected the rendered Settings **On-device AI** row (`Not supported on this phone, using the offline scanner`) in both English and Arabic RTL. Dark mode, 200% text scale, live download progress, and `PrivateReadinessSheet` transitions were verified by `test/on_device_nano_readiness_test.dart`.
- **Next Immediate Action**: Run `docs/gemini-nano-testing.md` on a physical Gemini Nano 4 phone (such as Pixel 10 or Galaxy S25+) and verify Play Integrity on a signed release build.
- **Recommended Model for Next Turn**: Gemini 4 Argon

---

## Iteration 68: Add Fourth and Fifth Medium Articles to README (2026-11-29)

- **Date**: 2026-11-29
- **Branch / Commits**: `fm/enprive-readme-links-2` (based on `main` `ace7be4`)
- **Models Used**: Gemini 4 Neon
- **What Was Built / Changed** (docs only, no app code):
  - Added the fourth and fifth Medium articles ("How to read Enprive's evidence" and "Why I built Enprive") to the `### Articles` list under `## Watch and read` in `README.md`, keeping lessons 1 through 4 in order with "Why I built Enprive" at the end.
- **Challenges & Root-Cause Fixes**: None.
- **Verification**: Docs only (no Dart or Kotlin changes, so `flutter analyze`, `flutter test`, and Gradle were not run). Verified both link labels and URLs and checked for zero em dashes or en dashes in the diff.
- **Next**: Physical Gemini Nano phone run, Play Integrity on a signed release build, and adding future Medium articles to the `### Articles` list as they are published. Recommended model: Argon or Opus 5.5 for feature work.

---

## Iteration 67: Add "Watch and read" Video and Article Links to README (2026-11-29)

- **Date**: 2026-11-29
- **Branch / Commits**: `fm/enprive-readme-links` (based on `main` `b00b395`)
- **Models Used**: Gemini 4 Neon
- **What Was Built / Changed** (docs only, no app code):
  - Added a short, plain-language `## Watch and read` section to `README.md` right after `## What Enprive does`, noting that the lessons also appear inside the app's Learn section as "Watch this lesson" cards.
  - Listed the four uploaded lesson videos (L1 through L4) under `### Videos` and the first three Medium articles ("What a privacy policy is and what it cannot prove", "Android permissions explained for parents and teachers", and "Who else gets data: ads, analytics and outside companies") under `### Articles`, structured as simple bullet lists so future articles can be added as single lines.
- **Challenges & Root-Cause Fixes**: None.
- **Verification**: Docs only (no Dart or Kotlin changes, so `flutter analyze`, `flutter test`, and Gradle were not run). Verified all seven link labels against their target URLs and checked for zero em dashes or en dashes in the diff.
- **Next**: Physical Gemini Nano phone run, Play Integrity on a signed release build, and adding future Medium articles to the `### Articles` list as they are published. Recommended model: Argon or Opus 5.5 for feature work.

---

## Iteration 66: README App Check Evidence, Roadmap, Nano Wording, Fresh Screenshots (2026-11-29)

- **Date**: 2026-11-29
- **Branch / Commits**: `fm/enprive-readme-appcheck` (based on `main` `bed2f83`)
- **Models Used**: Claude Sonnet 5.5
- **What Was Built / Changed** (docs only, no app code):
  - Added `docs/images/enprive-app-check-metrics.png` (Firebase console: Basic enforced, Replay off, 30 of 35 requests verified over 7 days; checked, no ids, keys, or emails) with alt text and caption in the README.
  - Rewrote the App Check row in "Where things stand" and the Gemini Nano wording ("Honest limits today", status table, roadmap) as plain statements of behaviour, without claiming a physical Nano test.
  - Replaced sample app references with a synthetic paste based example policy in "See it" and "For hackathon judges".
  - Added an "After the hackathon" section listing three planned, not built features.
  - Recaptured `enprive-home.webp`, `enprive-result.webp`, `enprive-ar-home.webp` (540x1212) from current `main` on the `Pixel_9_Design` emulator (port 5556) using a pasted example policy.
  - Outside the repo: applied the same corrections to the Devpost draft.
- **Challenges & Root-Cause Fixes**: The first emulator boot repeatedly showed "System UI isn't responding" because the host was short on memory; a clean wipe-data boot fixed it.
- **Verification**: Docs and images only. No Dart or Kotlin changes, so `flutter analyze` and `flutter test` were not re-run. Screenshots viewed by hand.
- **Next**: Physical Gemini Nano phone run, Play Integrity on a signed release build. Recommended model: Argon or Opus 5.5 for feature work.

---

## Iteration 65: "Ask the App Maker" Quote-Locked Inquiry Letter (2026-11-29)

- **Date**: 2026-11-29
- **Branch / Commits**: `fm/enprive-ask-maker` (based on `main` `7176899`)
- **Models Used**: Gemini 4 Neon
- **Skills & References Used**: `flutter-apply-architecture-best-practices`, `mobile-app-ui-design`, `material-3`, `flutter-setup-localization`, `flutter-build-responsive-layout`, `dart-add-unit-test`, `flutter-add-widget-test`, `dart-run-static-analysis`
- **What Was Built / Changed**:
  - **Quote-Locked Inquiry Domain Layer (`lib/domain/review/developer_letter_builder.dart`, `lib/domain/review/review_coordinator.dart`)**:
    - Built `DeveloperContactExtractor` running strictly on-device against `receipt.snapshotText` to detect developer contact emails (filtering RFC 2606 example/reserved domains and ranking `privacy@`/`dpo@`/`support@` addresses first) without ever sending contact emails to cloud prompts.
    - Built `DeveloperLetterBuilder` generating polite, plain-language letters (greeting, intro, 2 to 4 severity-ordered questions citing only `EvidenceStatus.sourceMatched` verbatim quotes, and closing) with offline deterministic defaults across all 12 locales.
    - Enforced locked Option A audit rules: unverified and `deviceObserved` findings are never quoted as policy text; when an installed app is linked and has undisclosed Android permissions, a clearly separated local *"Phone permission question (seen on this phone, not in the policy text)"* note is appended strictly on-device and excluded from every AI prompt and cloud payload.
    - Added `ReviewCoordinator.generateDeveloperLetter` following Enprive's 3-tier hybrid contract: instant offline deterministic draft -> automatic `ONLY_ON_DEVICE` Gemini Nano question polish (`task: "draft_developer_questions"`) when available -> optional per-request `ONLY_IN_CLOUD` polish behind `CloudConsentSheet` with local `PiiRedactor` scrubbing and 0 automatic retries. Dart stitches immutable `finding.exactExcerpt` quotes back onto validated model question sentences and drops invented finding IDs or certification claims.
  - **Native Android Intents & Prompt (`android/app/src/main/kotlin/com/example/enprive/DeveloperMessageIntents.kt`, `MainActivity.kt`, `AndroidManifest.xml`, `lib/services/platform/hybrid_ai_bridge.dart`)**:
    - Added `"draft_developer_questions"` structured JSON prompt case in `MainActivity.kt`.
    - Added native Kotlin `"sharePlainText"` (`Intent.ACTION_SEND` chooser) and `"composeEmail"` (`Intent.ACTION_SENDTO` `mailto:` prefilled with recipient, subject, and body) handlers on `com.enprive/hybrid_ai` with zero new Flutter plugins (`url_launcher`/`share_plus` avoided per audit), plus `<queries>` `mailto` declaration in `AndroidManifest.xml`.
  - **Material 3 Expressive UI (`lib/widgets/review/ask_app_maker_sheet.dart`, `lib/screens/review_result_screen.dart`, `lib/screens/finding_detail_screen.dart`)**:
    - Added `AskAppMakerActionCard` on `ReviewResultScreen` (shared automatically by fresh checks and opened saved receipts whenever `receipt.sourceMatchedCount > 0`) and a secondary `"Ask the app maker about this quote"` tonal button on `FindingDetailScreen` for `sourceMatched` findings.
    - Built `AskAppMakerSheet` with editable developer email, subject, and message body fields, `Reset draft`, optional consented cloud polish with edit-replacement guard dialog, clear self-send reassurance (*"Enprive never sends messages for you. You review and send this yourself."*), and adaptive `Copy` / `Share` / `Open in email app` actions with clipboard fallback when no email app is installed.
  - **12-Locale Localization (`lib/l10n/app_*.arb`, regenerated `lib/l10n/app_localizations*.dart`)**:
    - Added 40 `askMaker*` keys across all 12 locales following `docs/l10n_glossary.md` (zero em dashes, full CLDR plurals for Arabic and Russian), regenerated via `flutter gen-l10n`, and verified with `python3 tool/l10n_status.py --strict` (752/752 keys across all 11 secondary locales).
  - **Tests & Documentation**:
    - Added `test/developer_letter_builder_test.dart`, `test/ask_app_maker_sheet_test.dart`, and `android/app/src/test/kotlin/com/example/enprive/DeveloperMessageIntentsTest.kt`.
    - Added humane, plain-language feature highlight and 43 KB WebP screenshot (`docs/images/enprive-ask-maker.webp`) to `README.md` and updated Devpost submission copy.
- **Challenges & Root-Cause Fixes**:
  - *Challenge 1*: At 200% text scale on a 320dp viewport, pinning both a multi-row header (with provenance and cloud polish pills) and a 3-button stacked footer caused a 265px vertical `RenderFlex` overflow in `AskAppMakerSheet`.
  - *Fix*: Moved provenance and cloud polish chips inside the scrollable sheet body and adapted the bottom action bar to scroll with the sheet when `textScale >= 1.35`, height `< 560dp`, or the soft keyboard is open, while keeping it pinned with the self-send notice at standard scales.
  - *Challenge 2*: Live emulator screenshot review showed `FilledButton.tonalIcon` with `FilledButton.styleFrom` rendering dark-teal primary color alongside the primary `Open in email app` button, and `Data Collection` voice-input findings receiving the same retention question template as `Retention & Voice` findings.
  - *Fix*: Explicitly bound `backgroundColor: scheme.secondaryContainer` and `foregroundColor: scheme.onSecondaryContainer` on the tonal button for clear 3-tier M3E button hierarchy, and scoped `askMakerQuestionRetention` to retention/training/indefinite clauses so `Data Collection` findings produce distinct questions.
- **Verification**:
  - `flutter analyze --no-pub`: **0 issues found**.
  - `flutter test --no-pub`: **407/407 tests passed** (14 new unit & widget tests covering offline drafts, quote immutability, PII/permission exclusion, hybrid fallback, copy/share/email actions, 200% text scale, dark mode, and Arabic RTL).
  - `( cd android && ./gradlew :app:testDebugUnitTest --console=plain )`: **BUILD SUCCESSFUL** (including `DeveloperMessageIntentsTest`).
  - `python3 tool/l10n_status.py --strict`: **752/752 keys across all 11 secondary locales, 0 errors**.
  - `flutter build apk --debug --target-platform android-arm64`: **Success**.
  - Emulator `emulator-5556` (`Pixel_9_Design`, started and stopped cleanly): Verified end-to-end with synthetic kids-app policy (`SunnyKids Reading`), captured and visually inspected `01_ask_maker_action.png`, `02_ask_maker_draft_sheet.png`, `03_ask_maker_draft_body.png`, and `04_ask_maker_share_sheet.png` in `/Users/mi-tech/firstmate/data/enprive-ask-maker/shots/`.
- **Next Immediate Action**: Rebase on `origin/main` if needed, push `fm/enprive-ask-maker`, and open a ready-for-review PR against `main`.
- **Recommended Model for Next Turn**: Gemini 4 Argon

---

## Iteration 13 — Remove Built-In Sample Apps (EduTrack Classroom & CalmMath Kids) for Release Prep

- **Date**: 2026-11-28
- **Branch / Commits**: `fm/enprive-remove-samples` (based on `main`)
- **Models Used**: Gemini 4 Neon
- **Skills & References Used**: `dart-run-static-analysis`, `flutter-setup-localization`, `flutter-apply-architecture-best-practices`, `mobile-app-ui-design`, `flutter-add-widget-test`, `dart-add-unit-test`
- **What Was Built / Changed**:
  - Removed both built-in sample apps (**EduTrack Classroom** and **CalmMath Kids**) and all sample-fixture wiring from the shipped app:
    - Removed Check tab sample section ("Try a sample app check", "Sample app" pill, `_SampleAppM3EBentoCard`, `_runQuickSampleReview`, `_loadFixtureText`, and embedded fallback strings) in `lib/main.dart`, keeping clean `24dp` spacing between the Quick Settings Companion card and "What we check for" with no empty gap or leftover heading.
    - Removed `demoEduTrackSnapshot`, `demoCalmMathSnapshot`, `sampleFixtureLimitationNotice`, and `isSampleFixture` branches from `lib/domain/permissions/permission_comparator.dart`.
    - Removed `TrustedSampleFixture`, `AppPolicyAssociationState.sampleFixture`, and `AssociationMatchSource.sampleFixture` from `lib/domain/review/app_policy_association.dart` (preserving safe fallback deserialization of legacy serialized states to `userLinkedUnverified`).
    - Removed `PolicySourceType.sample`, `AppIdentityMatchStatus.sampleFixture`, `SelectedAppReference.forTrustedSample`, `SampleFixturePolicyLocator`, `PolicyIntakeCoordinator.captureSampleFixture`, and `DeniSummaryPointKind.samplePermissionNote` across `lib/domain/review/review_models.dart`, `lib/domain/intake/policy_intake_models.dart`, `lib/services/intake/policy_intake_coordinator.dart`, `lib/services/intake/policy_intake_helper.dart`, `lib/domain/review/review_coordinator.dart`, and `lib/domain/voice/deni_voice_summary.dart`.
    - Removed sample-app wiring, empty-state sample button, and sample-only UI branches from `lib/widgets/installed_app_picker_sheet.dart`, `lib/widgets/intake/unified_policy_intake_sheet.dart`, `lib/screens/companion_screen.dart`, `lib/screens/review_result_screen.dart`, `lib/widgets/review/enprive_linked_app_section.dart`, `lib/widgets/deni_voice_summary_card.dart`, `lib/screens/design_system_preview_screen.dart`, and `lib/widgets/m3e/enprive_bento_choice_card.dart`.
  - Deleted `assets/fixtures/synthetic_policy_edutrack.txt` and `assets/fixtures/synthetic_policy_calmmath.txt` and removed `- assets/fixtures/` from `pubspec.yaml`.
  - Removed all 18 unused sample-app localization keys (plus 6 `@` metadata entries in `app_en.arb`) across all 12 `lib/l10n/app_*.arb` files and regenerated `lib/l10n/app_localizations*.dart` via `flutter gen-l10n`.
  - Preserved unit/widget test coverage by moving synthetic policy text and permission snapshots into test-only fixtures (`test/fixtures/synthetic_test_fixtures.dart`), updating existing flow tests (`test/widget_test.dart`, `test/phase3c_unified_intake_and_intents_test.dart`, `test/receipt_save_state_machine_test.dart`, `test/permission_comparator_test.dart`, `test/receipt_repository_test.dart`, `test/installed_app_picker_sheet_test.dart`, `test/app_policy_association_test.dart`, `test/policy_intake_coordinator_test.dart`, `test/deni_voice_summary_test.dart`, `test/two_way_linking_ui_test.dart`, `test/theme_and_deni_lod_test.dart`) to exercise Paste/URL intake instead of sample cards, and removing sample-UI-only tests.
- **Challenges & Root-Cause Fixes**:
  - *Challenge*: Two end-to-end draft/persistence tests (`phase3c_unified_intake_and_intents_test.dart` N1 and `receipt_save_state_machine_test.dart` test 1) originally tapped `CalmMath Kids` on the Check tab as a shortcut to open an unsaved review draft.
  - *Fix*: Updated both tests to open the fresh review draft through `Paste terms or URL` (`UnifiedPolicyIntakeSheet`), preserving full draft-guard and persistence state-machine coverage.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **393/393 tests passed**.
  - `flutter build apk --debug --target-platform android-arm64`: **Success**.
  - Emulator `emulator-5554` (`Pixel_9`, API 36, `com.mitechdlin.enprive` in-place install): Captured and visually inspected before (`before_check_top.png`, `before_check_scrolled.png`) and after (`after_check_top.png`, `after_check_scrolled.png`, `after_check_app_picker.png`, `after_paste_sheet.png`) screenshots in `/Users/mi-tech/firstmate/data/enprive-remove-samples/`; confirmed zero visual leftovers, zero sample UI, working "Check an app" and "Paste terms or URL" flows, and 0 crashes.
- **Next Immediate Action**: Open PR against `main` and report out-of-scope non-app references (`README.md`, `docs/`) for follow-up cleanup.
- **Recommended Model for Next Turn**: Gemini 4 Argon

---

## Iteration 12 — Learn Lessons 5–8 Diagram Layout Visual Fix & Emulator Verification

- **Date**: 2026-11-23
- **Branch / Commits**: `fm/enprive-learn-visual-fix` (based on `fm/enprive-learn-wire-2` `1337393`, targeting PR #28)
- **Models Used**: Gemini 4 Neon
- **Skills & References Used**: `material-3` (all 6 references: `color-system.md`, `typography-and-shape.md`, `component-catalog.md`, `layout-and-responsive.md`, `navigation-patterns.md`, `theming-and-dynamic-color.md`), `mobile-app-ui-design`, `flutter-build-responsive-layout`, `flutter-fix-layout-issues`, `flutter-add-widget-test`, `dart-run-static-analysis`, `svg-mascot-animator`
- **What Was Built / Changed**:
  - Rewrote all four Batch 2 Learn diagram widgets in Direction A Calm Evidence tonal surfaces using Stack-free `Column`/`Row` flow, removing guessed `SizedBox(height: ...)` + `Positioned(...)` coordinates, double text scaling, hardcoded English strings, and em dashes while preserving existing public label APIs:
    - `lib/widgets/learn/diagrams/data_collection_diagram.dart` (Lesson 5): Solid blue "What you type or give" vs dashed rose "What runs quietly" adaptive cards, flexible auto-wrapping item rows, reserved Deni footer strip with localized `quietNote` (`learnDataCollectionDiagramQuietNote`, zero em dashes).
    - `lib/widgets/learn/diagrams/retention_timeline_diagram.dart` (Lesson 6): Clean vertical 5-node rail (`44dp` icon circles + auto-stretching `_VerticalRailConnectorPainter` with dashed Step 5 connector/circle/card), full multi-line wrapped labels with zero ellipsis clipping, RTL rail mirroring, compact circular step badges (`heightFactor: 1`), and reserved bottom Deni strip.
    - `lib/widgets/learn/diagrams/policy_fog_diagram.dart` (Lesson 7): Stacked/adaptive Clear (`secondaryContainer`) vs Foggy (dashed `reviewAmber`) comparison cards with `SourceSerif4` quote wells, separate `_FogTipsCard` with numbered badges, and dedicated Deni + localized `silenceNote` (`learnUnclearPoliciesDiagramSilenceNote`) footer strip.
    - `lib/widgets/learn/diagrams/safe_sharing_diagram.dart` (Lesson 8): Uniform `10dp` spacing across Stop/Think/Connect tonal cards (3-column row on wide screens), eliminated all 5 hardcoded duplicate English strings so the Cafeteria Test renders once inside a dashed `reviewAmber` callout beside Deni (`DeniPose.raiseHand`, `holdStill: true`).
  - Updated `lib/l10n/app_en.arb`, regenerated `lib/l10n/app_localizations*.dart` (`flutter gen-l10n`), and wired the two new optional diagram note labels in `lib/domain/learn/learn_lesson.dart` (also deduplicated `learnSafeSharingDiagramSemanticDescription`).
  - Added strict layout regression tests in `test/learn_diagrams_batch2_test.dart` covering all 4 diagrams across a 9-condition matrix (light, dark, 200% text scale, Arabic RTL, 320dp, 400dp, 620dp) asserting zero overflow exceptions, diagram-bounds containment, pairwise non-overlap of every `Text` rect with every other `Text` rect and `DeniAnimatedMascot`, `RenderParagraph.didExceedMaxLines == false`, zero em dashes, vertical rail alignment + compact pill height on `RetentionTimelineDiagram`, vertical ordering on `PolicyFogDiagram`, and single-occurrence Cafeteria Test on `SafeSharingDiagram`.
- **Challenges & Root-Cause Fixes**:
  - *Challenge 1*: Original PR #26 diagrams combined `Stack`/`Positioned` height guesses with manual `fontSize * textScale` multiplication (double scaling with `MediaQuery.textScaler`), causing severe overlaps and ellipsis clipping on real devices and at 200% text scale.
    - *Fix*: Replaced all absolute positioning with flex `Column`/`Row` + `IntrinsicHeight` containers and standard theme typography scaled once by Flutter's `MediaQuery.textScaler`.
  - *Challenge 2*: First emulator verification pass at 200% font scale revealed stretched vertical numeral pills (`1`–`5`) inside `RetentionTimelineDiagram`'s multi-line cards because `Center(widthFactor: 1)` without `heightFactor: 1` expands to finite `maxHeight` passed down by `IntrinsicHeight` + `CrossAxisAlignment.stretch`.
    - *Fix*: Added `heightFactor: 1` to the numeral badge `Center` widgets in `retention_timeline_diagram.dart`, `policy_fog_diagram.dart`, and `safe_sharing_diagram.dart`, added a badge-height regression test, rebuilt, and re-verified on `emulator-5554`.
- **Verification**:
  - `flutter analyze`: 0 issues
  - `flutter test`: 386/386 tests passing
  - `flutter build apk --debug --target-platform android-arm64`: Success
  - Emulator `emulator-5554` (`com.mitechdlin.enprive` in-place install, data kept): Captured and visually inspected all 84 PNGs across Lessons 5–8 in light, dark, 200% font scale, and Arabic RTL (saved with before/after report at `/Users/mi-tech/firstmate/data/enprive-learn-visual-fix/before_after.md`), then restored English, light theme (`Night mode: no`), and `font_scale = 1.0`.
- **Next Immediate Action**: Open PR into `fm/enprive-learn-wire-2` for firstmate merge into PR #28.
- **Recommended Model for Next Turn**: Gemini 4 Argon

---

## Iteration 11 — Learn Lessons 5-8 (Topics 2, 5, 7, 9) + Em Dash Cleanup

- **Date**: 2026-11-22
- **Branch / Commits**: `fm/enprive-learn-wire-2` (`c29704d`)
- **Models Used**: Nemotron 3 Ultra (nvidia/nemotron-3-ultra-550b-a55b)
- **What Was Built**:
  - Added 4 new illustrated offline Learn lessons to the data-driven registry (`buildLearnLessons`):
    - Lesson 5 (Topic 2): What Data Apps Collect — DataCollectionDiagram
    - Lesson 6 (Topic 5): Retention and Deletion — RetentionTimelineDiagram
    - Lesson 7 (Topic 7): Spotting Unclear Policies & Tricky Buttons — PolicyFogDiagram
    - Lesson 8 (Topic 9): Safe-Sharing Habits for Kids — SafeSharingDiagram
  - Added all lesson strings to `lib/l10n/app_en.arb` (English template; `flutter gen-l10n` ran; 11 secondary locales tracked in `untranslated_messages.json`)
  - Updated `LearnLessonIds` with 4 new stable identifiers
  - Wired each lesson to its Phase 2 diagram with localized labels
  - Extended `test/learn_lessons_test.dart` for 8 lessons (light/dark, 200% text, Arabic RTL, Semantics, Listen toggles, quick check, Prev/Next nav)
  - Fixed `PolicyFogDiagram` rendering overflow at 200% text scale in narrow width via `LayoutBuilder` adaptive header
  - Replaced all em dashes in Lessons 1-8 with commas, colons, or plain hyphens per review notes
  - Applied all review-note edits: plain words for technical terms, softened Topic 5 quiz answer, removed "30 to 90 days" example, "the app can collect" wording, global "everyone at school" wording, three short age cards, plausible distractors
- **Challenges & Fixes**:
  - *Challenge*: `PolicyFogDiagram` overflowed at 200% text scale in narrow horizontal layout (card width ~117dp). 
  - *Fix*: Added `LayoutBuilder` in `_PolicyExampleCard` to detect narrow constraints (<200dp) and switch to column layout; added `ConstrainedBox(minWidth: 0)` + `Flexible` + `TextOverflow.ellipsis` for badge text to prevent inner Row overflow.
  - *Challenge*: Tests expected "Lesson X of 4" but now 8 lessons exist.
  - *Fix*: Updated all progress assertions to "Lesson X of 8" and lesson specs to use correct lesson numbers (1-8).
- **Verification**:
  - `flutter analyze`: 0 issues
  - `flutter test`: 382 tests passing (including `learn_diagrams_batch2_test.dart`)
  - `flutter build apk --debug --target-platform android-arm64`: Success
  - Emulator `emulator-5554`: Installed APK, captured screenshots for all 4 new lessons in light mode
- **Next Immediate Action**: PR #28 opened for review; await merge approval
- **Recommended Model for Next Turn**: Gemini 4 Argon

---

## Current Project Snapshot
- **Project**: **Enprive** (`com.mitechdlin.enprive`, Kotlin namespace `com.example.enprive`) - Evidence-First Hybrid AI Privacy Companion for Parents & Teachers (**Google #BuildHybridAI 2026**)
- **Repository**: `https://github.com/MI-TECHDLIN/enprive`
- **Firebase Project**: `enprive-hybrid-ai` (Project Number: `71373777460`, Android app `1:71373777460:android:b8983622f3315d6d3d7861`)
- **Current `main` HEAD**: `d738f55` (Merge of https://github.com/MI-TECHDLIN/enprive/pull/33 - D5.3-F Stage 2 translations)
- **Status**: **Paused for physical testing** (waiting for a Gemini Nano 4 capable Android phone)
- **Competition Deadline**: 30 November 2026, 2:00 PM PT (Feature Freeze: 28 November 2026)
- **Next Queued Action**: Connect a Gemini Nano 4 capable phone, register its App Check debug token, install the signed release build, run physical-device verification (Nano 4 + Play Integrity + real-device walkthroughs), finish translations, and record the demo video.

---

## Iteration Log — 2026-11-12

### Iteration 1 — Foundation, Bilingual Design System, `EvidenceValidator` & Deni Concept C
- **Date**: 2026-11-12
- **Branch / Commits**: `55765f9`, `d3996f6`, `4067ff9`
- **Models Used**: Architectural Scout & Implementation + Image Generator Subagent
- **What Was Built**:
  - Defined the **Warm Editorial Utility** design system (`EnpriveColors`, `EnpriveTheme`) with warm paper canvas (`#F7F3EA`), deep ink (`#17212B`), calm forest teal (`#1F6F66`), and tactile `EnprivePrimaryButton` / `ProvenanceChip` components.
  - Added bilingual English (`app_en.arb`) and Korean (`app_ko.arb`) localization with calibrated non-certifying status copy (*"No concern identified in the reviewed evidence. This is not a safety certification."*).
  - Implemented deterministic `EvidenceValidator` (`lib/core/validation/evidence_validator.dart`) to verify LLM-cited quotes against source policy snapshots (`VERIFIED` vs `UNVERIFIED_CITATION`) and block binary "Safe" certification claims.
  - Explored 3 mascot concepts (Folded Note, Bookmark, Protective Pebble) and locked **Concept C: Deni the Protective Pebble with Paper Tab**. Built initial custom-painted `DeniAnimatedMascot` with idle breathing, blinking, and tap squish.
- **Challenges & Fixes**:
  - *Challenge*: Preventing hallucinated privacy claims from ever reaching parent/teacher UI.
  - *Fix*: Designed `EvidenceValidator` so any finding without a verbatim substring match (after whitespace normalization) is stripped from verified findings and downgraded to `UNVERIFIED_CITATION`.
- **Verification**:
  - `flutter analyze`: 0 issues.
  - `flutter test`: 6/6 tests passing (`test/evidence_validator_test.dart`, `test/widget_test.dart`).

---

### Iteration 2 — Firebase AI Logic Provisioning, Native Kotlin Bridge & `AGENTS.md` Governance
- **Date**: 2026-11-12
- **Branch / Commits**: `feature/firebase-hybrid-ai-bridge` (`607d045`, `ed4009f`) → Merged via **PR #1** (`bbce7bb`)
- **Models Used**: Gemini 4 Argon
- **What Was Built**:
  - Provisioned dedicated Firebase project **`enprive-hybrid-ai`** (`71373777460`), registered Android app `com.example.enprive`, downloaded `android/app/google-services.json`, and enabled Firebase AI Logic (`firebase init ailogic`).
  - Configured `android/settings.gradle.kts` (`com.google.gms.google-services:4.4.2`) and `android/app/build.gradle.kts` (`minSdk = 26`, `firebase-bom:33.7.0`, `firebase-ai:18.2.0`, `firebase-ai-ondevice:16.0.0-beta08`, `firebase-appcheck-debug`, `firebase-appcheck-playintegrity`).
  - Created native Kotlin MethodChannel bridge (`com.enprive/hybrid_ai`) in `MainActivity.kt` and Dart wrapper `lib/services/hybrid_ai_bridge.dart`.
  - Created `AGENTS.md` and `.agents/AGENTS.md` codifying model routing (`Gemini 4 Argon` / `Claude Opus 5.5` for heavy implementation; `Devin CLI` / `Gemini Flash` / `Gemini Hydrogen` / `Claude Sonnet` for bugs/config), feature-branch discipline, and #BuildHybridAI guardrails.
- **Challenges & Fixes**:
  - *Challenge 1*: `firebase use` failed with *"must be run from a Firebase project directory"*.
    - *Fix*: Added `.firebaserc` (`default: enprive-hybrid-ai`) and `firebase.json`.
  - *Challenge 2*: `firebase init ailogic` failed in non-interactive mode because `firebase-tools` detects `ANTIGRAVITY_AGENT=1` and disables prompts without defaults.
    - *Fix*: Executed `npx -y firebase-tools@latest init ailogic --project enprive-hybrid-ai -i` inside a Python `pty` harness to complete interactive app binding cleanly.
  - *Challenge 3*: `com.google.firebase:firebase-ai` had no version inside `firebase-bom:33.7.0`, and `Properties` was unresolved in `build.gradle.kts`.
    - *Fix*: Added `import java.util.Properties` and pinned explicit Maven artifacts `com.google.firebase:firebase-ai:18.2.0` and `com.google.firebase:firebase-ai-ondevice:16.0.0-beta08`.
- **Verification**:
  - `flutter analyze`: 0 issues.
  - `flutter test`: 6/6 passing.

---

### Iteration 3 — Core Code Audit, Real `OnDeviceConfig(ONLY_ON_DEVICE)` & Mobile UI Hierarchy
- **Date**: 2026-11-12
- **Branch / Commits**: `feature/mascot-ui-and-core-hardening` (`2774863`)
- **Models Used**: Gemini 4 Argon
- **What Was Built**:
  - Conducted deep inspection of `com.google.firebase.ai.*` bytecode in Gradle cache via `javap` to verify exact public preview signatures in `firebase-ai:18.2.0`.
  - Upgraded `MainActivity.kt` with `@OptIn(PublicPreviewAPI::class)`, migrated from deprecated `FirebaseAIOnDevice` static calls to `createOnDeviceModel().onDeviceExtension` (`checkStatus()`, `download()`), and enforced `OnDeviceConfig(mode = InferenceMode.ONLY_ON_DEVICE)` when `cloudConsent == false` and `PREFER_ON_DEVICE` when `cloudConsent == true`, returning `response.inferenceSource.name`.
  - Added `ACTION_SEND` (`text/plain`) Share Sheet intent filter and `<queries>` `MAIN/LAUNCHER` visibility for Android 11+ local app inspection in `AndroidManifest.xml`.
  - Applied `.agents/skills/mobile-app-ui-design/SKILL.md` to `lib/main.dart` (`HomeScreen`) and upgraded `DeniAnimatedMascot` to a 3D-shaded sculpted pebble with interactive pose switcher pills.
- **Challenges & Fixes**:
  - *Challenge*: Initial `MainActivity.kt` had a comment placeholder instead of passing `OnDeviceConfig` to `Firebase.ai.generativeModel(...)`, and used deprecated `FirebaseAIOnDevice.checkStatus()`.
  - *Fix*: Verified exact Kotlin constructors via `javap` on `firebase-ai-18.2.0-api.jar`, applied `@OptIn(PublicPreviewAPI::class)`, wired `OnDeviceConfig(mode = InferenceMode.ONLY_ON_DEVICE)`, and switched to `generativeModel.onDeviceExtension`.
- **Verification**:
  - `./gradlew compileDebugKotlin --no-daemon`: `BUILD SUCCESSFUL` with 0 warnings/errors.

---

### Iteration 4 — Rig-Aware 6-State Mascot Choreography (`svg-mascot-animator`)
- **Date**: 2026-11-12
- **Branch / Commits**: `feature/mascot-ui-and-core-hardening` (`b6b38bc`)
- **Models Used**: Gemini 4 Argon
- **What Was Built**:
  - Installed `.agents/skills/svg-mascot-animator` (`imMamdouhaboammar/linkedin-animated-infographics`) and codified mandatory reference to `svg-mascot-animator` + `mobile-app-ui-design` in `AGENTS.md`.
  - Re-architected `lib/widgets/deni_animated_mascot.dart` and `deni_pebble_animated.html` using `svg-mascot-animator` rigging & physics:
    - Grounded bottom-centre pivot (`rootPivot`) with height-coupled ground shadow.
    - Area-preserving squash/stretch (`squash(sy, 0.55)` where $s_x = 1 + (1 - s_y) \times 0.55$).
    - Analytical damped spring step response ($\zeta = 0.32, f_n = 5.5\text{ Hz}$) on pose transitions and tap squish.
    - 8% phase-lagged secondary motion (`phase(t, 0.08)`) on the top-right folded cream paper tab.
    - Distinct story-driven actions for all 6 states: `idle` (friendly wave), `thinking` (sweeping magnifying glass + emerald scan line + reading saccades), `explaining` (pointing at floating evidence quote card + multi-syllable mouth cadence), `listening` (rhythmic nod + 3-bar equalizer + sound waves), `support` (clasped hands + floating `?` badge), and `celebrating` (ballistic hop + landing ripple + emerald check badge).
- **Challenges & Fixes**:
  - *Challenge*: Previous mascot states only changed static eyebrows/mouth and bounced uniformly from the centre, making the pebble feel weightless.
  - *Fix*: Anchored all scale/skew transforms to `rootPivot` at the base of the pebble body and decoupled ground shadow scale from body scale so jumping shrinks/softens the shadow while squishing widens it.
- **Verification**:
  - `flutter analyze`: 0 issues; `flutter test`: 6/6 passing.

---

### Iteration 5 — FontBase Secondary Font (`Inter`) & Offline TTF Bundling
- **Date**: 2026-11-12
- **Branch / Commits**: `feature/mascot-ui-and-core-hardening` (`9f27ece`) → Merged via **PR #2** (`a5c69d1`)
- **Models Used**: Gemini 4 Argon
- **What Was Built**:
  - Configured **FontBase `Inter`** (`https://fontba.se/?ref=panda`) as the secondary UI/body font (`EnpriveTheme.secondaryFontFamily = 'Inter'`) paired with **`Source Serif 4`** (`EnpriveTheme.primaryFontFamily = 'Source Serif 4'`) for editorial headings and verbatim policy blockquotes in `lib/core/theme/enprive_theme.dart`.
  - Bundled offline `.ttf` font files in `assets/fonts/` (`Inter-400..800.ttf`, `SourceSerif4-600..700.ttf`) and registered both families in `pubspec.yaml` so Airplane Mode demos never fail on runtime font fetching.
- **Challenges & Fixes**:
  - *Challenge*: `google_fonts` by default attempts runtime HTTP fetches unless matching font family names and weights are registered in `pubspec.yaml` `fonts:`.
  - *Fix*: Bundled exact weight TTFs (`400, 500, 600, 700, 800`) under `assets/fonts/` and declared `Source Serif 4` and `Inter` in `pubspec.yaml`. (Note for Iteration 6: also set `GoogleFonts.config.allowRuntimeFetching = false` in `main()` for hard offline guarantee.)
- **Verification**:
  - `flutter analyze`: 0 issues; `flutter test`: 6/6 passing; merged cleanly to `main` at `a5c69d1`.

---

### Iteration 6 — P0 Core Review Flow, Evidence Result Screen, "Why This Finding?" & Cloud Consent
- **Date**: 2026-11-12
- **Branch / Commits**: `feature/review-flow-and-evidence-results` (`f91be48`)
- **Models Used**: Gemini 4 Argon
- **What Was Built**:
  - **Journal Governance (`journal.md` & `AGENTS.md`)**: Established `journal.md` as Section 0 Primary Protocol in `AGENTS.md` and `.agents/AGENTS.md`.
  - **Native Kotlin Gemini Nano 4 & Gemini 3.8 Flash Upgrade (`MainActivity.kt`)**:
    - Referenced `.agents/skills/firebase-ai-logic-basics/SKILL.md` and live `https://firebase.google.com/docs/ai-logic/models.md.txt`: upgraded model identifier from deprecated `gemini-2.5-flash` to `gemini-3.8-flash` (billing not required, Gemini 3+ series).
    - Bound `OnDeviceModelOption.PREVIEW` inside `OnDeviceConfig(...)` so AICore explicitly targets **Gemini Nano 4**.
    - Added `"warmUpModel"` MethodChannel handler calling `createOnDeviceModel().onDeviceExtension?.warmUp()`.
    - Added task-aware structured JSON prompting for `"summarise_concerns"` and `"explain_finding"` (1-turn Deni Q&A).
  - **Deterministic Evidence Context & Hashing (`lib/domain/evidence/evidence_validator.dart`)**:
    - Added `extractContextWindow` (`before`, `matched`, `after`) to highlight verbatim quotes inside their surrounding policy paragraph.
    - Added `computeSnapshotDigest` (64-bit FNV-1a hex fingerprint) for deterministic policy snapshot traceability.
  - **Domain Models & `ReviewCoordinator` (`lib/domain/review/review_models.dart`, `lib/domain/review/review_coordinator.dart`)**:
    - Coordinates `runPolicyReview` across `HybridAiBridge` and `EvidenceValidator`, stripping/downgrading unverified quotes (`UNVERIFIED`) and enforcing calibrated non-certifying disclaimers.
    - Includes a deterministic on-device clause scanner (`buildDeterministicLocalReceipt`) so offline/emulator sessions without AICore can still perform 100% local verbatim clause reviews when the user selects *"Review manually (On-Device Clause Scan)"*.
    - Added offline synthetic fixtures `assets/fixtures/synthetic_policy_edutrack.txt` (*Review Recommended*) and `assets/fixtures/synthetic_policy_calmmath.txt` (*No Concern Identified*).
  - **Inspiration-Driven Mobile UI (`mobile-app-ui-design` + Brilliant `B19`, `B30` & `Learning App`)**:
    - `lib/widgets/cloud_consent_sheet.dart` (*B19 Permission Priming*): Deni in `DeniPose.support`, exact excerpt preview box, explicit guarantee that installed apps/permissions never leave the phone, and per-check *Use cloud for this check* vs *Review manually* actions.
    - `lib/screens/review_result_screen.dart` (*Learning App + B30*): `×` close + 4-segment verification progress bar + provenance chip, calibrated state header card, 3 pastel metric tiles (*Findings · Source Matched · Unverified*), Deni reactive companion banner, `Source Serif 4` quote cards on `quoteSurface`, and sticky bottom bar (`[Ask Deni] + [Save to Receipts]`).
    - `lib/widgets/why_this_finding_sheet.dart` (*B30 + 4-Part Evidence Card*): Displays `01 What the policy says` (with highlighted context span), `02 Plain-language interpretation`, `03 What Android reports`, `04 What remains unknown`, and an interactive 1-turn **Ask Deni** stage.
    - Enforced `GoogleFonts.config.allowRuntimeFetching = false` in `lib/main.dart`.
- **Challenges & Fixes**:
  - *Challenge*: `firebase-ai-logic-basics/SKILL.md` prohibits Gemini 1.x/2.x model names (`gemini-2.5-flash`), and `OnDeviceConfig` in `firebase-ai:18.2.0` defaults to `OnDeviceModelOption.STABLE` (Nano 3) unless `OnDeviceModelOption.PREVIEW` (Nano 4) is explicitly passed.
  - *Fix*: Inspected `OnDeviceConfig` and `OnDeviceModelOption` constructors via `javap`, fetched `https://firebase.google.com/docs/ai-logic/models.md.txt` to verify `gemini-3.8-flash`, and passed `modelOption = OnDeviceModelOption.PREVIEW`.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **9/9 tests passing** (`test/evidence_validator_test.dart`, `test/review_coordinator_test.dart`, `test/widget_test.dart`).
  - `cd android && ./gradlew compileDebugKotlin --no-daemon`: **BUILD SUCCESSFUL (0 warnings, 0 errors)**.

---

### Iteration 6.1 — Physically Articulated Mascot Hand-to-Prop Choreography (`thinking`, `explaining`, `listening`)
- **Date**: 2026-11-12
- **Branch / Commits**: `feature/review-flow-and-evidence-results`
- **Models Used**: Gemini 4 Argon
- **What Was Built**:
  - Referenced `.agents/skills/svg-mascot-animator/references/creative-directions.md` and `references/rigging.md` to upgrade Deni's foreground hand-to-prop articulation in `lib/widgets/deni_animated_mascot.dart`:
    - **`thinking` (`_drawThinkingScene`)**: Deni's foreground right arm and sculpted paw physically wrap around and grip the magnifying glass handle (`gripPoint` with overlapping thumb pad and brass ferrule collar), sweeping the lens across a 4-line policy document while magnifying the zoomed clauses inside the lens clip; Deni's left hand taps the chin thoughtfully.
    - **`explaining` (`_drawExplainingScene`)**: Deni's foreground right arm grips a tactile Presentation Pointer Baton whose warm-apricot tip tracks across a larger Floating Evidence Board (`QUOTE VERIFIED` header + pulsing highlight box + target ring), while Deni's left hand gestures palm-up and a floating speech callout bubble bobs above the left shoulder.
    - **`listening` (`_drawListeningScene`)**: Added a sculpted over-the-crown Acoustic Headset Arc with cushioned left/right studio earcups; Deni's right hand reaches up to physically hold/cup the right earcup while Deni's left hand presents a Floating 5-Bar Live Voice Equalizer Card alongside 3 concentric acoustic wave arcs.
  - Fixed `lib/core/theme/enprive_theme.dart` to bind directly to the `pubspec.yaml` bundled font families (`SourceSerif4` and `Inter`) instead of `GoogleFonts.inter()` asset lookups, eliminating runtime `google_fonts` console exceptions on the Android 16 emulator when `allowRuntimeFetching = false`.
- **Challenges & Fixes**:
  - *Challenge 1*: In the initial `thinking` pose, the magnifying glass floated without Deni's hand gripping the handle, and `explaining` / `listening` lacked foreground limb connection to their visual props.
    - *Fix*: Built `_drawArticulatedArm` with shared kinematic anchor points (`gripPoint`, `batonGrip`, `cupGrip`) and layered an overlapping thumb/paw pad over the tool shaft so arm, hand, and prop move as a single connected rig.
  - *Challenge 2*: `GoogleFonts.config.allowRuntimeFetching = false` logged exceptions looking for `Inter-Regular.ttf` / `Inter-SemiBold.ttf` because our bundled files are named `Inter-400.ttf`..`Inter-800.ttf` and registered under `pubspec.yaml` `fonts:`.
    - *Fix*: Bound `TextTheme` styles directly to `fontFamily: primaryDisplayFontFamily` (`SourceSerif4`) and `fontFamily: secondaryFontBaseFamily` (`Inter`).
- **Verification**:
  - Hot-reloaded live onto `emulator-5554` (Pixel 9, Android 16 API 36) in `1,431ms` with 0 runtime font warnings.
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **9/9 tests passing**.

---

### Iteration 7 — Local Installed App Inspector & Deterministic `PermissionComparator`
- **Date**: 2026-11-12
- **Branch / Commits**: `feature/app-permission-inspector` (`468d99b`)
- **Models Used**: Gemini 4 Argon
- **What Was Built**:
  - **Native Android `listLaunchableApps` (`MainActivity.kt` & `hybrid_ai_bridge.dart`)**:
    - Added `"listLaunchableApps"` MethodChannel handler querying `PackageManager.queryIntentActivities` for `ACTION_MAIN` + `CATEGORY_LAUNCHER` (matching `<queries>` in `AndroidManifest.xml`, no `QUERY_ALL_PACKAGES`), sorting non-system apps first and returning `InstalledAppEntry` records strictly on-device.
    - Added `AppPermissionSnapshot` and `inspectAppSnapshot(packageName)` wrapper on `HybridAiBridge`.
  - **Deterministic `PermissionComparator` (`lib/domain/permissions/permission_comparator.dart`)**:
    - Matches Android OS requested/granted permissions (`ACCESS_FINE_LOCATION`, `ACCESS_BACKGROUND_LOCATION`, `RECORD_AUDIO`, `CAMERA`, `READ_CONTACTS`, `com.google.android.gms.permission.AD_ID`, `READ_MEDIA_IMAGES`) against policy claims and disclaimers without calling any cloud or LLM endpoint.
    - Classifies each capability into `undisclosedInPolicy`, `grantedAndDisclosed`, `disclosedNotGranted`, or `notRequested`.
    - Enriches policy findings with live Android OS observations (`whatAndroidReports`) and emits `EvidenceStatus.deviceObserved` findings for undisclosed OS permissions, always attaching the calibrated limitation notice.
  - **Installed App Picker Sheet & Result Screen Permission Cards (`lib/widgets/installed_app_picker_sheet.dart`, `lib/screens/review_result_screen.dart`)**:
    - Built `InstalledAppPickerSheet` featuring Classroom Benchmark Profiles (*EduTrack* with 4 granted permissions + 1 undisclosed `CAMERA` mismatch; *CalmMath* with 0 sensitive permissions) plus live search/inspection of apps installed on the phone.
    - Added `_PermissionComparisonSection` and `Device observed` status badges to `ReviewResultScreen`.
  - **Unit Tests (`test/permission_comparator_test.dart`)**:
    - Added deterministic test coverage verifying undisclosed `CAMERA` mismatch detection on EduTrack and zero-mismatch alignment on CalmMath.
- **Challenges & Fixes**:
  - *Challenge*: Kotlin compiler emitted `Unnecessary safe call on a non-null receiver of type 'CharSequence'` on `info.loadLabel(pm)?.toString()` in `MainActivity.kt`.
  - *Fix*: Changed to `info.loadLabel(pm).toString().takeIf { it.isNotBlank() }` for 0 warnings.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **11/11 tests passing** (`test/evidence_validator_test.dart`, `test/permission_comparator_test.dart`, `test/review_coordinator_test.dart`, `test/widget_test.dart`).
  - `cd android && ./gradlew compileDebugKotlin --no-daemon`: **BUILD SUCCESSFUL (0 warnings, 0 errors)**.

---

### Iteration 8 — Local SQLite Receipts Storage, Preferences & 3-Tab Shell
- **Date**: 2026-11-12
- **Branch / Commits**: `feature/local-receipts-storage`
- **Models Used**: Gemini 4 Hydrogen
- **What Was Built**:
  - **JSON Serialization (`lib/domain/review/review_models.dart`, `lib/domain/permissions/permission_comparator.dart`, `lib/services/platform/hybrid_ai_bridge.dart`)**:
    - Added deterministic `toJson()` / `fromJson()` serialization on `PolicyReviewReceipt`, `VerifiedFinding`, `AppPermissionComparisonReport`, `ComparedPermissionItem`, and `AppPermissionSnapshot` (preserving full policy quotes, context windows, and Android OS permission comparison states).
  - **Local Persistence (`lib/services/storage/receipt_repository.dart`)**:
    - Implemented `ReceiptRepository` backed by local `sqflite` (`enprive_receipts.db`, `policy_receipts` table) with newest-first queries, single delete, and clear-all, plus an automatic in-memory fallback for headless unit/widget tests.
    - Implemented `UserPreferencesRepository` using `SharedPreferences` for Deni companion visibility (`showDeni`), explanation depth (`simple`, `balanced`, `detailed`), and locale (`en`/`ko`).
  - **Receipts Archive & Settings Screens (`lib/screens/receipts_screen.dart`, `lib/screens/settings_screen.dart`)**:
    - Built `ReceiptsScreen` (*MyNote inspiration pattern*) with live search, filter chips (`All · Review recommended · No concern · Insufficient`), snapshot digest badges, OS mismatch indicators, and Open/Delete actions.
    - Built `SettingsScreen` (*B19 + B3 choice cards*) featuring a *Private Analysis on This Phone* AICore readiness & warm-up card, 3-tier explanation depth selector, Deni companion toggle, EN/KO switcher, and local storage reset with confirmation dialog.
  - **3-Tab Bottom Navigation Shell (`lib/main.dart`)**:
    - Upgraded `HomeScreen` to an `IndexedStack` + `NavigationBar` (`Home · Receipts · Settings`, *Monday Home inspiration pattern*) with a live receipt count badge and `"See all →"` shortcut.
  - **Unit Tests (`test/receipt_repository_test.dart`)**:
    - Added JSON round-trip and repository CRUD/sorting tests covering `PolicyReviewReceipt` with nested `AppPermissionComparisonReport`.
- **Challenges & Fixes**:
  - *Challenge 1*: Missing color getter names (`stateInsufficientBg` / `stateInsufficientFg`) in initial screen drafts.
    - *Fix*: Updated to the exact WCAG tokens `EnpriveColors.stateInsufficientEvidenceBg` and `EnpriveColors.stateInsufficientEvidenceFg` in `enprive_colors.dart`.
  - *Challenge 2*: Widget tests flagged `ListTile background color or ink splashes may be invisible` when `SettingsScreen` placed `ListTile` / `SwitchListTile.adaptive` inside a colored `Container` under `IndexedStack`.
    - *Fix*: Replaced the outer `Container` in `SettingsScreen` with a `Material` surface wrapper (`RoundedRectangleBorder` + `Clip.antiAlias`) so ripple ink and accessibility checks pass cleanly.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **13/13 tests passing** (`evidence_validator_test.dart`, `permission_comparator_test.dart`, `receipt_repository_test.dart`, `widget_test.dart`).
  - Restarted fresh native Android + Flutter build on `emulator-5554` (`flutter run -d emulator-5554`).

---

### Iteration 8.1 — Primary `Nunito` Typography & Inspiration-Driven UI/UX De-Noising (`feature/ui-ux-inspiration-polish`)
- **Date**: 2026-11-12
- **Branch / Commits**: `feature/ui-ux-inspiration-polish` (`f912264`)
- **Models Used**: Gemini 4 Argon
- **What Was Built**:
  - **Bundled Primary `Nunito` Font (`assets/fonts/Nunito-400.ttf`..`800.ttf`, `pubspec.yaml`, `lib/core/theme/enprive_theme.dart`)**:
    - Downloaded and bundled Google Fonts `Nunito` (`400`, `600`, `700`, `800`) as the primary font (`EnpriveTheme.primaryDisplayFontFamily = 'Nunito'`), paired with FontBase `Inter` (`secondaryFontBaseFamily`) for secondary body copy and `SourceSerif4` (`quoteFontFamily`) exclusively for verbatim policy quotes.
  - **Visual Audit & De-Noising Across All 6 Screens (referencing `.agents/skills/mobile-app-ui-design/SKILL.md` and `inspo-v2/`)**:
    - **Home & Navigation (`lib/main.dart`)**: Matched Brilliant `b01-welcome.png` + `x-family-splash.jpeg` + Monday `x-monday-home.jpeg`. Removed developer badge clutter (`NANO 4`, status chip rows, raw hash strings); introduced a spacious rounded-3xl hero stage with floating privacy icons, centered `Nunito` display headline, two tactile thumb-zone CTAs, a clean *Recently reviewed* card group, and a floating rounded pill bottom navigation dock (`_FloatingBottomNavDock`).
    - **Evidence Result Screen (`lib/screens/review_result_screen.dart`)**: Matched `x-learning-app.jpeg` (*Lesson Details*) + `b30-lesson-check.png`. Full-bleed state-tinted hero canvas with centered Deni in a soft translucent halo, curved white bottom sheet (`borderRadius: 32`), 3 pastel stat tiles (*Findings · Verified · OS Granted/Unverified*), clean finding cards, and a square bookmark button docked beside the primary CTA.
    - **Why This Finding Sheet (`lib/widgets/why_this_finding_sheet.dart`)**: Matched `b30-lesson-check.png`. Replaced 4 stacked numbered boxes with a single unified Evidence Work Card (status dot header, apricot-highlighted quote canvas, and 3 compact icon rows) plus a docked Deni + primary pill bottom bar.
    - **Receipts Screen (`lib/screens/receipts_screen.dart`)**: Matched `x-mynote.jpeg`. Toggleable search icon, soft flat filter pills (`All · Review · No concern`), and clean paper-note cards with pastel `Open receipt` / `Delete` action strips below each card.
    - **Settings Screen (`lib/screens/settings_screen.dart`)**: Matched `b19-permission-prime.png` + `b03-question-cards.png`. Deni peeks over the *Private analysis on this phone* card, followed by 3 soft B3 choice cards (`Simple · Balanced · Detailed`) and a minimal preferences group without raw API/DB filenames.
    - **Cloud Consent & Installed App Picker Sheets (`lib/widgets/cloud_consent_sheet.dart`, `lib/widgets/installed_app_picker_sheet.dart`)**: Applied B19 peeking-mascot layout and B3 sample app choice cards, removing developer benchmark/package-name clutter.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **13/13 tests passing**.
  - Hot-restarted live onto `emulator-5554`.

---

### Iteration 9 — Native Android `TextToSpeech` Voice Playback, Private Readiness Sheet & Accessibility (`feature/tts-and-readiness-flow`)
- **Date**: 2026-11-12
- **Branch / Commits**: `feature/tts-and-readiness-flow` (`0c97c04`)
- **Models Used**: Gemini 4 Argon
- **What Was Built**:
  - **Native Android `TextToSpeech` (`MainActivity.kt`, `AndroidManifest.xml`, `hybrid_ai_bridge.dart`)**:
    - Added `android.intent.action.TTS_SERVICE` query intent to `AndroidManifest.xml` for Android 11+ TTS service discovery.
    - Initialized local `TextToSpeech` in `MainActivity.kt` with automatic `Locale.US` / `Locale.KOREAN` switching and cleanup in `onDestroy()`.
    - Added `"speakText"` and `"stopSpeaking"` MethodChannel handlers and exposed `speakText()` / `stopSpeaking()` on `HybridAiBridge`.
    - Refined `"analyseText"` exception handling so `FirebaseAIOnDeviceNotAvailableException` maps cleanly to `status = "unavailable"` without noisy stack traces.
  - **Synced Voice Playback on `ReviewResultScreen` (`lib/screens/review_result_screen.dart`)**:
    - Added a top-bar circular speaker toggle button (*Brilliant B19 top sound icon pattern*) and tap-on-Deni voice trigger.
    - Synced playback with `DeniPose.listening` so Deni puts on the studio headset and animates the 5-bar live voice equalizer while reading the calibrated review summary aloud, stopping automatically on toggle or screen exit.
  - **Private Analysis Readiness Sheet (`lib/widgets/private_readiness_sheet.dart`, `lib/screens/settings_screen.dart`)**:
    - Built `PrivateReadinessSheet` (*Brilliant B19 + `x-welcome-gradient.jpeg` paper→teal bottom wash*) with peeking Deni, live `downloadOrCheckModel()` + `warmUpModel()` check, and honest local scanner fallback status.
  - **Accessibility & Open-Source Attribution (`THIRD_PARTY_NOTICES.md`, `test/widget_test.dart`)**:
    - Added `THIRD_PARTY_NOTICES.md` documenting `Nunito` (OFL-1.1), `Inter` (OFL-1.1 via FontBase), `Source Serif 4` (OFL-1.1), and Flutter/Firebase licenses.
    - Added a 200% text-scale (`TextScaler.linear(2.0)`) + reduced-motion (`disableAnimations: true`) widget test across tabs plus native TTS channel unit tests.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **15/15 tests passing**.
  - `cd android && ./gradlew compileDebugKotlin --no-daemon`: **BUILD SUCCESSFUL**.

---

### Iteration 10 — Guided 3-Step Onboarding (`B2` → `B3` → `B19`), 4-Segment Progress Card, Policy Link Input & Snapshot Provenance Sheet (`feature/onboarding-and-process-text-flow`)
- **Date**: 2026-11-13
- **Branch / Commits**: `feature/onboarding-and-process-text-flow`
- **Models Used**: Gemini 4 Argon
- **What Was Built**:
  - **3-Step Guided Onboarding Flow (`lib/screens/onboarding_flow_screen.dart`, `lib/services/storage/receipt_repository.dart`)**:
    - **Step 1 (`b02-koji-intro.png`)**: Minimalist centered `DeniAnimatedMascot(size: 132, pose: DeniPose.idle)` on warm paper canvas with subtle bottom gradient, bold `Nunito` headline (*"Hi, I'm Deni! I'll help you read privacy terms."*), non-certifying pledge subtitle, and full-width `Continue` CTA.
    - **Step 2 (`b03-question-cards.png`)**: 3-segment progress bar, Deni (`DeniPose.explaining`) beside *"How should I explain privacy terms?"*, and a 2×2 grid of soft `#F3F1EC` rounded-3xl choice cards (`Simple summary`, `Balanced explanation`, `Detailed clauses`, and `Show Deni / Text-only quiet mode`).
    - **Step 3 (`b19-permission-prime.png`)**: Deni (`DeniPose.celebrating`) peeking over the *Private by default on this phone* guarantee card with 3 icon rows (*On-device analysis first*, *App lists stay on phone*, *No silent cloud calls*) and `Get started` CTA.
    - Persisted `hasCompletedOnboarding` in `UserPreferencesRepository` and added a *"Meet Deni & setup guide"* row in `SettingsScreen` so users and judges can replay the flow anytime.
  - **4-Segment On-Device Analysis Progress Card (`lib/widgets/review_progress_sheet.dart`, `lib/main.dart`)**:
    - Built `ReviewProgressCard` (*Brilliant `b30-lesson-check.png` pattern*) displaying a 4-segment progress bar paired with plain-language step status (*Step 1–4: Fingerprinting snapshot → Reading clauses on-device → Verifying verbatim quotes → Comparing local Android permissions*) whenever a review is in flight.
  - **Policy Link / URL Input Mode (`lib/main.dart`)**:
    - Added a segmented **`Paste text` / `Policy link`** switcher inside the review modal (`_showPasteModal`) with one-tap classroom policy URL chips (`edutrack.example.edu/privacy` and `calmmath.example.org/privacy`) that tag the resulting receipt's `sourceLabel` with the URL.
  - **Reviewed Policy Snapshot & Provenance Sheet (`lib/screens/review_result_screen.dart`)**:
    - Tapping the top `EnpriveProvenanceChip` or *"View reviewed policy snapshot"* at the bottom of `ReviewResultScreen` opens a draggable sheet displaying the source label, timestamp, deterministic FNV-1a snapshot digest, and the full verbatim policy snapshot in `SourceSerif4` on `quoteSurface`.
- **Challenges & Fixes**:
  - *Challenge*: `EnpriveColors.tealSoft` was referenced in `onboarding_flow_screen.dart` and `review_progress_sheet.dart`, whereas the WCAG token in `enprive_colors.dart` is `EnpriveColors.chipOnDeviceBg`.
  - *Fix*: Updated both files to use `EnpriveColors.chipOnDeviceBg`.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **17/17 tests passing** (including new widget tests for `OnboardingFlowScreen` 3-step navigation and `ReviewProgressCard`).

---

### Iteration 10.1 — Plain-Language Explanation Copy Polish & App Picker `Material` Fix (`feature/onboarding-and-process-text-flow`)
- **Date**: 2026-11-13
- **Branch / Commits**: `feature/onboarding-and-process-text-flow`
- **Models Used**: Gemini 4 Argon + Gemini 4 Hydrogen
- **What Was Built**:
  - **Question-Aware & Human-Centered Explanation Copy (`review_coordinator.dart`, `onboarding_flow_screen.dart`, `settings_screen.dart`, `main.dart`)**:
    - Replaced generic AI-sounding fallback copy in `askDeniAboutFinding` with question-aware answers that directly respond to *"Can we turn this off or opt out?"*, *"What is still unknown here?"*, and *"What does this mean for my child?"*.
    - Rewrote deterministic finding titles, plain-language explanations, unknowns, onboarding steps (`Quick & plain`, `Balanced view`, `Full detail`, *Checked here first*, *Your apps stay yours*, *Never uploaded without asking*), Settings depth cards, and Deni pose dialogues into concise, direct parent/teacher language.
  - **Installed App Picker Surface Fix (`lib/widgets/installed_app_picker_sheet.dart`)**:
    - Wrapped the launchable app `ListTile` list in `Material(color: EnpriveColors.surface, borderRadius: BorderRadius.circular(24), clipBehavior: Clip.antiAlias)` to eliminate the Flutter `ListTile background color or ink splashes may be invisible` framework assertion during emulator testing.
  - **Responsive Top-Right Progress Bar Alignment (`lib/screens/onboarding_flow_screen.dart`, `lib/widgets/why_this_finding_sheet.dart`)**:
    - Moved the segmented onboarding progress bar to the top-right (`Alignment.centerRight`, capped at `maxWidth: 156` inside `Expanded`) with the `<` back button and `EN / 한국어` pill cleanly anchored on the left; aligned the `WhyThisFindingSheet` top bar `LinearProgressIndicator` (`maxWidth: 168`) to `Alignment.centerRight` as well.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **17/17 tests passing**.

---

### Iteration 10.2 — Single-Button `"Review on this phone"` Abstraction, On-Device `PiiRedactor` & App Check Hybrid Routing (`feature/onboarding-and-process-text-flow`)
- **Date**: 2026-11-13
- **Branch / Commits**: `feature/onboarding-and-process-text-flow`
- **Models Used**: Orchestrator (Argon)
- **What Was Built**:
  - **On-Device PII Placeholder Redactor (`lib/domain/privacy/pii_redactor.dart`, `test/pii_redactor_test.dart`)**:
    - Implemented deterministic `PiiRedactor.redact(...)` scrubbing emails (`[EMAIL]`), phone numbers (`[PHONE]`), IPv4 addresses (`[IP_ADDRESS]`), street addresses (`[ADDRESS]`), student/account IDs (`[ID]`), and labeled child/parent names (`[PERSON]`) strictly on-device before any cloud fallback, plus `isComprehensivePolicy(...)` detection (`> 1400` chars or `> 220` words).
  - **Seamless Hybrid Routing Behind Single `"Review on this phone"` Button (`lib/domain/review/review_coordinator.dart`, `lib/services/platform/hybrid_ai_bridge.dart`)**:
    - Simplified `_executePolicyReview` and `_showPasteModal` in `lib/main.dart` to a single **`Review on this phone`** action and removed step-by-step pipeline narration from `ReviewProgressCard` (`lib/widgets/review_progress_sheet.dart`).
    - Behind the scenes, `runPolicyReview` and `askDeniAboutFinding` try local `ONLY_ON_DEVICE` inference first; when on-device inference is unavailable or the policy contains comprehensive details, they replace personal details with placeholders on-device and send the scrubbed text via Firebase AI Logic `PREFER_ON_DEVICE` protected by App Check (`useLimitedUseAppCheckTokens = true`), with an automatic deterministic local clause-scan offline net and redacted-snapshot fallback citation matching.
  - **Debug + Play Integrity App Check Initialization (`android/app/src/main/kotlin/com/example/enprive/MainActivity.kt`)**:
    - Wired `DebugAppCheckProviderFactory` for debuggable builds and `PlayIntegrityAppCheckProviderFactory` for release builds alongside updated onboarding copy (`lib/screens/onboarding_flow_screen.dart`).
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **21/21 tests passing**.
  - `cd android && ./gradlew compileDebugKotlin --no-daemon`: **BUILD SUCCESSFUL**.

---

### Iteration 10.3 — Live Streaming Thoughts, Thought Signatures & Full Process-Step State (`feature/onboarding-and-process-text-flow`)
- **Date**: 2026-11-13
- **Branch / Commits**: `feature/onboarding-and-process-text-flow`
- **Models Used**: Orchestrator (Argon) + Execution model
- **What Was Built**:
  - **Verified Firebase AI Logic `18.2.0` Thinking & Streaming APIs (`android/app/src/main/kotlin/com/example/enprive/MainActivity.kt`)**:
    - Confirmed via `javap` on `firebase-ai-18.2.0-api.jar` that `GenerativeModel.generateContentStream(String)`, `GenerationConfig.Builder.thinkingConfig`, `ThinkingConfig.Builder` (`includeThoughts = true`, `thinkingLevel = ThinkingLevel.LOW`), `GenerateContentResponse.thoughtSummary`, and `TextPart` (`isThought`, `thoughtSignature`) are supported directly by the SDK.
    - Updated `MainActivity.kt` `"analyseText"` to stream via `model.generateContentStream(prompt)`, configure `thinkingConfig` (with clean fallback if `ONLY_ON_DEVICE` rejects thinking options), forward live `"onAnalysisStreamEvent"` updates to Dart, and return `thoughtSummary`, `thoughtSignature`, and `thoughtSignatures`.
  - **Hybrid Stream & Coordinator Process Trace (`lib/services/platform/hybrid_ai_bridge.dart`, `lib/domain/review/review_models.dart`, `lib/domain/review/review_coordinator.dart`)**:
    - Added `AnalysisStreamEvent` broadcast stream on `HybridAiBridge`, plus `processSteps`, `thoughtSummary`, and `thoughtSignature` persistence on `PolicyReviewReceipt` and `DeniExplanation`.
    - Updated `runPolicyReview` and `askDeniAboutFinding` to emit step-by-step live events covering local Nano checks, on-device PII redaction counts, Firebase App Check `PREFER_ON_DEVICE` streaming thoughts + thought signatures, offline deterministic fallback, and verbatim quote/permission matching.
  - **Shared Process & Thought UI (`lib/widgets/analysis_process_trace.dart`, `lib/widgets/review_progress_sheet.dart`, `lib/screens/review_result_screen.dart`, `lib/widgets/why_this_finding_sheet.dart`, `lib/main.dart`)**:
    - Built `AnalysisLiveProcessView` and `AnalysisSavedTraceCard` so parents/teachers see every live step, streaming `thoughtSummary`, and `thoughtSignature` token while reviewing, asking Deni, and inspecting saved review results.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **24/24 tests passing** (including new coordinator trace/thought propagation and `ReviewProgressCard` / `AnalysisSavedTraceCard` widget tests).
  - `cd android && ./gradlew compileDebugKotlin --no-daemon`: **BUILD SUCCESSFUL**.

---

### Iteration 10.4 — Production Home Screen Polish & Model-Neutral Process Copy (`feature/onboarding-and-process-text-flow`)
- **Date**: 2026-11-13
- **Branch / Commits**: `feature/onboarding-and-process-text-flow`
- **Models Used**: Orchestrator (Argon) + Execution model
- **What Was Built**:
  - **Removed Mascot State Card & Pose Switcher Buttons (`lib/main.dart`)**:
    - Removed the Home mascot speech bubble card, floating badges, `_cyclePose`, `_poseLabel`, `_poseDialogue`, and the `Welcome / Thinking / Explaining / Listening / Support / Complete` pose buttons.
    - Kept a clean editorial hero header and filled the Home tab with actionable content: **Try a sample app check** one-tap cards (**EduTrack Classroom** and **CalmMath Kids** backed by `PermissionComparator.demoEduTrackSnapshot` / `demoCalmMathSnapshot`) and a **What we check for** 3-row highlight card (**Exact policy quotes**, **Phone permission mismatches**, **Select text anywhere**).
  - **Removed Model-Specific `"Gemini Nano"` References from Process & Thought Labels (`android/app/src/main/kotlin/com/example/enprive/MainActivity.kt`, `lib/domain/review/review_coordinator.dart`, `lib/widgets/review_progress_sheet.dart`, `lib/widgets/why_this_finding_sheet.dart`)**:
    - Replaced technical model names in live process/thought UI labels with clear human copy (`"Reading policy text on this phone"`, `"Streaming reasoning & thought signature"`, `"Preparing privacy-scrubbed check"`, etc.).
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **24/24 tests passing**.
  - `cd android && ./gradlew compileDebugKotlin --no-daemon`: **BUILD SUCCESSFUL**.

---

### Iteration 10.5 — Richer Review Progress Card & Claude-Style Single-Line Thought Ticker (`feature/onboarding-and-process-text-flow`)
- **Date**: 2026-11-13
- **Branch / Commits**: `feature/onboarding-and-process-text-flow`
- **Models Used**: Orchestrator (Argon) + Execution model
- **What Was Built**:
  - **Pub.dev Motion & Shimmer Dependencies (`pubspec.yaml`, `pubspec.lock`)**:
    - Added `loading_animation_widget` (`^1.3.0`) and `shimmer` (`^4.0.0`) after inspecting `pub.dev` and `.agents/skills/mobile-app-ui-design/SKILL.md`.
  - **Claude-Style Single-Line Thought Ticker (`lib/widgets/analysis_process_trace.dart`)**:
    - Replaced the vertical checklist in `AnalysisLiveProcessView` with a single active ticker row powered by `LoadingAnimationWidget.staggeredDotsWave`, `Shimmer.fromColors`, and a vertical slide + fade `AnimatedSwitcher` that smoothly streams thought sentences (`thoughtSummary`) one line at a time before cycling to the next line.
    - Updated `AnalysisSavedTraceCard` to summarize the completed pipeline cleanly on one row alongside the step count badge, `thoughtSignature` pill, and expandable streamed thoughts.
  - **Richer Review Progress Surface (`lib/widgets/review_progress_sheet.dart`)**:
    - Upgraded `ReviewProgressCard` with tinted soft depth shadows, subtle accent border, `LoadingAnimationWidget.threeArchedCircle` leading indicator, shimmering subtitle (`Reviewing on this phone…`), and a rounded shimmer progress bar while respecting `MediaQuery.maybeDisableAnimationsOf`.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **24/24 tests passing**.
  - `cd android && ./gradlew compileDebugKotlin --no-daemon`: **BUILD SUCCESSFUL**.

---

### Iteration 10.6 — Official Flutter/Dart Skills & `animated_status_card` / `beautiful_timeline` UI Integration (`feature/onboarding-and-process-text-flow`)
- **Date**: 2026-11-13
- **Branch / Commits**: `feature/onboarding-and-process-text-flow`
- **Models Used**: Orchestrator (Argon) + Execution model
- **What Was Built**:
  - **Official Flutter & Dart Agent Skills (`AGENTS.md`, `.agents/AGENTS.md`, `.agents/skills/`)**:
    - Installed the official `flutter/agent-plugins` and `dart-lang/skills` bundles under `.agents/skills/` (`npx skills add flutter/agent-plugins --skill '*' --agent universal --yes` and `npx skills add dart-lang/skills --skill '*' --agent universal --yes`) and updated `AGENTS.md` + `.agents/AGENTS.md` to require inspecting them before every iteration.
  - **`pub.dev` Card & Timeline Dependencies (`pubspec.yaml`, `pubspec.lock`)**:
    - Added `animated_status_card` (`^0.0.1`) and `beautiful_timeline` (`^0.1.0`).
  - **Home Screen Upgrades (`lib/main.dart`)**:
    - Replaced `_HomeSampleCard` with responsive `AnimatedStatusCard` cards (`LayoutBuilder` + `MediaQuery.textScalerOf` / `MediaQuery.maybeDisableAnimationsOf`, stacking vertically when narrow or >1.35× text scale) for **EduTrack Classroom** and **CalmMath Kids**.
    - Replaced `_HomeHighlightRow` under **What we check for** with a themed vertical `BeautifulTimeline` (`IndicatorStyle.icon`, `LineStyle.gradient`, `NeverScrollableScrollPhysics`).
  - **Live Review & Saved Trace Upgrades (`lib/widgets/review_progress_sheet.dart`, `lib/widgets/analysis_process_trace.dart`)**:
    - Replaced the manual top header row in `ReviewProgressCard` with `AnimatedMiniStatusCard` while preserving the shimmer bar and Claude-style single-line `AnalysisLiveProcessView` ticker.
    - Added a static (`showAnimation: false`) `BeautifulTimeline` inside the expanded details view of `AnalysisSavedTraceCard` for completed review steps above saved streamed thoughts.
- **Challenges & Root-Cause Fixes**:
  - `beautiful_timeline`'s `TimelineThemeData` uses `lineGradientStart`, `lineGradientEnd`, `lineWidth`, and `spacingBetweenEvents` rather than `primaryColor`/`secondaryColor`/`connectorWidth`/`nodeSpacing`; aligned theme fields after inspecting the package source.
  - `BeautifulTimeline` schedules a staggered `80ms * index` `Future.delayed` timer when `showAnimation: true`; set `showAnimation: false` for saved historical traces in `AnalysisSavedTraceCard` and bumped the Home widget test pump to `250ms` in `test/widget_test.dart` so staggered entry timers settle cleanly before widget disposal.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **24/24 tests passing** (including 200% text scale and reduced-motion widget tests).
  - `cd android && ./gradlew compileDebugKotlin --no-daemon`: **BUILD SUCCESSFUL**.
  - `flutter build apk --debug` + `adb -s emulator-5554 install -r build/app/outputs/flutter-apk/app-debug.apk` + cold launch: **Complete (`Status: ok`)**.

---

### Iteration 10.7 — Remove `Show Deni companion` Preference & Default Deni Always On (`feature/onboarding-and-process-text-flow`)
- **Date**: 2026-11-13
- **Branch / Commits**: `feature/onboarding-and-process-text-flow`
- **Models Used**: Orchestrator (Argon) + Execution model
- **What Was Built**:
  - **Settings Screen (`lib/screens/settings_screen.dart`)**:
    - Removed `showDeni` / `onShowDeniChanged` parameters and removed the `SwitchListTile.adaptive` preference row (`Show Deni companion` / `Deni 캐릭터 표시`) from the **Preferences** card.
    - Rendered `DeniAnimatedMascot` above the private analysis status card unconditionally by default.
  - **Home, Receipts, Onboarding & Preferences Persistence (`lib/main.dart`, `lib/screens/receipts_screen.dart`, `lib/screens/onboarding_flow_screen.dart`, `lib/services/storage/receipt_repository.dart`)**:
    - Removed `showDeni` / `initialShowDeni` / `_showDeni` / `_keyShowDeni` flags across app state, `UserPreferencesSnapshot`, `UserPreferencesRepository`, `ReceiptsScreen`, and `OnboardingFlowScreen` (including removing the 4th `"Show Deni companion"` / `"Text-only quiet mode"` toggle tile from Onboarding step 1).
    - Deni now renders by default across Home hero, Receipts empty state, and Settings.
  - **Tests (`test/widget_test.dart`)**:
    - Verified `expect(find.text('Show Deni companion'), findsNothing)` in the Settings tab test and updated `OnboardingFlowScreen` test instantiation.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **24/24 tests passing**.
  - `cd android && ./gradlew compileDebugKotlin --no-daemon`: **BUILD SUCCESSFUL**.
  - `flutter build apk --debug` + `adb -s emulator-5554 install -r build/app/outputs/flutter-apk/app-debug.apk`: **Success**.

---

### Iteration 10.8 — Two-Tier Icon System (`lucide_icons_flutter` + Phosphor Duotone `iconify_flutter`) (`feature/onboarding-and-process-text-flow`)
- **Date**: 2026-11-13
- **Branch / Commits**: `feature/onboarding-and-process-text-flow`
- **Models Used**: Gemini 4 Hydrogen
- **What Was Built**:
  - **Pub.dev Dependencies (`pubspec.yaml`, `pubspec.lock`)**:
    - Added `lucide_icons_flutter` (`^4.0.3`) and `iconify_flutter` (`^0.0.7`) and removed `material_symbols_icons` (`4.2960.0`) after verifying zero remaining `Symbols.` references across `lib/` and `test/`.
  - **Reusable Duotone SVG Wrapper (`lib/widgets/enprive_duotone_icon.dart`)**:
    - Added `EnpriveDuotoneIcon` (`ExcludeSemantics` + `Center` + `Iconify`) so Phosphor Duotone SVGs keep exact centered sizing inside fixed-size pastel containers.
  - **Two-Tier Icon Migration Across Screens & Widgets**:
    - **Phosphor Duotone SVGs (`Ph.*_duotone`)** for focal badges, status tiles, finding categories, provenance chips, onboarding guarantees/cards, Settings depth cards, and sheet headers (`lib/main.dart`, `lib/widgets/enprive_provenance_chip.dart`, `lib/screens/review_result_screen.dart`, `lib/screens/settings_screen.dart`, `lib/screens/onboarding_flow_screen.dart`, `lib/widgets/why_this_finding_sheet.dart`, `lib/widgets/installed_app_picker_sheet.dart`, `lib/widgets/cloud_consent_sheet.dart`, `lib/widgets/private_readiness_sheet.dart`).
    - **Geometric Stroke Icons (`LucideIcons` / `LucideIcons500`)** for `IconData`-typed package widgets (`AnimatedStatusCard`, `AnimatedMiniStatusCard`, `BeautifulTimeline`), floating bottom navigation dock (`house`, `receiptText`, `slidersHorizontal`), search/close/chevron/bookmark/trash actions, and process/permission rows (`lib/main.dart`, `lib/screens/receipts_screen.dart`, `lib/screens/review_result_screen.dart`, `lib/widgets/review_progress_sheet.dart`, `lib/widgets/analysis_process_trace.dart`, `lib/screens/onboarding_flow_screen.dart`, `lib/screens/settings_screen.dart`, `lib/widgets/installed_app_picker_sheet.dart`, `lib/widgets/why_this_finding_sheet.dart`, `lib/widgets/cloud_consent_sheet.dart`, `lib/widgets/private_readiness_sheet.dart`).
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **24/24 tests passing**.
  - `cd android && ./gradlew compileDebugKotlin --no-daemon`: **BUILD SUCCESSFUL**.
  - `flutter build apk --debug` + `adb -s emulator-5554 install -r build/app/outputs/flutter-apk/app-debug.apk` + cold launch: **Complete (`Status: ok`)**.

---

### Iteration 10.9 — 12-Language Local + Cloud Gemini Support, Onboarding Step 0 Copy & 4-Stage Milestone `ReviewProgressCard` (`feature/onboarding-and-process-text-flow`)
- **Date**: 2026-11-13
- **Branch / Commits**: `feature/onboarding-and-process-text-flow`
- **Models Used**: Orchestrator (Gemini 4 Argon / Hydrogen)
- **What Was Built**:
  - **12-Language Local & Cloud Gemini Localization (`lib/l10n/enprive_languages.dart`, `lib/l10n/app_*.arb`, `lib/widgets/language_picker_sheet.dart`)**:
    - Configured full UI `.arb` bundles (`untranslated_messages.json == {}`), generated `AppLocalizations` delegates, Android TTS BCP-47 locale tags (`resolveBcp47Locale`), and Cloud/On-Device Gemini response-language prompts (`languageDisplayName`) across all 12 requested languages: **English (`en`), Korean (`ko`), Spanish (`es`), French (`fr`), German (`de`), Arabic (`ar` with automatic RTL), Japanese (`ja`), Chinese (`zh`), Hindi (`hi`), Portuguese (`pt`), Italian (`it`), and Russian (`ru`)**.
    - Added `EnpriveLanguagePickerSheet` accessible from Home AppBar, Onboarding top bar, and Settings; updated `HybridAiBridge.analyseText` and `ReviewCoordinator` (`runPolicyReview`, `askDeniAboutFinding`, `buildDeterministicLocalReceipt`) to forward `languageCode` and use `intentHint` for language-independent fallback questions while strictly requiring verbatim source-language `quote` substrings for `EvidenceValidator`.
    - Removed hardcoded `isKorean` branches across `lib/main.dart`, `lib/screens/receipts_screen.dart`, `lib/screens/settings_screen.dart`, `lib/screens/review_result_screen.dart`, `lib/widgets/enprive_provenance_chip.dart`, `lib/widgets/private_readiness_sheet.dart`, `lib/widgets/cloud_consent_sheet.dart`, `lib/widgets/installed_app_picker_sheet.dart`, `lib/widgets/why_this_finding_sheet.dart`, and `lib/widgets/analysis_process_trace.dart`, and switched alignment properties to `AlignmentDirectional.centerStart` / `EdgeInsetsDirectional` for Arabic RTL.
  - **First Onboarding Screen Copy (`lib/screens/onboarding_flow_screen.dart`, `lib/l10n/app_*.arb`)**:
    - Replaced Step 0 intro content with *"Hi, I'm Deni. 👋"*, *"Let's make app privacy easier to understand."*, the two-paragraph explanation card, and the *"Know what you're agreeing to."* footer badge, localized across all 12 languages.
  - **Improvised 4-Stage Milestone `ReviewProgressCard` (`lib/widgets/review_progress_sheet.dart`)**:
    - Built a two-layer progress card with overlapping 3-badge source icons top-right, a dark capsule 4-step milestone stepper (`Read → Privacy Guard → Analyze → Verify Quotes`) with animated rounded connectors, single-line live streaming reasoning ticker bottom-left, and localized tabular `"X of 4"` counter (`progressStepCounter`) bottom-right.
- **Challenges & Root-Cause Fixes**:
  - Moved `resolveBcp47Locale` and `languageDisplayName` out of the `setMethodCallHandler` `when` block in `android/app/src/main/kotlin/com/example/enprive/MainActivity.kt` into class-level `private fun` helpers so Kotlin compiled cleanly.
  - Replaced `pumpAndSettle()` with explicit `pump(...)` + `dragUntilVisible` in `test/widget_test.dart` for `OnboardingFlowScreen` and `ReviewProgressCard` because `DeniAnimatedMascot` runs continuous ambient breathing animations.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **27/27 tests passing** (including 12-language bundle & `HybridAiBridge`/`ReviewCoordinator` propagation test, Onboarding picker + Arabic RTL test, and 4-step `ReviewProgressCard` stage + 200% text-scale + RTL test).
  - `cd android && ./gradlew compileDebugKotlin --no-daemon`: **BUILD SUCCESSFUL**.
  - `flutter build apk --debug` + `adb -s emulator-5554 install -r build/app/outputs/flutter-apk/app-debug.apk` + launch (`com.example.enprive/.MainActivity`): **Success**.

---

### Iteration 11 — Editorial Brand Splash Screen, Onboarding Step 0 Card Removal & `ip-as-logo` Icon Skill Setup (`feature/splash-and-deni-icon`)
- **Date**: 2026-11-13
- **Branch / Commits**: `feature/splash-and-deni-icon` (branched from `feature/onboarding-and-process-text-flow` @ `24c880a`, uncommitted working tree)
- **Models Used**: Orchestrator (Gemini 4 Argon / Hydrogen)
- **What Was Built**:
  - **Editorial Brand Splash Screen (`lib/screens/splash_screen.dart`, `lib/main.dart`, 12 `.arb` files)**:
    - Added `EnpriveSplashScreen` on warm paper (`#FAF8F5`) displaying bold **`enprive`** (`Nunito` w800) with the centered quote **`"Know what you're agreeing to"`** (`SourceSerif4` w600, localized via `splashQuote` across all 12 `.arb` languages), calm 520ms entrance respecting `disableAnimations`, tap-to-dismiss, and automatic cross-fade transition into `HomeScreen`.
    - Deferred first-run onboarding trigger and pending `PROCESS_TEXT` / `SEND` handling cleanly until the splash finishes (skipping fast when an external text-share intent arrives).
    - Updated native Android (`values/colors.xml`, `drawable/splash_blank.xml`, `drawable/launch_background.xml`, `drawable-v21/launch_background.xml`, `values/styles.xml`, `values-night/styles.xml`, `values-v31/styles.xml`, `values-night-v31/styles.xml`) and iOS (`ios/Runner/Base.lproj/LaunchScreen.storyboard`) launch backgrounds to seamless warm paper (`#FAF8F5`) with empty Android 12+ icon drawable to prevent a double logo/flash on cold start.
  - **Onboarding Step 0 Card Removal (`lib/screens/onboarding_flow_screen.dart`)**:
    - Removed the entire explanation body card container, inner paragraphs, and footer badge from `_buildStep0Intro`, keeping only the animated Deni mascot (`DeniPose.idle`), **"Hi, I'm Deni. 👋"**, and **"Let's make app privacy easier to understand."**.
  - **Deni App Icon Skill Installation (`.agents/skills/ip-as-logo/`)**:
    - Installed `s1dashu/ip-as-logo-skill` via `npx -y skills@latest add s1dashu/ip-as-logo-skill`.
    - Designed 3 Deni Concept C directions (`A` Classic Protective Pebble, `B` Warm Shielded Curio, `C` Storybook Companion; 2 IP colors + 1 solid background color, lower-left emergence) and paused before generation per `SKILL.md` governance while awaiting user confirmation to run the 6-candidate (`A1`–`C2`) batch with `image-generator`.
- **Challenges & Root-Cause Fixes**:
  - Re-applied `lib/main.dart` and `test/widget_test.dart` splash wiring after an open IDE editor buffer overwrote the earlier edits; confirmed persistence via test count reaching `28/28` including `EnpriveSplashScreen` tests.
  - Added both `values-v31/styles.xml` and `values-night-v31/styles.xml` on Android so `values-night` does not override Android 12+ splash background properties in dark system theme.
- **Verification**:
  - `flutter gen-l10n`: **Success**.
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **28/28 tests passing** (`EnpriveSplashScreen` localization + tap dismissal, `EnpriveApp` splash-to-home flow, 200% text scale + reduced motion, and card-free Onboarding Step 0).
  - `cd android && ./gradlew compileDebugKotlin --no-daemon`: **BUILD SUCCESSFUL**.
  - `flutter build apk --debug` + `adb -s emulator-5554 install -r build/app/outputs/flutter-apk/app-debug.apk` + launch (`com.example.enprive/.MainActivity`): **Success**.

---

### Iteration 12 — Deni `ip-as-logo` App Icon (`A1` + Dark Smile), Adaptive Launcher Packaging & Home AppBar Logo (`feature/splash-and-deni-icon`)
- **Date**: 2026-11-13
- **Branch / Commits**: `feature/splash-and-deni-icon` (uncommitted working tree ready for review/commit)
- **Models Used**: Orchestrator (Gemini 4 Argon / Hydrogen) + workspace `image-generator` subagents (`ip-as-logo`)
- **What Was Built**:
  - **6-Candidate `ip-as-logo` Exploration & Final `A1` + Smile Variant**:
    - Generated all 6 independent `1024 × 1024` candidates (`A1`, `A2`, `B1`, `B2`, `C1`, `C2`) emerging upright from the lower-left using 2 IP colors + 1 solid background color per candidate via parallel `image-generator` subagents.
    - User selected **`A1`** (Oceanic Teal pebble + Deep Ink Navy blunt folded cap on Warm Paper Cream `#F1ECDC`–`#F4EDDD`) and requested adding a small dark curved smile (`deni_pebble_a1_smile_1794582990774.jpg`).
  - **Cross-Platform App Icon Packaging**:
    - Packaged `assets/images/enprive_logo.png` (`512 × 512`) and declared `assets/images/` in `pubspec.yaml`.
    - Generated all 15 iOS `AppIcon.appiconset` PNGs (`20px` through `1024px`) matching `Contents.json`.
    - Generated Android legacy `mipmap-{mdpi,hdpi,xhdpi,xxhdpi,xxxhdpi}/ic_launcher.png` (`48px`–`192px`) and API 26+ Android Adaptive Icons (`mipmap-anydpi-v26/ic_launcher.xml`, `ic_launcher_round.xml`, `values/colors.xml` `enprive_icon_bg = #F1ECDC`, `android:roundIcon` in `AndroidManifest.xml`, and `mipmap-*/ic_launcher_foreground.png`).
  - **Home Screen AppBar Brand Mark (`lib/main.dart`, `test/widget_test.dart`)**:
    - Replaced the old teal shield placeholder (`Ph.shield_check_duotone`) in `HomeScreen`'s `AppBar` with a crisp `34 × 34` rounded square rendering `assets/images/enprive_logo.png` (`excludeFromSemantics: true` + subtle `EnpriveColors.ink` `0.12` alpha border).
    - Extended `test/widget_test.dart` to verify `AppBar` renders `AssetImage('assets/images/enprive_logo.png')`.
- **Challenges & Root-Cause Fixes**:
  - Pixel-bounds inspection on `deni_pebble_a1_smile` (`minY = 0.122`, `maxX = 0.890`) showed an unpadded full-bleed `108dp` adaptive foreground would clip the cap peak and right brim inside Android's `66–72dp` circular mask. Fixed by using `scale = 0.72` centered placement with `CLAMP_TO_EDGE` border extension for `ic_launcher_foreground.png`, preserving both seamless lower-left teal bleed and unclipped face/cap inside Pixel Launcher circles.
  - Replaced an initial `EnpriveColors.border` reference in `lib/main.dart` with `EnpriveColors.ink.withValues(alpha: 0.12)` per `lib/core/theme/enprive_colors.dart`.
- **Verification**:
  - `flutter pub get`: **Success**.
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **28/28 tests passing** (including Home `AppBar` `AssetImage` assertion).
  - `cd android && ./gradlew compileDebugKotlin --no-daemon`: **BUILD SUCCESSFUL** (21s).
  - `flutter build apk --debug` + `adb -s emulator-5554 install -r build/app/outputs/flutter-apk/app-debug.apk` + live Pixel 9 visual checks (`emulator_home.png` AppBar + `emulator_launcher.png` circular launcher icon): **Verified & clean**.
- **Next Immediate Action & Recommended Model**:
  - Commit and push `feature/splash-and-deni-icon` (excluding untracked local `.docx` / scratch assets) and merge PR into `main`.
  - Recommended Model: **Gemini 4 Argon / Hydrogen**.

---

### Iteration 13 — Read-Only AI Prompt Management, Server Prompt Templates & Remote Config Investigation (`docs/architecture/`)
- **Date**: 2026-11-13
- **Branch / Commits**: `feature/splash-and-deni-icon` (read-only investigation; deliverables written strictly under `docs/architecture/`, zero app code or Firebase project changes)
- **Models Used**: Architectural Investigator (Gemini)
- **What Was Built**:
  - Audited entire Flutter (`lib/`, `pubspec.yaml`, `test/`), iOS (`ios/Runner/`), and Android native Kotlin (`android/app/src/main/kotlin/com/example/enprive/MainActivity.kt`, `build.gradle.kts`, `AndroidManifest.xml`, compiled `firebase-ai-18.2.0-api.jar` bytecode via `javap`) implementation against `docs/*.docx` and live official Firebase documentation.
  - Authored four architecture deliverables:
    1. `docs/architecture/ai-prompt-management-investigation.md` (12-area inventory table with 5-tier status classifications, code-vs-docs discrepancies, Server Prompt Templates compatibility & IAM/logging findings, and Remote Config parameter audit).
    2. `docs/architecture/ai-prompt-management-architecture.md` (target hybrid/cloud Mermaid architecture diagrams, Kotlin-over-Dart SDK decision, `LocalPromptRegistry`, Dotprompt contracts & split translation templates, 4-layer Deni model, 10-category/10-metric evaluation harness, and 9-column before-and-after table).
    3. `docs/architecture/ai-prompt-migration-plan.md` (Phases A–G roadmap, rejected/deferred alternatives, and 7-question Final Decision Report).
    4. `docs/architecture/scout-discover.md` (comprehensive consolidated Scout & Discovery dossier unifying all codebase facts, SDK/bytecode findings, architecture design, evaluation harness, migration roadmap, and Final Decision Report).
- **Key Investigation Findings**:
  - **`firebase-ai:18.2.0` Bytecode Ready**: Native Kotlin already bundles `TemplateGenerativeModel`, `TemplateChat`, `TemplateTool`, and `UsageMetadata`; `pubspec.yaml` contains zero Firebase plugins.
  - **Consent Regression**: `ReviewCoordinator.runPolicyReview` & `askDeniAboutFinding` currently escalate silently via `PiiRedactor.redact` + `PREFER_ON_DEVICE` (`cloudConsent: true`), leaving `CloudConsentSheet` unused (must be fixed in Phase A before cloud templates).
  - **Firebase Constraints**: Server Prompt Templates are Public Preview, cloud-only (no Gemini Nano/hybrid/`LiveGenerativeModel`, no enum-list output schemas), and project-wide `"template-only mode"` must remain **OFF** (`403` conflict with hybrid `GenerativeModel`); Cloud Logging prompt-body exclusion filter (`resource.type="firebasevertexai.googleapis.com/Client"`) is also required.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **28/28 tests passing** (no code modified).
- **Next Immediate Action & Recommended Model**:
  - User/team review of `docs/architecture/ai-prompt-migration-plan.md` before authorizing Phase A (`CloudConsentSheet` restoration & `InferenceSource.offlineDeterministic`) or Phase B/C (`LocalPromptRegistry` + `enprive-finding-explanation-cloud-v1-0-0` POC).
  - Recommended Model for Phase A/B/C Kotlin+Dart implementation: **Gemini 4 Argon** or **Claude Opus 5.5**.

---

### Iteration 14 — Phase A: Privacy Boundary Restoration (`feature/phase-a-privacy-boundary`)
- **Date**: 2026-11-13
- **Branch / Base Commit**: `feature/phase-a-privacy-boundary` (branched from `feature/splash-and-deni-icon` @ `4bbdc28`)
- **What Was Built**:
  - **Eliminated Silent Cloud Escalation & Wired Per-Check Consent Gate**:
    - Removed automatic `cloudConsent: true` / `PREFER_ON_DEVICE` escalations in `ReviewCoordinator.runPolicyReview` and `ReviewCoordinator.askDeniAboutFinding` (`lib/domain/review/review_coordinator.dart`). Unconsented comprehensive policies (`PiiRedactor.isComprehensivePolicy`) and unavailable/failed `ONLY_ON_DEVICE` checks now pause with `ReviewExecutionResult.requiresConsentChoice` / `DeniExplanation.requiresConsentChoice` (containing scrubbed `redactedPreview` and `consentReason`).
    - Explicitly consented cloud executions pass `requestedMode: 'ONLY_IN_CLOUD'`; PII redaction (`PiiRedactor.redact`) applies strictly for data minimization after consent and preview scrubbing, never as a substitute for consent.
    - Hardened `HybridAiBridge.analyseText` (`lib/services/platform/hybrid_ai_bridge.dart`) to reject non-`ONLY_ON_DEVICE` modes immediately in Dart with `CLOUD_CONSENT_REQUIRED` when `cloudConsent == false`.
    - Wired `CloudConsentSheet.show` (`lib/widgets/cloud_consent_sheet.dart`) into both Home/policy review (`lib/main.dart`) and Deni finding explanation (`lib/widgets/why_this_finding_sheet.dart`), resetting `_isCloudReviewInFlight = false` cleanly on completion and enforcing per-check consent (`cloudConsentGrantedForSession: false`).
  - **Provenance & Localization Fidelity (`OFFLINE_DETERMINISTIC` & `UNKNOWN`)**:
    - Added `InferenceSource.offlineDeterministic` plus shared `parseInferenceSource(String? raw)` (`lib/widgets/enprive_provenance_chip.dart`) and amber theme tokens `chipOfflineFg` / `chipOfflineBg` (`lib/core/theme/enprive_colors.dart`).
    - Added `chipOfflineDeterministic` across all 12 `.arb` files (`lib/l10n/app_{en,ar,de,es,fr,hi,it,ja,ko,pt,ru,zh}.arb`) and regenerated `lib/l10n/app_localizations*.dart`.
    - Updated `ReviewCoordinator` deterministic fallbacks and `PolicyReviewReceipt.fromJson` (`lib/domain/review/review_models.dart`) so offline clause/finding scans record `InferenceSource.offlineDeterministic` and unrecognized/`UNKNOWN`/missing provenance maps to `InferenceSource.locationUnavailable`.
  - **Native Android Kotlin Consent & Provenance Guard (`MainActivity.kt`, `HybridAiPolicy.kt`)**:
    - Extracted testable `HybridAiPolicy` (`android/app/src/main/kotlin/com/example/enprive/HybridAiPolicy.kt`) and enforced `HybridAiPolicy.isRequestPermitted`, `resolveInferenceMode`, `shouldAttachOnDeviceConfig` (omits `OnDeviceConfig` when `ONLY_IN_CLOUD`), and `mapInferenceSource` (`UNKNOWN` when unestablished) in `MainActivity.kt` while keeping `useLimitedUseAppCheckTokens = true`.
    - Added `testImplementation("junit:junit:4.13.2")` in `android/app/build.gradle.kts` and unit tests in `android/app/src/test/kotlin/com/example/enprive/HybridAiPolicyTest.kt`.
  - **Layout Overflow Fixes & Regression Tests**:
    - Fixed `WhyThisFindingSheet` row overflows via `Wrap`, widened `HomeScreen` `AnimatedStatusCard` non-stacked `cardHeight` from `208.0` to `218.0`, and wrapped `EnpriveTactileButton` label row in `FittedBox(fit: BoxFit.scaleDown)` with horizontal padding (`lib/widgets/enprive_tactile_button.dart`).
    - Added unit and widget regression tests across `test/review_coordinator_test.dart`, `test/receipt_repository_test.dart`, and `test/widget_test.dart`.
- **Requirement #8 Investigation — Cloud Logging Prompt/Response Retention**:
  - Host environment has no `gcloud` CLI installed (`gcloud: not found`), `firebase` is not on default `PATH`, and cached `firebase-tools` (`15.36.0`) exposes no Cloud Logging or Firebase AI Monitoring inspection subcommands (`--help` checked). Project `.firebaserc` points to `enprive-hybrid-ai` and `firebase.json` is `{}`.
  - Live Google Cloud Logging `_Default` sink exclusion filter (`resource.type="firebasevertexai.googleapis.com/Client"`) and AI Monitoring trace capture settings remain unverified from this host and must be checked in Google Cloud Console / Firebase Console prior to cloud template rollout.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **36/36 tests passed**.
  - `cd android && ./gradlew :app:testDebugUnitTest --rerun-tasks`: **BUILD SUCCESSFUL**, `HybridAiPolicyTest` **5/5 passed, 0 skipped, 0 failed**. (Note: unfiltered `./gradlew testDebugUnitTest` earlier hit third-party `:shared_preferences_android:testDebugUnitTest` `SharedPreferencesTest > classMethod` Java 17 vs Robolectric SDK 36 failure outside app test scope.)
  - `flutter build apk --debug`: **Built `build/app/outputs/flutter-apk/app-debug.apk`** cleanly.
- **Next Immediate Action & Recommended Model**:
  - Stop at Phase A boundary; review changes and verify live GCP/Firebase Cloud Logging exclusion filter + physical Android AICore/Gemini Nano hardware before authorizing Phase B (no Server Prompt Templates or Remote Config added yet).
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

### Iteration 15 — Phase A Closure Review & Hardening (`feature/phase-a-privacy-boundary`)
- **Date**: 2026-11-13
- **Branch / Base Commit**: `feature/phase-a-privacy-boundary` (uncommitted working tree atop `4bbdc28`)
- **What Was Audited & Fixed**:
  - **1. Explicit `InferenceSource.unknown` Provenance State**:
    - Replaced the mapping of `'UNKNOWN'` / missing / unrecognized inference sources from `InferenceSource.locationUnavailable` to explicit `InferenceSource.unknown` across `lib/widgets/enprive_provenance_chip.dart` (`InferenceSource.unknown`, `parseInferenceSource`, and chip rendering), `lib/domain/review/review_models.dart` (`DeniExplanation.requiresConsentChoice`), and `lib/domain/review/review_coordinator.dart` (`_buildInsufficientReceipt`), while preserving legacy `'LOCATION_UNAVAILABLE'` / `'locationUnavailable'` deserialization.
    - Added `"chipUnknown"` (`"Processing source unknown"`) across all 12 `.arb` files (`lib/l10n/app_{en,ar,de,es,fr,hi,it,ja,ko,pt,ru,zh}.arb`) and regenerated `lib/l10n/app_localizations*.dart` via `flutter gen-l10n`.
  - **2. Displayed vs. Submitted Scrubbed Payload Correspondence**:
    - Identified a closure defect in `lib/widgets/cloud_consent_sheet.dart` where `previewSnippet` truncated scrubbed payloads at `180` characters (`maxLines: 3, overflow: TextOverflow.ellipsis`) even though full `redactedText` was submitted to `ONLY_IN_CLOUD`.
    - Removed the 180-character truncation and rendered the full `scrubbedPreview` inside a bounded scrollable `SelectableText` container (`maxHeight: 160`); trimmed `compositeInput` components in `ReviewCoordinator.askDeniAboutFinding` so displayed text in `CloudConsentSheet` matches `args['text']` submitted to `ONLY_IN_CLOUD` character-for-character (verified programmatically in `test/review_coordinator_test.dart` and `test/widget_test.dart`).
  - **3. Consent Flow Re-Entrancy & Single-Cloud-Call Guards**:
    - Added `_isConsentSheetOpen` re-entrancy guards in both `HomeScreen._executePolicyReview` (`lib/main.dart`) and `WhyThisFindingSheet._askDeni` (`lib/widgets/why_this_finding_sheet.dart`), and disabled `DeniAnimatedMascot.onTap` while `_isAskingDeni || _isConsentSheetOpen` so double-taps cannot queue duplicate consent dialogs or cloud calls when choosing "Use cloud for this check".
  - **4. Regression Tests & Full Diff/Gradle Audit**:
    - Updated `test/receipt_repository_test.dart`, `test/review_coordinator_test.dart`, and `test/widget_test.dart` to assert `InferenceSource.unknown`, legacy `locationUnavailable` deserialization, full untruncated `CloudConsentSheet` rendering (`> 200` chars), exact equality between displayed preview and submitted `ONLY_IN_CLOUD` payload, and single-call cloud execution.
    - Confirmed zero skipped tests, no weakened privacy assertions, no unintended Gradle dependency/toolchain changes (only `junit:junit:4.13.2` `testImplementation` in `android/app/build.gradle.kts`), and zero Gemini Nano mislabeling on deterministic fallbacks.
- **Verification**:
  - `flutter gen-l10n`: **Exited 0**.
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **36/36 tests passed** (`0` failed, `0` skipped).
  - `cd android && ./gradlew :app:testDebugUnitTest --rerun-tasks`: **BUILD SUCCESSFUL**, `HybridAiPolicyTest`: **5/5 passed, 0 skipped, 0 failed**.
  - `flutter build apk --debug`: **Built `build/app/outputs/flutter-apk/app-debug.apk` cleanly**.
- **Next Immediate Action & Recommended Model**:
  - Complete live GCP Cloud Logging audit (`enprive-hybrid-ai`) and physical-device verification checklist before Phase A sign-off or Phase B authorization.
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

### Iteration 16 — Phase A `generateContentStream` Retry Defect Remediation (`feature/phase-a-privacy-boundary`)
- **Date**: 2026-11-14
- **Branch / Base Commit**: `feature/phase-a-privacy-boundary` (preserving all pre-existing uncommitted Phase A working-tree changes atop `4bbdc28`)
- **What Was Fixed**:
  - **Root Cause**: In `android/app/src/main/kotlin/com/example/enprive/MainActivity.kt`, `collectStream(preferThoughts)` wrapped its cloud stream invocation in a generic `catch (e: Exception)` block checking `if (preferThoughts && !isUnavailable && !hasAnyOutput)`. Because `isUnavailable` only matched `"NotAvailable"` / `"not available"`, every other pre-output exception — including HTTP 429 (`QuotaExceededException`), Airplane-mode/DNS failures, App Check failures, auth errors, timeouts, cancellations, and generic model errors — fell through to `collectStream(false)` and triggered a second `generateContentStream(prompt)` invocation (36 native streaming attempts across 18 failed consented bursts).
  - **Upfront Thinking Configuration & Single-Invocation Enforcement (`HybridAiPolicy.kt`, `MainActivity.kt`)**:
    - Added `HybridAiPolicy.ThinkingPolicyDecision`, `HybridAiPolicy.supportsThinkingLevel`, `HybridAiPolicy.resolveThinkingPolicy`, `HybridAiPolicy.SingleGenerationGuard`, and `HybridAiPolicy.executeSingleGenerationAttempt` in `android/app/src/main/kotlin/com/example/enprive/HybridAiPolicy.kt`.
    - Resolved `thinkingConfig` compatibility strictly **before** submitting any request (`ENABLE_THINKING_LEVEL` only for `InferenceMode.ONLY_IN_CLOUD` with supported Gemini 3+ text models such as `gemini-3.8-flash`; omitted up front when optional on on-device/hybrid or non-Gemini-3 models; rejected preflight when `requireThinking = true` and compatibility cannot be established).
    - Replaced `MainActivity.kt`'s `try { collectStream(preferThoughts) } catch (...) { collectStream(false) }` retry loop with a single-attempt call through `HybridAiPolicy.executeSingleGenerationAttempt`, propagating failures cleanly once with `inferenceSource = "UNKNOWN"` and `status = "failed"` / `"unavailable"` (plus clean rethrow when `CancellationException` occurs on an inactive coroutine scope).
  - **Regression Coverage (`HybridAiPolicyTest.kt`, `test/review_coordinator_test.dart`)**:
    - Expanded `HybridAiPolicyTest.kt` to **13 JVM unit tests** (`0` real Firebase calls) asserting exact model-generation invocation counts (`1` on success, HTTP 429 quota, Airplane mode/DNS, App Check failure, auth/timeout/cancellation/generic errors, or unexpected backend thinking rejection; `0` on cancelled consent or strict preflight rejection).
    - Expanded `test/review_coordinator_test.dart` (`ReviewCoordinator Hybrid & Evidence Tests`) verifying `1` native bridge call without silent retry on HTTP 429, Airplane mode, App Check, unsupported thinking config, and generic errors (recording `InferenceSource.offlineDeterministic`, never `InferenceSource.onDevice`), `1` call on cloud success (`InferenceSource.inCloud`), and `0` cloud calls on cancelled consent / offline fallback.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **38/38 passed** (`0` failed, `0` skipped).
  - `cd android && ./gradlew :app:testDebugUnitTest --rerun-tasks`: **BUILD SUCCESSFUL**, `HybridAiPolicyTest`: **13/13 passed, 0 failed, 0 skipped**.
  - `flutter build apk --debug`: **Built `build/app/outputs/flutter-apk/app-debug.apk` cleanly**.
- **Next Immediate Action & Recommended Model**:
  - Complete physical Android verification of single-attempt cloud quota/network behavior while preserving Phase A privacy/UI boundaries before Phase B.
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

### Iteration 17 — Retry Remediation Edge-Case Audit (`feature/phase-a-privacy-boundary`)
- **Date**: 2026-11-14
- **Branch / Base Commit**: `feature/phase-a-privacy-boundary` (preserving all pre-existing uncommitted Phase A working-tree changes atop `4bbdc28`)
- **What Was Audited & Fixed**:
  - **1. Unconditional `CancellationException` Propagation (Kotlin & Dart)**:
    - Confirmed the prior `if (e is CancellationException && !isActive) throw e` check in `MainActivity.kt` could swallow child-operation or `withTimeout` (`TimeoutCancellationException`) cancellation while the parent `lifecycleScope` coroutine remained active, misclassifying cancellation as an ordinary `"failed"` error eligible for deterministic fallback.
    - Added `HybridAiPolicy.TerminalFailureInfo` and `HybridAiPolicy.executeSingleOperation(...)` in `android/app/src/main/kotlin/com/example/enprive/HybridAiPolicy.kt`, and wired `MainActivity.kt` through `executeSingleOperation(...)` so **every** `CancellationException` invokes `onCancel` (sending `result.error("CANCELLED", ...)` via `NonCancellable + Dispatchers.Main` when no reply has been submitted yet) and unconditionally rethrows **before** `catch (e: Exception)` error mapping.
    - Added `HybridOperationCancelledException` in `lib/services/platform/hybrid_ai_bridge.dart` so native `'CANCELLED'` / `'CANCELED'` / cancellation error codes throw and propagate directly out of `HybridAiBridge.analyseText` and `ReviewCoordinator` (`runPolicyReview`, `askDeniAboutFinding`) without becoming `InferenceSource.offlineDeterministic` fallbacks or triggering a second cloud request. Added clean `on HybridOperationCancelledException` state reset handlers in `lib/main.dart` and `lib/widgets/why_this_finding_sheet.dart`.
  - **2. Per-Operation `SingleGenerationGuard` Lifetime & Concurrency**:
    - Confirmed `SingleGenerationGuard` is instantiated per call (`guard: SingleGenerationGuard = SingleGenerationGuard()`) inside `HybridAiPolicy.executeSingleGenerationAttempt(...)` with zero Activity-wide or global singleton state.
    - Verified via JVM tests (`HybridAiPolicyTest.kt`) that concurrent duplicate entry (8 threads racing via `CountDownLatch`) allows strictly `1` execution and rejects `7`, sequential duplicate entry rejects the 2nd attempt, and independent sequential/concurrent operations do not block one another (`test/review_coordinator_test.dart` also verifies independent sequential cloud operations).
  - **3. Thinking Configuration Compatibility (`gemini-3.8-flash` & `OMIT_THINKING_CONFIG`)**:
    - Verified `MainActivity.kt` uses `HybridAiPolicy.CLOUD_THINKING_LEVEL` (`ThinkingLevel.LOW`, never unsupported `ThinkingLevel.MINIMAL`) for `gemini-3.8-flash` in `ONLY_IN_CLOUD`.
    - Renamed `ThinkingPolicyDecision.DISABLE_THINKING_CONFIG` to `ThinkingPolicyDecision.OMIT_THINKING_CONFIG` (reflecting that Gemini 3.x models always use dynamic thinking and omitting explicit `thinkingConfig` does not disable thinking) and added `HybridAiPolicy.isThinkingLevelSupported(modelName, thinkingLevel)` enforcing upfront rejection of `ThinkingLevel.MINIMAL` on `gemini-3.8*` / `gemini-3.7*`.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **39/39 passed** (`0` failed, `0` skipped).
  - `cd android && ./gradlew :app:testDebugUnitTest --rerun-tasks --console=plain`: **BUILD SUCCESSFUL**, `HybridAiPolicyTest`: **15/15 passed, 0 failed, 0 skipped**.
  - `flutter build apk --debug`: **Built `build/app/outputs/flutter-apk/app-debug.apk` cleanly**.
- **Next Immediate Action & Recommended Model**:
  - Complete manual physical Android device & GCP Cloud Logging audit for Phase A sign-off (Phase B not started).
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

### Iteration 18 — Material 3 Rebrand Audit, Supplemental M3E/HCT Evaluation & Deni LOD Specification (`feature/phase-a-privacy-boundary`)
- **Date**: 2026-11-14
- **Branch / Base Commit**: `feature/phase-a-privacy-boundary` (read-only design audit & architecture evaluation atop `4bbdc28` + uncommitted Iterations 14–17)
- **What Was Investigated & Specified**:
  - **1. Full Material 3 Design-System Audit & 14-Screen Emulator Capture (`enprive-m3-design-system-audit.md`)**:
    - Audited `lib/core/theme/enprive_colors.dart`, `lib/core/theme/enprive_theme.dart`, `lib/main.dart`, all 5 screens, and all 11 widgets; captured 14 live Android emulator (`sdk_gphone64_arm64`) screenshots across Onboarding, Home, InstalledAppPickerSheet, PasteModal, CloudConsentSheet, ReviewResultScreen, WhyThisFindingSheet (Ask Deni), ReceiptsScreen, and SettingsScreen.
    - Identified core UX/theme bottlenecks: `ReviewResultScreen` requires ~600dp of scrolling before Finding #1; `WhyThisFindingSheet` renders streamed answers below the fold without collapsing the static clause box or scrolling into view; 268 static `EnpriveColors.*` references bypass `Theme.of(context)`; and `DeniAnimatedMascot` renders full-size external floating props at `48–64dp`.
  - **2. Supplemental `material_3_expressive` (`1.2.1`), `material_color_utilities` (`0.13.0`), and Design Skills Evaluation (`enprive-m3e-and-mascot-specification.md`)**:
    - Inspected `material_3_expressive` (`1.2.1`) and `material_color_utilities` (`0.13.0`) against Flutter `3.47.9` / Dart `3.13.7`, plus the `charliesbot/android-design` and `hamen/material-3-skill` references and all 8 visual inspiration files in `mobile ui and ux inspration/`.
    - Approved **Option A**: Native Flutter Material 3 (`package:flutter/material.dart`) + Custom `ThemeExtension`s (`EnpriveSemanticColors`, `EnpriveSurfaceTokens`, `EnpriveMotionTokens`, `EnpriveTypographyExtension`) + Direct `material_color_utilities` HCT palettes & `Blend.harmonize`, avoiding a global `package:material_ui` migration.
    - Specified the **3-Tier Deni LOD Architecture** (`LOD 1: 48–64dp` compact, `LOD 2: 68–112dp` standard companion, `LOD 3: 116dp+` hero) for **Concept C (The Protective Pebble with Paper Tab)** with strict non-certification visual trust guardrails.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **39/39 passed**.
  - `cd android && ./gradlew :app:testDebugUnitTest --console=plain`: **BUILD SUCCESSFUL**, `HybridAiPolicyTest`: **15/15 passed**.
- **Next Immediate Action & Recommended Model**:
  - Commit the verified Phase A + Audit baseline (`Iterations 14–18`) on `feature/phase-a-privacy-boundary`, branch `feature/m3-expressive-rebrand`, and execute **Stage 0 — Material 3 Expressive Proof of Concept**.
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

### Iteration 19 — Stage 0 Material 3 Expressive (`material_3_expressive: 1.2.1`) Proof of Concept, Namespace Bridge & Deni 3-Tier LOD (`feature/m3-expressive-rebrand`)
- **Date**: 2026-11-14
- **Branch / Base Commit**: `feature/m3-expressive-rebrand` (branched from `feature/phase-a-privacy-boundary` commit `c902d16`)
- **Active Model**: **Claude Opus 5.5 / Gemini 4 Argon**
- **Mandatory Skills & Inspiration Referenced**:
  - `charliesbot/android-design` (`.agents/skills/android-design/SKILL.md` + `theming.md`, `components.md`, `layout.md`, `android-conventions.md`)
  - `hamen/material-3-skill` (`.agents/skills/material-3/SKILL.md` + 6 reference files)
  - `.agents/skills/svg-mascot-animator/SKILL.md` & `.agents/skills/mobile-app-ui-design/SKILL.md`
  - All 8 visual inspiration boards in `mobile ui and ux inspration/` (untracked per `AGENTS.md` Rule 2.3)
- **What Was Built**:
  - **1. Dependencies (`pubspec.yaml`)**:
    - Added `material_3_expressive: 1.2.1` (exact pin), `material_color_utilities: ^0.13.0`, and `material_ui: ^1.11.0`.
  - **2. M3E Theme Architecture & Dual-Namespace Bridge (`lib/core/theme/enprive_m3e_theme.dart`, `lib/core/theme/enprive_theme.dart`, `lib/core/theme/enprive_tokens.dart`)**:
    - Built `EnpriveM3ETheme` with complete 44-role `M3EColorScheme`s for Light ("Warm Archival Paper" `#FAF7F2` / `#FFFFFF`) and Dark ("Obsidian Ceramic Slate" `#0C1116` / `#141C23`), dual-scale `M3ETypography` (`baseline` + `emphasized` with `Nunito` brand and `Inter` plain typefaces), and configured `M3ECardTheme`, `M3EButtonTheme`, `M3EAppBarTheme`, and `M3ENavigationBarTheme`.
    - Built `EnpriveM3EBridgeScope` synchronizing `M3ETheme`, `modern.Theme`, `MaterialUiCompatibilityBridge`, `legacy.Theme` (with `EnpriveSemanticColors`, `EnpriveSurfaceTokens`, `EnpriveMotionTokens`, and `EnpriveTypographyExtension`), and `legacy.ScaffoldMessenger`.
    - Created `EnpriveM3ETheme.localizationsDelegates` combining `AppLocalizations.delegate`, `...modern.GlobalMaterialLocalizations.delegates`, and `legacy_l10n.Global*Localizations.delegate` for full 13-locale + RTL (`ar`) support.
  - **3. Deni 3-Tier LOD System (`lib/widgets/deni_animated_mascot.dart`)**:
    - Implemented `DeniLodTier` (`compact` `48–64dp`, `standard` `68–112dp`, `hero` `116dp+`) with automatic `resolveTierForSize(size)`, dark-mode luminous teal rim-lighting, and non-certification star particles for `celebrating`.
  - **4. Root App Shell & Stage 0 Proof-of-Concept Screen (`lib/main.dart`, `lib/screens/design_system_preview_screen.dart`, `lib/screens/settings_screen.dart`, `lib/services/storage/receipt_repository.dart`)**:
    - Migrated `EnpriveApp` in `lib/main.dart` to `M3EMaterialApp` + `EnpriveM3EBridgeScope` with persisted `ThemeMode` (`system`, `light`, `dark`) in `UserPreferencesRepository`.
    - Built `EnpriveM3EStage0App` and `DesignSystemPreviewScreen` showcasing `M3EAppBar.top`, `M3ESegmentedButton`, `M3ESearchBar`, asymmetric Bento posture grid (`M3EProgressIndicator.linearWavy` + `M3ELoadingIndicator`), Deni `52dp`/`84dp`/`144dp` LODs with `M3EChip` pose toggles, `M3EList` + `M3EListItem` segmented containment, `Q1` verbatim quote card, `M3EButtonGroup`, `M3EButton.filled`, `M3EBottomSheet.show`, and `M3ENavigationBar`.
- **Challenges & Root-Cause Fixes**:
  - **Decoupled Localization Delegates in `M3EMaterialApp`**: `modern.MaterialApp` (`package:material_ui`) requires `modern.GlobalMaterialLocalizations.delegates` (`material_ui` + `cupertino_ui`); fixed by spreading `...modern.GlobalMaterialLocalizations.delegates` in `EnpriveM3ETheme.localizationsDelegates`.
  - **`M3ELoadingIndicator` Spec Size Range Assertion**: `M3ELoadingIndicator` asserts `size in 24.0..240.0`; standardized compact inline indicator size to `28dp`.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **46/46 passed (100%)**.
  - `flutter build apk --debug`: **Built `build/app/outputs/flutter-apk/app-debug.apk` cleanly**; verified live Light & Dark screenshots on `emulator-5554`.
- **Next Immediate Action & Recommended Model**:
  - Execute **Stage 1 — Full Token & Reusable M3E Component System** on `feature/m3-expressive-rebrand`.
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

### Iteration 20 — Stage 1 Reusable Enprive M3E Domain Components & Shared System Widget Migration (`feature/m3-expressive-rebrand`)
- **Date**: 2026-11-14
- **Branch / Base Commit**: `feature/m3-expressive-rebrand` (atop Stage 0 commit `255ad51`)
- **Active Model**: **Claude Opus 5.5 / Gemini 4 Argon**
- **Mandatory Skills & Inspiration Referenced**:
  - `charliesbot/android-design` (`SKILL.md`, `components.md`, `layout.md`, `theming.md`)
  - `hamen/material-3-skill` (`SKILL.md`, `component-catalog.md`, `typography-and-shape.md`, `color-system.md`)
  - All 8 visual inspiration boards in `mobile ui and ux inspration/`
- **What Was Built**:
  - **1. Reusable Enprive M3E Domain Components (`lib/widgets/m3e/`)**:
    - `EnpriveEditorialHeader` (`lib/widgets/m3e/enprive_editorial_header.dart`): Two-tone editorial headline (`onSurface` primary line + `onSurfaceVariant` secondary line) with optional overline and trailing action slot.
    - `EnpriveBentoPostureCard` (`lib/widgets/m3e/enprive_bento_posture_card.dart`): Asymmetric 2-column Bento grid with provenance pill, oversized tabular numeral (`tabularMetricLarge`), `M3EProgressIndicator.linearWavy` (respecting reduced-motion), and stacked right semantic tiles with `M3ELoadingIndicator` (`28dp` morphing polygon).
    - `EnpriveFindingM3ECard` (`lib/widgets/m3e/enprive_finding_m3e_card.dart`): Segmented/standalone finding card with circular tabular index badge (`01`, `02`), AAA-contrasted semantic severity pill, deterministic `QUOTE MATCHED` vs `UNVERIFIED` badge, `SourceSerif4` italic quote callout, `SHA-256` digest preview, and tactile `M3EButton.tonal` `"Ask Deni · Why this matters"` action.
    - `EnpriveCollapsibleQuoteBox` (`lib/widgets/m3e/enprive_collapsible_quote_box.dart`): Animated collapsible policy quotation & `SHA-256` box that automatically collapses to a 1-line bar when `autoCollapseTrigger` fires (keeping streamed Deni responses above the fold).
    - `EnpriveSegmentedM3EGroup` (`lib/widgets/m3e/enprive_segmented_m3e_group.dart`): Reusable `M3EList` + `M3EListItem` segmented containment wrapper (`20dp` outer corners, `4dp` inner seam corners, `3dp` gap).
    - `EnpriveDeniStageCard` (`lib/widgets/m3e/enprive_deni_stage_card.dart`): Companion card pairing `DeniAnimatedMascot` at any of the 3 LOD tiers (`52dp`, `84dp`, `144dp`) with calibrated guidance and action strip.
    - `enprive_m3e_components.dart` (`lib/widgets/m3e/enprive_m3e_components.dart`): Barrel export for all reusable M3E domain components.
  - **2. Shared System & Trace Widget M3E Migration (`lib/widgets/`)**:
    - Migrated `lib/widgets/analysis_process_trace.dart` (`AnalysisLiveProcessView` & `AnalysisSavedTraceCard`), `lib/widgets/review_progress_sheet.dart` (`ReviewProgressCard`), `lib/widgets/private_readiness_sheet.dart` (`PrivateReadinessSheet`), and `lib/widgets/language_picker_sheet.dart` (`EnpriveLanguagePickerSheet`) from static `EnpriveColors.*`, `BeautifulTimeline`, and `LoadingAnimationWidget` to `M3ETheme.of(context)`, `Enprive*` `ThemeExtension` tokens, `M3ECard`, `M3ELoadingIndicator`, and `EnpriveRadii.groupedCardRadius`.
  - **3. Stage 1 Widget Test Suite (`test/theme_and_deni_lod_test.dart`)**:
    - Added full Light & Dark mode widget verification for all 6 `lib/widgets/m3e/` components plus `ReviewProgressCard` and `AnalysisSavedTraceCard`.
- **Challenges & Root-Cause Fixes**:
  - **`M3ECard` Tap Parameter Name**: `M3ECard` uses `onPressed:` rather than `onTap:`; aligned all interactive `M3ECard` wrappers to `onPressed:`.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **47/47 passed (100%)**.
- **Next Immediate Action & Recommended Model**:
  - Proceed to **Stage 2 — Core Entry, Home & Input Flows** (`EnpriveMainShell`, `OnboardingScreen`, `HomeScreen`, `InstalledAppPickerSheet`, `PastePolicyModal`, `CloudConsentSheet`) after user review of Stage 1.
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

### Iteration 21 — Stage 2 Core Entry, Home & Input Flows M3E Migration (`feature/m3-expressive-rebrand`)
- **Date**: 2026-11-14
- **Branch / Base Commit**: `feature/m3-expressive-rebrand` (atop Stage 1 commit `a5820c2`)
- **Active Model**: **Claude Opus 5.5 / Gemini 4 Argon**
- **Mandatory Skills & Inspiration Referenced**:
  - `charliesbot/android-design` (`SKILL.md`, `components.md`, `layout.md`, `theming.md`, `android-conventions.md`)
  - `hamen/material-3-skill` (`SKILL.md`, `component-catalog.md`, `typography-and-shape.md`, `color-system.md`)
  - `.agents/skills/svg-mascot-animator/SKILL.md` & `.agents/skills/mobile-app-ui-design/SKILL.md`
  - All 8 visual inspiration boards in `mobile ui and ux inspration/` (never staged or committed per `AGENTS.md` Rule 2.3)
- **What Was Built**:
  - **1. Resilient M3E Theme Resolution (`lib/core/theme/enprive_m3e_theme.dart`)**:
    - Added `EnpriveM3ETheme.of(BuildContext context)` which returns `M3ETheme.maybeOf(context)` when inside `M3EMaterialApp` / `EnpriveM3EBridgeScope` and falls back to Enprive's `lightThemeData` or `darkThemeData` based on `Theme.of(context).brightness` when screens are pumped inside standalone `MaterialApp` test harnesses.
  - **2. Splash & Onboarding Flows (`lib/screens/splash_screen.dart`, `lib/screens/onboarding_flow_screen.dart`)**:
    - Migrated `EnpriveSplashScreen` to `EnpriveM3ETheme.of(context)`, `context.enpriveSurfaces`, and `context.enpriveType.policyQuotation` (removing all static `EnpriveColors.*`).
    - Migrated `OnboardingFlowScreen` to `EnpriveM3ETheme.localizationsDelegates` + `EnpriveM3EBridgeScope`, `DeniAnimatedMascot` across all 3 LOD tiers (`136dp` Hero on Step 0, `56dp` Compact on Step 1, and `92dp` Standard `celebrating` on Step 2), a 2x2 Bento `M3ECard` choice grid (`_M3EGridChoiceCard`), and an `M3ECard` local-privacy readiness card.
  - **3. Home Screen, Paste Modal & Floating M3E Navigation Dock (`lib/main.dart`)**:
    - Migrated `HomeScreen` to `EnpriveM3ETheme.of(context)`, `DeniAnimatedMascot` (`size: 144`, Hero LOD), two-column asymmetric `_SampleAppM3EBentoCard` (`M3ECard` with `tabularMetricLarge` counters), `_WhatWeCheckSegmentedGroup` (`EnpriveRadii.groupedCardRadius` segmented containment with `01`/`02`/`03` tabular index badges), and `M3ECard` `Recently reviewed` summary.
    - Migrated `_showPasteModal` to `M3ESegmentedButton<bool>` (`Paste text` vs `Policy link`) and `M3EChip` sample URL chips (`EduTrack URL`, `CalmMath URL`).
    - Upgraded `_FloatingBottomNavDock` with an M3E `secondaryContainer` active pill indicator (`BorderRadius.circular(999)`) and adaptive `BoxConstraints(minHeight: 68)` so 200% text scaling (`textScaleFactor = 2.0`) renders with zero overflow.
    - Removed `AnimatedStatusCard`, `BeautifulTimeline`, and all static `EnpriveColors.*` references from `lib/main.dart`.
  - **4. Installed App Picker & Cloud Consent Sheet (`lib/widgets/installed_app_picker_sheet.dart`, `lib/widgets/cloud_consent_sheet.dart`)**:
    - Migrated `InstalledAppPickerSheet` to `M3ECard` sample classroom cards (`EduTrack`, `CalmMath`), `M3ESearchBar`, `M3ELoadingIndicator(size: 36)`, `DeniAnimatedMascot` empty state (`size: 64`, `DeniPose.thinking`), and `EnpriveRadii.groupedCardRadius` segmented installed apps list.
    - Migrated `CloudConsentSheet` to `EnpriveM3ETheme.of(context)`, `DeniAnimatedMascot` (`size: 84`, `DeniPose.support`), `M3ECard` (`surfaces.quoteSurface`) with untruncated `SelectableText` in `typeExt.policyQuotation`, and dynamic semantic tokens.
- **Challenges & Root-Cause Fixes**:
  - **200% Text Scale (`textScaleFactor = 2.0`) Overflow in `_FloatingBottomNavDock`**: Fixed `height: 68` overflowed by `2.0px` at 200% text scale; replaced fixed height with `constraints: const BoxConstraints(minHeight: 68)` and `mainAxisSize: MainAxisSize.min`.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **48/48 passed (100%)**.
  - `flutter build apk --debug`: **Built and installed `app-debug.apk` on `emulator-5554`**; verified live Light & Dark screenshots (`stage2_01` through `stage2_06`).
- **Next Immediate Action & Recommended Model**:
  - Proceed to **Stage 3 — Review Result, Ask Deni (`WhyThisFindingSheet`), Receipts & Settings** (`ReviewResultScreen`, `WhyThisFindingSheet`, `ReceiptsScreen`, `SettingsScreen`) after user review of Stage 2.
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

### Iteration 22 — Stage 3 Review Result, Ask Deni (`WhyThisFindingSheet`), Receipts & Settings M3E Migration (`feature/m3-expressive-rebrand`)
- **Date**: 2026-11-14
- **Branch / Base Commit**: `feature/m3-expressive-rebrand` (atop Stage 2 commit `cddb45a`)
- **Active Model**: **Claude Opus 5.5 / Gemini 4 Argon**
- **Mandatory Skills & Inspiration Referenced**:
  - `charliesbot/android-design` (`SKILL.md`, `components.md`, `layout.md`, `theming.md`, `android-conventions.md`)
  - `hamen/material-3-skill` (`SKILL.md`, `component-catalog.md`, `typography-and-shape.md`, `color-system.md`)
  - `.agents/skills/svg-mascot-animator/SKILL.md` & `.agents/skills/mobile-app-ui-design/SKILL.md`
  - All 8 visual inspiration boards in `mobile ui and ux inspration/` (never staged or committed per `AGENTS.md` Rule 2.3)
- **What Was Built**:
  - **1. Standalone Test Harness Bridge (`lib/core/theme/enprive_m3e_theme.dart`)**:
    - Added `EnpriveM3EBridgeScope.ensure(BuildContext context, {required Widget child})` so screens and modal bottom sheets rendered inside standalone `MaterialApp` test harnesses automatically mount `M3ETheme`, `modern.Theme`, and `MaterialUiCompatibilityBridge` with zero overhead when already inside `M3EMaterialApp`.
  - **2. Review Result Screen (`lib/screens/review_result_screen.dart`)**:
    - Migrated `ReviewResultScreen` from static `EnpriveColors.*` to `EnpriveM3ETheme.of(context)`, `context.enpriveSemantics`, `context.enpriveSurfaces`, and `context.enpriveType`.
    - Upgraded the state-tinted hero stage with Deni Standard LOD (`84dp`), AAA semantic state pill (`semantics.reviewRecommended`, `semantics.noConcern`, `semantics.insufficientEvidence`), and `m3e.typography.emphasized.headlineMedium`.
    - Replaced `_PastelStatTile` with `_M3EStatTile` (`M3ECard` with `tabularMetricLarge` counters), `_CleanFindingCard` with segmented `_M3EFindingCard` (`M3ECard` + `EnpriveRadii.groupedCardRadius` + `SourceSerif4` italic quote callout), and `_CleanPermissionListCard` with `_M3EPermissionListCard` (`M3ECard`).
    - Upgraded `_showSnapshotReceiptSheet` with `M3ECard` metadata (`typeExt.sha256Hash`) and `M3ECard` policy snapshot (`typeExt.policyQuotation`).
  - **3. Ask Deni Sheet (`lib/widgets/why_this_finding_sheet.dart`)**:
    - Migrated `WhyThisFindingSheet` to `EnpriveM3EBridgeScope.ensure`, `M3EProgressIndicator.linearWavy` (with reduced-motion fallback), unified `M3ECard` evidence work card, auto-collapsible `SourceSerif4` policy quote stage (`_isQuoteCollapsed`), `M3ECard` live process & answer cards, and Deni Compact LOD (`56dp`) docked bar.
  - **4. Receipts Archive Screen (`lib/screens/receipts_screen.dart`)**:
    - Migrated `ReceiptsScreen` to `M3ESearchBar`, `M3EChip` filter chips (`All · Review · No concern`), and `_M3EReceiptCard` (`M3ECard` with AAA state badge, `SourceSerif4` summary, `EnpriveProvenanceChip`, and AAA-contrasted `semantics.inCloud` / `semantics.highConcern` action strip).
  - **5. Settings Screen (`lib/screens/settings_screen.dart`)**:
    - Removed remaining `EnpriveColors.*` references, upgraded the Deni companion status card to `M3ECard`, and converted the `Preferences` group to segmented `M3ECard` containment (`EnpriveRadii.groupedCardRadius`).
- **Challenges & Root-Cause Fixes**:
  - **`ListTile` Material Ancestor Assertion inside `M3ECard`**: Because `M3ECard` paints its background via a `DecoratedBox`/`modern.Material`, placing a `legacy.ListTile` directly inside `M3ECard` triggered Flutter's `ListTile` splash visibility assertion. Fixed by wrapping `entry.value` inside `Material(color: Colors.transparent, borderRadius: radius, clipBehavior: Clip.antiAlias, ...)` inside each segmented `M3ECard`.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **49/49 passed (100%)**.
  - `flutter build apk --debug`: **Built and installed `app-debug.apk` on `emulator-5554`**; verified live Light & Dark screenshots (`stage3_01` through `stage3_06`).
- **Next Immediate Action & Recommended Model**:
  - Proceed to **Stage 4 — Full Legacy Cleanup, Final Accessibility/Locale Verification & Rebrand Sign-off** after user review of Stage 3.
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

### Iteration 23 — Stage 4 Full Legacy Cleanup, Final Accessibility/Locale Verification & Rebrand Sign-off (`feature/m3-expressive-rebrand`)
- **Date**: 2026-11-14
- **Branch / Base Commit**: `feature/m3-expressive-rebrand` (atop Stage 3 commit `93bea44`)
- **Active Model**: **Claude Opus 5.5 / Gemini 4 Argon**
- **Mandatory Skills & Inspiration Referenced**:
  - `charliesbot/android-design` (`SKILL.md`, `components.md`, `layout.md`, `theming.md`, `android-conventions.md`)
  - `hamen/material-3-skill` (`SKILL.md`, `component-catalog.md`, `typography-and-shape.md`, `color-system.md`)
  - `.agents/skills/svg-mascot-animator/SKILL.md` & `.agents/skills/mobile-app-ui-design/SKILL.md`
  - All 8 visual inspiration boards in `mobile ui and ux inspration/` (never staged or committed per `AGENTS.md` Rule 2.3)
- **What Was Built**:
  - **1. Legacy UI Dependency Cleanup (`pubspec.yaml` & `pubspec.lock`)**:
    - Removed unused legacy third-party UI dependencies (`loading_animation_widget: ^1.3.0`, `animated_status_card: ^0.0.1`, `beautiful_timeline: ^0.1.0`) from `pubspec.yaml` now that all progress indicators, status cards, and process timelines are rendered with `material_3_expressive: 1.2.1` (`M3EProgressIndicator`, `M3ECard`, and `AnalysisProcessTrace`).
  - **2. Static Architectural Boundary Audit (`test/theme_and_deni_lod_test.dart`)**:
    - Added an automated static source-code audit test verifying that **zero** `.dart` files in `lib/` outside `lib/core/theme/` and `lib/widgets/deni_animated_mascot.dart` (mascot SVG vector palette) import `enprive_colors.dart` or reference `EnpriveColors.*`.
  - **3. 200% Text Scaling, Reduced Motion & Arabic RTL Dark-Mode Verification (`test/theme_and_deni_lod_test.dart`)**:
    - Added end-to-end Stage 4 accessibility and localization widget tests verifying `ReviewResultScreen` and `ReceiptsScreen` at `TextScaler.linear(2.0)`, `disableAnimations: true`, and `Locale('ar')` (RTL) in Dark Mode (`ThemeMode.dark`) with zero layout overflows or exceptions.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **51/51 passed (100%)**.
- **Next Immediate Action & Recommended Model**:
  - Complete M3E Rebrand (`Stages 0–4`) ready for final review, PR creation, or merge into `feature/phase-a-privacy-boundary` / `main`.
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

### Iteration 24 — Custom Material 3 Expressive Tactile Card Family & Full Screen Migration (`feature/m3-expressive-rebrand`)
- **Date**: 2026-11-14
- **Branch / Base Commit**: `feature/m3-expressive-rebrand` (atop commit `b9c83a9`)
- **Active Model**: **Claude Opus 5.5 / Gemini 4 Argon**
- **Mandatory Skills & Inspiration Referenced**:
  - `charliesbot/android-design` (`SKILL.md`, `components.md` single-action card rule & zero internal card scrolling, `layout.md`, `theming.md` Screen Check Light + Dark parity)
  - `hamen/material-3-skill` (`SKILL.md`, `component-catalog.md`, `typography-and-shape.md`, `color-system.md`)
  - `.agents/skills/mobile-app-ui-design/SKILL.md` (Bento asymmetric composition, tabular metric hierarchy, optical nested icon wells, dual-cue selection)
  - `.agents/skills/flutter-add-widget-test/SKILL.md` & `.agents/skills/dart-run-static-analysis/SKILL.md`
  - Visual inspiration boards under `mobile ui and ux inspration/` (kept uncommitted per `AGENTS.md` Rule 2.3)
- **What Was Built**:
  - **1. Shared Material Tactile Card Foundation (`lib/widgets/m3e/enprive_material_card_surface.dart`)**:
    - Built `EnpriveCardVariant` (`elevated`, `tonal`, `archival`, `outlined`, `selected`) and `EnpriveMaterialCardSurface` wrapping real `M3ECard` inside a crisp `1.5dp`/`2.0dp` outline + solid `0dp`-blur bottom tactile lip (`topMargin + currentLip == restingLip` for zero layout jump), press-state corner tightening (`-5dp`), harmonized lip shading (`resolveLipColor`), and full `MediaQuery.maybeDisableAnimationsOf(context)` reduced-motion compliance.
  - **2. Bespoke Typed Card Components (`lib/widgets/m3e/`)**:
    - Added `EnpriveBentoChoiceCard` (`lib/widgets/m3e/enprive_bento_choice_card.dart`) & `.compactOption`: tactile Bento option card and 3-up compact selector with optional `metricHighlight`, optical nested icon squircle, soft corner watermark icon, trailing action/check circle, and dual-cue selection.
    - Added `EnpriveMetricTileCard` (`lib/widgets/m3e/enprive_metric_tile_card.dart`): `tabularMetricLarge` counter, whispering label, optical icon well, and bottom posture progress bar.
    - Added `EnpriveQuoteCard` (`lib/widgets/m3e/enprive_quote_card.dart`): Warm Paper / Obsidian Slate archival evidence card using `Stack` + `PositionedDirectional` rounded inset bookmark spine (`3.5dp`), `contextWindow` clause highlight or `SelectableText` with zero internal scroll views, and `Flexible` SHA-256 footer pill.
    - Added `EnpriveCompanionCard` (`lib/widgets/m3e/enprive_companion_card.dart`) & updated `EnpriveDeniStageCard`: supports `EnpriveCompanionLayout.inline` (alcove) and `.peeking` (top-edge overlap) with `DeniAnimatedMascot`.
    - Added `EnpriveReceiptCard` (`lib/widgets/m3e/enprive_receipt_card.dart`): posture header strip, `EnpriveProvenanceChip`, tabular timestamp/source meta, summary, and footer strip with `M3EButton.tonal` Open + `48×48dp` danger-tinted Delete button.
    - Upgraded `EnpriveFindingM3ECard`, `EnpriveCollapsibleQuoteBox`, `EnpriveBentoPostureCard`, `EnpriveSegmentedCardTile` / `EnpriveSegmentedM3EGroup` (`22dp` outer / `6dp` inner radii, `4dp` gap, zero horizontal `Divider` lines), and exported all 12 modules via `lib/widgets/m3e/enprive_m3e_components.dart`.
  - **3. Full Screen, Sheet & Catalog Migration**:
    - Migrated all card surfaces across `lib/main.dart`, `lib/screens/review_result_screen.dart`, `lib/screens/receipts_screen.dart`, `lib/screens/settings_screen.dart`, `lib/screens/onboarding_flow_screen.dart` (upgraded Step 2 depth selection to a balanced `2+1` asymmetric Bento layout), `lib/widgets/installed_app_picker_sheet.dart`, `lib/widgets/cloud_consent_sheet.dart` (removed inner scrollable quote box in favor of direct `EnpriveQuoteCard(selectable: true)` inside the sheet scroll container), `lib/widgets/why_this_finding_sheet.dart`, `lib/widgets/private_readiness_sheet.dart`, `lib/widgets/review_progress_sheet.dart`, `lib/widgets/analysis_process_trace.dart`, and added Section 5 (`Custom Material 3 Expressive Card Family`) to `lib/screens/design_system_preview_screen.dart`.
  - **4. Dedicated Custom Card Test Suite (`test/m3e_custom_cards_test.dart`)**:
    - Added 5 widget tests verifying tactile lip depression, corner radius morphing, reduced motion, dual-cue selection across Light/Dark, Dark + 200% text scale + Arabic RTL rendering on Metric/Quote/Companion/Receipt cards, `EnpriveFindingM3ECard` single-action assertion (`onTapCard` XOR `onAskDeni`), and segmented `22dp`/`6dp` corner radii.
- **Challenges & Root-Cause Fixes**:
  - **1. Outer `AnimatedContainer` vs `M3ECard` Internal Container**: `EnpriveMaterialCardSurface` composes an outer `AnimatedContainer` tactile shell around `M3ECard` (which itself renders an internal `AnimatedContainer`); scoped widget test finders via `find.descendant(..., matching: find.byType(AnimatedContainer)).first`.
  - **2. `M3ELoadingIndicator` Sizing & Intrinsic Conflict**: `M3ELoadingIndicator` enforces outer bounds in `24.0–240.0` and rejects unconstrained `IntrinsicHeight`; wrapped indicator in explicit `SizedBox(width: 24, height: 24)` inside `EnpriveBentoPostureCard` and replaced `IntrinsicHeight` archival spines in `EnpriveQuoteCard`, `EnpriveCollapsibleQuoteBox`, `EnpriveFindingM3ECard`, and `WhyThisFindingSheet` with `Stack` + `PositionedDirectional`.
  - **3. Visual Polish from Live Emulator Screen Check**: Live screenshot inspection caught slight outer-corner spine pinching on rounded quote boxes, vertical 3-line pill stacking on `EnpriveFindingM3ECard`, and an orphan half-width grid cell on Onboarding Step 2; inset the rounded bookmark spines (`top/bottom` inset + `borderRadius: 2`), gave status pills their own full-width wrap row, and upgraded Onboarding Step 2 to a `2+1` asymmetric Bento layout.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **56/56 passed (100%)** (`test/pii_redactor_test.dart`, `test/evidence_validator_test.dart`, `test/permission_comparator_test.dart`, `test/widget_test.dart`, `test/theme_and_deni_lod_test.dart`, `test/m3e_custom_cards_test.dart`).
  - `flutter build apk --debug`: Built and installed on `emulator-5554`; visually inspected Light & Dark Mode screenshots across Home, Receipts, Review Result (metrics + findings + WhyThisFindingSheet), Settings, Onboarding (`2+1` Bento + Readiness), and Section 5 Custom Card Catalog.
- **Next Immediate Action & Recommended Model**:
  - Complete M3E Rebrand + Custom Material Tactile Card System on `feature/m3-expressive-rebrand` ready for PR / merge review into `feature/phase-a-privacy-boundary` / `main`.
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

### Iteration 25 — Editorial Stacked Receipt Card Redesign & Search Header Polish (`feature/m3-expressive-rebrand`)
- **Date**: 2026-11-14
- **Branch / Base Commit**: `feature/m3-expressive-rebrand` (atop commit `002dab2`)
- **Active Model**: **Claude Opus 5.5 / Gemini 4 Argon**
- **Mandatory Skills & Inspiration Referenced**:
  - `charliesbot/android-design` (`SKILL.md`, `components.md` strict single-action card discipline & contrast-paired role usage, `theming.md` Light + Dark Screen Check parity)
  - `hamen/material-3-skill` (`component-catalog.md`, `typography-and-shape.md`)
  - `.agents/skills/mobile-app-ui-design/SKILL.md` (anti-clutter visual hierarchy, stepped cardstock card stack, restrained monochrome surfaces with single decisive CTA)
  - `.agents/skills/flutter-add-widget-test/SKILL.md` & `.agents/skills/dart-run-static-analysis/SKILL.md`
  - User-uploaded stepped stacked-card editorial UI reference (`media_1794688592689_54609d9b.jpg`) + `mobile ui and ux inspration/`
- **What Was Built**:
  - **1. Editorial Stacked-Card Redesign of `EnpriveReceiptCard` (`lib/widgets/m3e/enprive_receipt_card.dart`)**:
    - Replaced both the legacy 3-band HTML-like divider card and an interim heavier Bento-nested draft with a compact, full-width 3-sheet stepped archival receipt deck (`Stack` of two inset peeking cardstock edges + crisp `22dp` `EnpriveMaterialCardSurface` top face, zero internal pastel boxes, zero `SHA-256` hash clutter).
    - Top bar pairs the full source & tabular timestamp (`metaLine`, displaying cleanly without ellipsis) with a quiet ghost `LucideIcons.trash2` delete `IconButton` (`48dp` padded touch target).
    - Middle editorial band pairs bold `titleLarge` app title and 2-line concise summary with a minimalist 3-step vertical posture meter (`_VerticalPostureMeter`: `┃ • •` monochrome ink capsule + muted dots encoding `reviewRecommended`, `insufficientEvidence`, or `noConcern`).
    - Inset `1dp` `surfaces.hairlineBorder` separator anchors a bare high-contrast (`>= 8:1`) semantic shield glyph, localized verdict label + `Findings · Verified` tabular count (`findingsLabel` / `verifiedLabel`), and a decisive spring-morphing `M3EButton` (`Open receipt`) using `surfaces.tactilePrimaryBg` / `surfaces.tactilePrimaryFg` + `M3EButtonMotion.expressiveSpatialPress` (`borderRadius: 999` -> `14`).
    - Responsive `LayoutBuilder` stacks the footer cleanly into a full-width column above `1.25x` text scale or `< 260dp` width.
  - **2. Receipts Screen Header & Localization Wiring (`lib/screens/receipts_screen.dart`)**:
    - Framed the top-right Search `IconButton` in a `44x44dp` tonal rounded `14dp` container (`48dp` padded target) and passed localized `l10n.statFindings` and `l10n.statVerified` into `EnpriveReceiptCard`.
  - **3. Widget Test Coverage (`test/m3e_custom_cards_test.dart`)**:
    - Added a dedicated widget test verifying `EnpriveReceiptCard` renders localized verdict and `2 Findings · 1 Verified` counts, omits `SHA-256` clutter, handles Open & Delete taps cleanly, and overflows zero widgets under Dark Mode + `TextScaler.linear(2.0)` + Arabic RTL (`Locale('ar')`).
- **Challenges & Root-Cause Fixes**:
  - **1. `material_ui` vs `flutter/material` `MaterialTapTargetSize` Collision**: Removed `MaterialTapTargetSize` import mismatch from `M3EButtonDecoration` (`material_3_expressive` imports `material_ui`), keeping standard `M3EButton` default padded hit targets cleanly while applying `MaterialTapTargetSize.padded` directly on Flutter's `IconButton`.
  - **2. Iterative Visual Refinement From Emulator Inspection**: Initial multi-box Bento prototype exceeded 50% viewport height and felt overly busy with pastel inner cards + SHA-256 badges, while an interim footer layout truncated `"PM"` on `Classroom Sample · Nov 14 9:30 PM`. Adopted user's stacked-card editorial feedback, moved `metaLine` into the wide top row and `Findings · Verified` beneath the verdict label, and verified crisp rendering across both Light (`Warm Paper`) and Dark (`Obsidian Slate`) emulator captures.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **57/57 passed (100%)** (`pii_redactor_test`, `evidence_validator_test`, `permission_comparator_test`, `widget_test`, `theme_and_deni_lod_test`, `m3e_custom_cards_test`).
  - `flutter build apk --debug`: Built cleanly (`app-debug.apk`), installed on `Pixel_9` (`emulator-5554`), and visually inspected both Light and Dark Mode `ReceiptsScreen` captures.
- **Next Immediate Action & Recommended Model**:
  - Review `feature/m3-expressive-rebrand` changes for PR / merge into `feature/phase-a-privacy-boundary` / `main`.
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

## Iteration 26 — Review Result Hero Posture Card Redesign (`EnpriveReviewHeroCard`) & Live Light/Dark Verification

- **Date**: 2026-11-14
- **Branch**: `feature/m3-expressive-rebrand` (based on `fc7199d`)
- **Base Commit Before Iteration**: `fc7199d`
- **Active Model**: Antigravity Coding Agent
- **Summary of Changes**:
  - Created [`EnpriveReviewHeroCard`](lib/widgets/m3e/enprive_review_hero_card.dart) and exported it via [`enprive_m3e_components.dart`](lib/widgets/m3e/enprive_m3e_components.dart), replacing the full-bleed pastel scaffold hero stage and boxed 3-stat row on `ReviewResultScreen` with a crisp M3 Expressive hero posture summary card inspired by the left reference card aesthetic:
    - Neutral `EnpriveMaterialCardSurface` cardstock framing an inset organic emerald-teal mesh header (`_OrganicTealMeshPainter` built purely from theme context tokens without static `enprive_colors.dart` imports) and top-end calibrated posture badge (`Review recommended` / `No concern identified` / `Insufficient evidence`).
    - Overlapping `84dp` Deni portrait medallion (`DeniAnimatedMascot(size: 70)` -> `DeniLodTier.standard`, tap hit-tested inside `Stack` bounds and respecting `disableAnimations`).
    - Identity header (`subjectTitle` + `${sourceLabel} · ${formattedDate}`) paired with a compact `M3EButton` `Source` snapshot pill and `40dp` circular read-aloud toggle button, responsive `Wrap` stacking at `> 1.28x` text scale.
    - Inset horizontal hairline divider anchoring a borderless 3-column tabular metric row (`Findings`, `Verified`, and `OS Granted` / `Unverified`).
    - Full-width tactile pill CTA (`_HeroArrowPillButton`) with leading RTL-aware circular arrow badge (`Ask Deni` when findings exist, `Save to Receipts` / `Saved to Receipts` when savable with zero findings, or `View reviewed policy snapshot` on already-saved zero-finding receipts).
  - Refactored [`ReviewResultScreen`](lib/screens/review_result_screen.dart) onto `surfaces.canvas` (`Warm Paper` / `Obsidian Slate`), removed the duplicate docked bottom bar and boxed `_M3EStatTile` row, placed conditional Bookmark saving in the top navigation bar when `onSaveReceipt != null`, and kept calibrated summary/disclaimer text, `AnalysisSavedTraceCard`, segmented `Findings`, and `WhyThisFindingSheet` intact.
  - Added widget tests in [`test/m3e_custom_cards_test.dart`](test/m3e_custom_cards_test.dart) covering `EnpriveReviewHeroCard` Light/Dark rendering, callback interactions (`onSourceAction`, `onVoiceAction`, `onMascotTap`, `onPrimaryCta`), reduced motion, `TextScaler.linear(2.0)`, and Arabic RTL (`Locale('ar')`).
- **Challenges & Root-Cause Fixes**:
  - **1. Subtitle Ellipsis Clipping Beside Action Controls**: In initial emulator captures, `Classroom Sample · Nov 14` truncated to `Classroom Sample · Nov...` beside `[Source]` and the voice button. Reduced `Source` pill horizontal padding (`13dp`), tightened `Wrap` spacing (`6dp`), and tuned subtitle typography (`bodySmall`, `13sp`, `w500`, `maxLines: 2`), eliminating truncation cleanly.
  - **2. Light-Mode Mesh Contrast vs Muddy White Washout**: Blending `semantics.onDevice.background` with `surfaces.card` washed the lower-right mesh bloom smoky grey in Light Mode. Shifted the Light-Mode stops strictly onto `semantics.onDevice.icon` + `semantics.onDevice.background` blends for a luminous botanical mineral-teal gradient without importing `enprive_colors.dart`.
  - **3. `MaterialLocalizations.maybeOf` & `DeniPose` Lookup**: Fixed `Localizations.of<MaterialLocalizations>(context, MaterialLocalizations)` date formatting on `ReviewResultScreen` and verified `DeniPose.explaining` in hero widget tests.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **58/58 passed (100%)** (`pii_redactor_test`, `evidence_validator_test`, `permission_comparator_test`, `widget_test`, `theme_and_deni_lod_test`, `m3e_custom_cards_test`).
  - `flutter build apk --debug`: Built cleanly (`build/app/outputs/flutter-apk/app-debug.apk`), installed on `Pixel_9` (`emulator-5554`), and visually inspected refined Light and Dark Mode captures (`hero_result_light.png`, `hero_result_dark.png`).
- **Next Immediate Action & Recommended Model**:
  - Review `feature/m3-expressive-rebrand` changes for PR / merge into `feature/phase-a-privacy-boundary` / `main`.
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

## Iteration 27 — M3E Acceptance Remediation: P0 Product Integrity, Dark-Mode Theme Resolution & Trust Calibration

- **Date**: 2026-11-15
- **Branch / Base Commit**: `feature/m3-expressive-rebrand` (atop `2d20311`, committed with Iteration 28)
- **Active Model**: **Gemini 4 Argon / Claude Opus 5.5**
- **Summary of Changes**:
  - **P0-A — Fail-Closed Policy Sufficiency & Output Validation**:
    - Added [`PolicySufficiencyValidator`](lib/domain/review/policy_sufficiency.dart) (`PolicySufficiencyValidator.assess`, `PolicyInsufficiencyReason`, `PolicySufficiencyResult`) to reject empty text, placeholder notices (such as `"Privacy notice unavailable."`), and non-policy random prose without penalizing valid concise zero-finding policies via arbitrary word-count cutoffs.
    - Hardened [`ReviewCoordinator`](lib/domain/review/review_coordinator.dart) (`runPolicyReview`, `_parseAndValidateBridgeOutput`, `buildDeterministicLocalReceipt`, `_isUnavailableCloudFailure`) so empty/placeholder/non-policy inputs, `structuredOutput == null` (`rawText` fallback), missing/invalid JSON fields, failed model calls, and outputs where zero cited findings validate all resolve to `ReviewOverallState.insufficientEvidence` rather than failing open to `noConcern`. Updated [`lib/main.dart`](lib/main.dart) (`_showPasteModal`) so empty submits flow cleanly to insufficient evidence.
  - **P0-B — Honest Device Permission Inspection for Real Installed Apps**:
    - Removed synthetic policy boilerplate generation from [`InstalledAppPickerSheet`](lib/widgets/installed_app_picker_sheet.dart) when selecting a real installed app, labelled synthetic fixtures (`EduTrack`, `CalmMath`) explicitly with `sampleSyntheticBadge` (`"Synthetic example"`) on both Home and the picker sheet, and added `ReviewDiagnosticKind` / `isPermissionOnlyInspection` in [`review_models.dart`](lib/domain/review/review_models.dart).
    - Added `PermissionComparator.inspectPermissionsOnly` / `PermissionAlignmentState.observedWithoutPolicy` in [`permission_comparator.dart`](lib/domain/permissions/permission_comparator.dart) and `ReviewCoordinator.buildDevicePermissionInspectionReceipt`. Updated [`ReviewResultScreen`](lib/screens/review_result_screen.dart) & [`ReceiptsScreen`](lib/screens/receipts_screen.dart) to present **Device Permission Inspection** (Android identity, requested/granted states, factual limitations, and optional `_AttachPolicySheet` triggered via `"Add this app's privacy policy"`) before any policy-to-permission comparison, while making [`EnpriveReviewHeroCard`](lib/widgets/m3e/enprive_review_hero_card.dart) stack long action labels without horizontal overflow.
  - **P0-C — PII Redactor & `CloudConsentSheet` Repairs**:
    - Fixed `PiiRedactor._labeledIdPattern` in [`pii_redactor.dart`](lib/domain/privacy/pii_redactor.dart) (`ID\b` word boundary and digit-bearing token lookahead `(?=[A-Za-z0-9_-]*[0-9])[A-Za-z0-9_-]{4,}`) so `"device identifiers"` and ordinary words following `"ID"` remain intact while labeled IDs (such as `"session id: abc123"`, `"device ID: 12345"`, `"Student ID: STU-90421"`, `"User ID: 987654"`) redact to `[ID]`.
    - Updated [`CloudConsentSheet`](lib/widgets/cloud_consent_sheet.dart) (`useSafeArea: true`, pinned header & close button, pinned actions above scroll, `"shown above"` wording in `cloudConsentDisclosure` across all 12 `.arb` locales without duplicate `"never sent"`, and selectable scrubbed payload styling).
  - **P0-D — Dark-Mode & Reactive Theme Resolution**:
    - Fixed reactive `EnpriveM3ETheme.of(context)`, `EnpriveM3EBridgeScope`, and `_EnpriveAppState` (`WidgetsBindingObserver.didChangePlatformBrightness()`, `autoTheming: false`) in [`enprive_m3e_theme.dart`](lib/core/theme/enprive_m3e_theme.dart) and [`lib/main.dart`](lib/main.dart), plus dark-mode sheet surface contrast in `InstalledAppPickerSheet`, `PrivateReadinessSheet`, `WhyThisFindingSheet`, and `LanguagePickerSheet`.
    - Prevented `EnpriveM3EBridgeScope.build` from inserting a childless nested `ScaffoldMessenger` inside modal sheets when an ancestor `ScaffoldMessenger` already exists.
  - **P0-E & Section 7 — Honest Digest Terminology, Copy Action & Calibrated Trust Iconography**:
    - Replaced inaccurate `'SHA-256'` / `'Digest'` UI labels with `'Snapshot digest · FNV-1a 64-bit'` (`snapshotDigestLabel`), added `snapshotDigestExplanation`, `copyDigestBtn`, and `digestCopiedMsg` across [`ReviewResultScreen`](lib/screens/review_result_screen.dart), [`EnpriveQuoteCard`](lib/widgets/m3e/enprive_quote_card.dart), [`EnpriveCollapsibleQuoteBox`](lib/widgets/m3e/enprive_collapsible_quote_box.dart), and [`EnpriveReceiptCard`](lib/widgets/m3e/enprive_receipt_card.dart).
    - Replaced green safety-seal shield icons (`LucideIcons.shieldCheck` / `Ph.shield_check_duotone`) on `No concern identified` and `Offline local scan` with neutral document inspection icons (`LucideIcons.fileText` / `Ph.file_text_duotone`), and aligned `stateNoConcernSubtitle` (`en`/`fr`) to `"No concern identified in the reviewed evidence. This is not a safety certification."`.
- **Challenges & Root-Cause Fixes**:
  - **1. Nested `ScaffoldMessenger` Inside Modal Bottom Sheets**: `EnpriveM3EBridgeScope.build` wrapped child trees in a fresh `legacy.ScaffoldMessenger`, causing `ScaffoldMessenger.of(innerContext).showSnackBar` inside `_showSnapshotReceiptSheet` to assert `_scaffolds.isEmpty`. Resolved by only creating a fallback `ScaffoldMessenger` when `legacy.ScaffoldMessenger.maybeOf(context) == null`.
  - **2. Hero Action Row Horizontal Overflow & Modal Controller Disposal**: `EnpriveReviewHeroCard` overflowed horizontally on `"Device Permission Inspection"` (`sourceActionLabel`), and `_openAttachPolicySheet` disposed its `TextEditingController` synchronously before the sheet exit animation finished. Resolved by stacking long labels vertically with constrained `M3EButton` width and moving the controller lifecycle into `_AttachPolicySheetState`.
  - **3. Cross-Test `rootBundle` Zone Cache Pollution**: Subsequent `testWidgets` runs reused Futures cached in `rootBundle` from an earlier test's zone; calling `rootBundle.clear()` in `test/widget_test.dart` `setUp()` restored deterministic execution across the full suite.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test --reporter expanded`: **65/65 passed (100%)** (`permission_comparator_test`: 3, `widget_test`: 17, `pii_redactor_test`: 3, `theme_and_deni_lod_test`: 13, `receipt_repository_test`: 3, `review_coordinator_test`: 13, `evidence_validator_test`: 5, `m3e_custom_cards_test`: 8).
  - `./gradlew :app:testDebugUnitTest --rerun-tasks --console=plain`: **BUILD SUCCESSFUL** (113 actionable tasks executed).
  - `flutter build apk --debug`: **Built `build/app/outputs/flutter-apk/app-debug.apk`**.
  - **Live Pixel 9 (`emulator-5554`, `1080x2424`) E2E & WCAG Contrast Audit**: Verified System Dark cold launch, runtime `cmd uimode night no` toggle to System Light without restart, Settings Explicit Dark & Explicit Light switching, Curre (`com.mitech.curre`) `Device Permission Inspection`, `"Privacy notice unavailable."` -> `Insufficient evidence`, `CloudConsentSheet` (`"shown above"` + pinned actions), `CalmMath Kids` calibrated `No concern identified` with neutral document icon, and `'Snapshot digest · FNV-1a 64-bit'` modal. Rendered WCAG contrast measured on `InstalledAppPickerSheet` screenshots: **System/Explicit Dark**: `14.32:1` header, `10.88:1` subtitle, `13.64:1` sample card, `12.80:1` installed row (vs previous `~1.06:1`); **System/Explicit Light**: `14.81:1` header, `6.96:1` subtitle, `13.91:1` sample card, `15.70:1` installed row.
- **Next Immediate Action & Recommended Model**:
  - Review uncommitted P0 changes on `feature/m3-expressive-rebrand` for commit/PR before starting P1 polish or Phase B.
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

## Iteration 28 — Original On-Device App Launcher Icons in Installed App Picker (`getAppIcon` & `InstalledAppIcon`)

- **Date**: 2026-11-15
- **Branch / Base Commit**: `feature/m3-expressive-rebrand` (atop `2d20311`, committed with Iteration 27 P0 remediation)
- **Active Model**: **Gemini 4 Argon**
- **Summary of Changes**:
  - **1. Binder-Safe Local Icon Bridge (`android/app/src/main/kotlin/com/example/enprive/MainActivity.kt`)**:
    - Added the `"getAppIcon"` `MethodChannel` endpoint on `Dispatchers.IO` -> `loadAppIconPngBytes(packageName, sizePx)` (`sizePx` clamped `32..192`, default `112`), resolving `packageManager.getApplicationIcon(packageName)` strictly on-device without transmitting installed-app inventories off-device.
    - Trimmed Android `AdaptiveIconDrawable` outer mask bleed (`18%` per side) and preserved aspect ratios for non-square legacy drawables before encoding bounded `ARGB_8888` `PNG` bytes and recycling intermediate bitmaps cleanly.
  - **2. Instance-Scoped Deduplicated Cache (`lib/services/platform/hybrid_ai_bridge.dart`)**:
    - Added `HybridAiBridge.getAppIcon(packageName, {int sizePx = 112})`, `cachedAppIcon(packageName)`, `hasCachedAppIcon(packageName)`, and optional `InstalledAppEntry.iconBytes`.
    - Implemented instance-scoped bounded RAM caching (`LinkedHashMap`, max 200 packages) plus in-flight `Future` deduplication and safe `PlatformException` / `MissingPluginException` fallbacks (`null`) rather than embedding bitmaps inside `listLaunchableApps` (avoiding Android Binder `TransactionTooLargeException`).
  - **3. Crisp M3E Squircle Launcher Icon Widget (`lib/widgets/installed_app_icon.dart` & `lib/widgets/installed_app_picker_sheet.dart`)**:
    - Built [`InstalledAppIcon`](lib/widgets/installed_app_icon.dart) to render `Image.memory` inside a `42x42` `BorderRadius.circular(12)` squircle with M3E tonal surface backing, `1px` `outlineVariant` frame, `gaplessPlayback: true`, `disableAnimations`-aware `AnimatedSwitcher`, decode `errorBuilder`, and immediate `LucideIcons.layoutGrid` fallback when unavailable/null.
    - Replaced the uniform placeholder `LucideIcons.layoutGrid` tiles inside [`InstalledAppPickerSheet`](lib/widgets/installed_app_picker_sheet.dart) (`"Apps on this phone"`) with `InstalledAppIcon(key: ValueKey(visibleApps[idx].packageName), ...)`.
  - **4. Regression Tests (`test/widget_test.dart`)**:
    - Restored `rootBundle.clear()` in `setUp()`, updated `CloudConsentSheet` token/quote matchers (`findsAtLeastNWidgets(1)`), and added `'HybridAiBridge caches getAppIcon calls and InstalledAppPickerSheet renders original launcher icons with graceful fallback'` verifying instance caching, concurrent call deduplication, `Image.memory` native icon rendering, `null`/error `LucideIcons.layoutGrid` fallback, and Dark Mode `TextScaler.linear(2.0)` scrolling layout safety.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test --reporter expanded`: **66/66 passed (100%)**.
  - `cd android && ./gradlew :app:testDebugUnitTest --rerun-tasks --console=plain`: **BUILD SUCCESSFUL** (113 actionable tasks executed).
  - `flutter build apk --debug`: **Built `build/app/outputs/flutter-apk/app-debug.apk`**.
  - **Live Pixel 9 (`emulator-5554`) Visual & Runtime Verification**: Verified in both Light Mode (`TankLoop Field`, `Calendar`, `Camera`, `Chrome`, `Clock`, `Contacts`, `Drive`, `Files`, `Maps`, `Messages`, `Phone`, `Photos`, `Play Store`, `Safety`, `Settings`) and Dark Mode (including `TMoble`, `Voice Access`, `YouTube`, `YT Music`) with crisp adaptive squircle balance, clear hairline separation on both backgrounds, and zero `flutter` / `AndroidRuntime` errors in `logcat`.
- **Next Immediate Action & Recommended Model**:
  - Proceed with P1 visual polish or Phase B planning once authorized; open PR from `feature/m3-expressive-rebrand` to `main` when ready.
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

## Iteration 29 — Remove Developer "Theme & Deni LOD Preview" Row from Settings

- **Date**: 2026-11-15
- **Branch / Base Commit**: `feature/m3-expressive-rebrand` (atop `74357f4`, uncommitted working changes)
- **Active Model**: **Gemini (Antigravity)**
- **Summary of Changes**:
  - Removed the leftover developer Stage 0 PoC row (`open_design_system_preview_tile` / `'Theme & Deni LOD Preview'`) and unused `design_system_preview_screen.dart` import from [`SettingsScreen`](lib/screens/settings_screen.dart).
  - Kept [`DesignSystemPreviewScreen`](lib/screens/design_system_preview_screen.dart) (`EnpriveM3EStage0App`) intact for standalone Stage 0 M3E and Deni LOD tests; segmented corner radii on `SettingsScreen` adapt dynamically via `prefRows.length` for the remaining preference rows (`Language`, `Meet Deni & setup guide`, `Clear saved receipts`).
  - Added widget test assertions in [`test/theme_and_deni_lod_test.dart`](test/theme_and_deni_lod_test.dart) (`'SettingsScreen switches between System, Light, and Dark ThemeMode inside M3EMaterialApp and persists preference'`) verifying `open_design_system_preview_tile` and `'Theme & Deni LOD Preview'` are not rendered while user preference rows remain visible.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **66/66 passed (100%)**.
- **Next Immediate Action & Recommended Model**:
  - Proceeded to P0 Blocker Closure (Iteration 30).
  - Recommended Model: **Claude Opus 5.5 / Gemini 4 Argon**.

---

## Iteration 30 — P0 Blocker Closure: Genuine Public URL Retrieval, Local Document Intake, Permission Precedence & Cloud Payload Parity

- **Date**: 2026-11-15
- **Branch / Base Commit**: `feature/m3-expressive-rebrand` (atop `74357f4` + preserved Iteration 29 cleanup, uncommitted for review)
- **Active Model**: **Claude Opus 5.5**
- **Summary of Changes**:
  - **1. Genuine Public Policy URL Retrieval (`PolicyUrlRetriever` & Intake Flows)**:
    - Eliminated synthetic URL fixture substitution (`EduTrack`/`CalmMath` substring mapping) and fake sample assist chips from [`lib/main.dart`](lib/main.dart) (`_showPasteModal` / `_executeUrlReview`), initializing link fields empty and reserving sample fixtures strictly for explicit sample buttons/cards.
    - Implemented [`PolicyUrlRetriever`](lib/services/network/policy_url_retriever.dart) with public `http`/`https` scheme enforcement, SSRF destination filtering (loopback, private IPv4/IPv6, link-local, CGNAT, metadata `169.254.169.254`, obfuscated numeric IPs, `.local`/`.internal`), per-hop manual redirect validation (`maxRedirects = 5`), bounded timeouts (`12s` per hop / `20s` total) and payload size (`2 MiB`), `Content-Type` / binary sniffing, linear-time HTML boilerplate/script/style/nav extraction, challenge/error-page detection, canonical URL + redirect chain + UTC timestamp provenance, SHA-256 source hash (`EvidenceValidator.computeSha256SourceHash`), explicit unverified app-identity limitation note, `PolicySufficiencyValidator` gating before inference, and `INSUFFICIENT_EVIDENCE` fallback receipts via [`PolicyIntakeHelper`](lib/services/intake/policy_intake_helper.dart).
    - Added Android `INTERNET` permission and PDF/DOCX `ACTION_SEND` filters in [`AndroidManifest.xml`](android/app/src/main/AndroidManifest.xml) plus structured `ACTION_SEND` / `ACTION_PROCESS_TEXT` routing (`getInitialIncomingPayload` & `onIncomingPayload`) across [`MainActivity.kt`](android/app/src/main/kotlin/com/example/enprive/MainActivity.kt), [`HybridAiBridge`](lib/services/platform/hybrid_ai_bridge.dart), and [`HomeScreen`](lib/main.dart).
  - **2. Local Supported Document Intake (`PDF`, `TXT`, `DOCX`)**:
    - Implemented [`DocumentTextExtractor.kt`](android/app/src/main/kotlin/com/example/enprive/DocumentTextExtractor.kt) (with `pdfbox-android:2.0.27.0` in [`build.gradle.kts`](android/app/build.gradle.kts)) for strictly on-device, `10 MiB`-bounded local extraction of `PDF`, `TXT` (UTF-8/UTF-16, NUL binary rejection), and `DOCX` (XXE-disabled XML parser, zip-bomb guards, OLE2 & `EncryptedPackage` encryption rejection), plus Android SAF picker (`pickAndExtractDocument`) and `ACTION_SEND` `EXTRA_STREAM` `content://` handling.
    - Integrated `Document` intake mode into both [`_showPasteModal`](lib/main.dart) and [`_AttachPolicySheet`](lib/screens/review_result_screen.dart) alongside [`_SourceProvenanceBlock`](lib/screens/review_result_screen.dart) displaying canonical URL / filename / MIME / extraction status / UTC timestamp / SHA-256 source hash.
  - **3. Permission-Comparison Precedence, Evidence Cases A/B/C & Tampered Disclaimer Guard**:
    - Fixed `ReviewCoordinator._attachPermissionComparison` in [`review_coordinator.dart`](lib/domain/review/review_coordinator.dart) to preserve `diagnosticKind`, `inferenceSource`, `sourceSnapshot`, `languageCode`, original findings, and limitations, ensuring permission mismatches never upgrade `insufficientEvidence` receipts into `reviewRecommended` or `noConcern`.
    - Removed model-JSON `map['calibratedDisclaimer']` trust in `ReviewCoordinator` and sourced localized non-certification copy (`stateNoConcernSubtitle`) directly in [`ReviewResultScreen`](lib/screens/review_result_screen.dart).
  - **4. Single Canonical Cloud Payload Parity & Log Sanitization**:
    - Unified cloud payload construction (`ReviewCoordinator.canonicalCloudPayload`) across [`CloudConsentSheet`](lib/widgets/cloud_consent_sheet.dart), [`ReviewResultScreen._openAttachPolicySheet`](lib/screens/review_result_screen.dart), and [`HomeScreen._executePolicyReview`](lib/main.dart) so the exact text previewed in `CloudConsentSheet` matches the `analyseText` native bridge payload byte-for-byte while excluding installed-app inventories and OS permissions.
    - Replaced raw exception `.message` logging in [`MainActivity.kt`](android/app/src/main/kotlin/com/example/enprive/MainActivity.kt) with exception class names, MIME types, character counts, and error codes; verified live Firebase AI Monitoring `telemetryConfig.mode == "NONE"` and Cloud Logging `_Default` exclusion `exclude-enprive-firebase-ai-model-payloads`.
  - **5. Comprehensive Regression Tests**:
    - Added [`test/policy_url_retriever_test.dart`](test/policy_url_retriever_test.dart) (`10` unit tests), [`DocumentTextExtractorTest.kt`](android/app/src/test/kotlin/com/example/enprive/DocumentTextExtractorTest.kt) (`4` JUnit tests), [`test/p0_blocker_closure_widget_test.dart`](test/p0_blocker_closure_widget_test.dart) (`4` E2E widget tests), expanded [`test/pii_redactor_test.dart`](test/pii_redactor_test.dart) (`STU_90421`, `STU-90421`, `12345`, `abc123`, `"device identifiers"`), and expanded [`test/review_coordinator_test.dart`](test/review_coordinator_test.dart) (Sections 3, 4 Cases A/B/C, and 7).
- **Challenges & Root-Cause Fixes**:
  - **PDFBox Resource Loading Under Android JVM Unit Tests**: `PDType1Font.HELVETICA` failed to find `com/tom_roush/pdfbox/resources/afm/Times-Roman.afm` during JVM `:app:testDebugUnitTest` because resources lived inside Android AARs. Resolved by adding a `pdfboxTestAssets` Gradle configuration + `preparePdfBoxTestResources` copy task wired into the `test` sourceSet in [`android/app/build.gradle.kts`](android/app/build.gradle.kts) without adding duplicate assets to APK builds.
  - **Cryptographic SHA-256 vs Legacy FNV-1a Digest UI Labels**: Existing widget tests explicitly verify legacy receipts do not mislabel FNV-1a as SHA-256; computing real SHA-256 in `EvidenceValidator.computeSha256SourceHash` and labeling it `'SHA-256 source hash'` on `PolicySourceSnapshot` while keeping `'Snapshot digest · FNV-1a 64-bit'` accurate satisfies both cryptographic provenance and P0-E truth-in-labeling.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test --reporter expanded`: **83/83 passed (100%)**.
  - `cd android && ./gradlew :app:testDebugUnitTest --rerun-tasks --console=plain`: **BUILD SUCCESSFUL** (`HybridAiPolicyTest`: `15/15`, `DocumentTextExtractorTest`: `4/4`).
  - `flutter build apk --debug`: **Built `build/app/outputs/flutter-apk/app-debug.apk`**.
  - **Live Pixel 9 (`emulator-5554`) Verification**: Verified empty Settings cleanup, empty Link field without fake assist chips, `ttp://127.0.0.1:8080/privacy` -> `Insufficient evidence` (`invalidUrl`), `ACTION_SEND` `"https://edutrack.example.edu/privacy"` -> real network error (`Insufficient evidence`, zero synthetic EduTrack fallback), `ACTION_SEND` `"https://policies.google.com/privacy?hl=en"` -> live HTML extraction -> `[IP_ADDRESS]` redaction -> `CloudConsentSheet` -> local deterministic review with real `SHA-256 source hash` (`4773ae...`), SAF `live_doc_policy.txt` local extraction + `SHA-256 source hash` (`f50279...`), and clean `EnpriveHybridAi` Logcat.
- **Next Immediate Action & Recommended Model**:
  - User review / explicit approval before committing/pushing/merging `feature/m3-expressive-rebrand`.
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

## Iteration 31 — Real-World Physical Device Compatibility & UX Stress Validation (`RMX5303`, Validation-Only)

- **Date**: 2026-11-16
- **Branch / Tested Commit**: `feature/m3-expressive-rebrand` (`fe3b99d`, **validation-only: zero app code changes**, documentation & screenshots added under `docs/real_app_testing/`)
- **Target Device**: Physical Realme `RMX5303` (`007446c410310e84`), Android 15 (SDK 35, `arm64-v8a`, `720x1604` px, **no Google AICore installed**).
- **Scope Executed Before USB Disconnect (`19:31:36`)**:
  - Installed `fe3b99d` single-ABI arm64 debug APK (`151M`) and verified device readiness (`Local scanner active`).
  - Verified Google Play Protect live scan (`Scan apps with Play Protect: ON`, `Improve harmful app detection: ON`, `131` apps scanned clean including `enprive`, `Math Makers`, `Quizlet`).
  - **Math Makers (`com.ululab.numbers` `01.30.00`)**: Completed onboarding + COPPA birth-year gate policy discovery (`https://ululab.com/privacy-policy/`), genuine public URL retrieval with `[EMAIL]` PII redaction, `SHA-256 source hash` (`c0f2da...`) & `FNV-1a` digest (`#5bc2f641cfdc5f60`), offline deterministic scan (`7 Verified`), Android permission inspection (`17` declared / `13` granted incl. `AD_ID`) + policy attachment, Chrome Share failure (`D1`), Cloud App Check hang (`D2`), and deterministic negation false positives (`D3`).
  - **Knowunity (`de.knowunity.app` `6.44.4`)**: Completed picker disambiguation + permission inspection (`33` declared / `24` granted), Play Store `App support` → `https://knowunity.com/legal/privacy`, and Chrome `ACTION_PROCESS_TEXT` overflow menu verification (`enprive` lowercase in `⋮`); interrupted at text-selection drag (`19:31:36`).
  - **Quizlet (`com.quizlet.quizletandroid` `10.60`) & Transave (`com.transave.mobileapp` `1.0.73`)**: Captured ADB pre-flight package/permission metadata (`SYSTEM_ALERT_WINDOW`, `AD_ID`, biometrics, runtime perms) only; live UI flows + Journey `5E` (`PDF`/`TXT`/`DOCX` SAF & Share) remain unexecuted pending USB reconnection.
- **Defects & UX Friction Catalogued**:
  - **D1 (High)**: `MainActivity.kt#L166` `ACTION_SEND` prioritizes `readStreamUri` PNG preview `clipData` over Chrome `text/plain` `EXTRA_TEXT` URL (`unsupportedMime` on Chrome share).
  - **D2 (High)**: Missing `APP_CHECK_DEBUG_TOKEN` in `android/local.properties` + lack of `withTimeout` at `MainActivity.kt#L830` hangs `ONLY_IN_CLOUD` at `0%` without Cancel UI, while `ReviewProgressCard` (`lib/widgets/review_progress_sheet.dart#L144`) displays `"Reviewing on this phone…"` even during cloud execution.
  - **D3 (Medium)**: Deterministic scanner (`lib/domain/review/review_coordinator.dart#L1022-L1075`) misses negated ad phrases and escalates coarse masked-IP location into High-severity `"Tracks location even in the background — exact GPS location"`.
  - **D4 (High)**: `flutter build apk --release --target-platform android-arm64` fails `:app:minifyReleaseWithR8` (`Missing class com.gemalto.jp2.JP2Decoder` in `build/app/outputs/mapping/release/missing_rules.txt`).
  - **D5 (Medium / UX Stress)**: Multi-app navigation friction (external COPPA/Play Store scavenger hunt, no in-app `"Open Play Store"` helper or smart clipboard fill, broken Chrome Share default, separate `Paste text` vs `Policy link` tabs, two-modal flow repeating `"Review on this phone"`, missing two-way `"Compare with installed app"`, silent 25-app cap in picker, vanishing app icons on `ReviewResultScreen`, small-screen floating bottom dock / gesture bar overlaps on `720x1604`).
- **Deliverables Authored**:
  - [docs/real_app_testing/README.md](docs/real_app_testing/README.md), [consolidated_acceptance_report.md](docs/real_app_testing/consolidated_acceptance_report.md), [ux_friction_and_recommendations.md](docs/real_app_testing/ux_friction_and_recommendations.md), [device_profile.md](docs/real_app_testing/device_profile.md), [test_matrix.md](docs/real_app_testing/test_matrix.md), [play_protect_observations.md](docs/real_app_testing/play_protect_observations.md), plus per-app `test_report.md` & `findings.md` files under `docs/real_app_testing/applications/`.
- **Next Immediate Action & Recommended Model**:
  - Fix P0 blockers (`D1`, `D2`, `D4`) + priority UX/accuracy improvements (`D3`, `D5`), then reconnect `RMX5303` to complete Knowunity finish, Quizlet, Transave, and `5E` document tests.
  - Recommended Model: **Claude Opus 5.5 / Gemini 4 Argon**.

---

## Iteration 32 — Real-Device Reliability Remediation (`D1`, `D2`, `D3`, `D4`)

- **Date**: 2026-11-16
- **Branch / Base Commit**: `feature/m3-expressive-rebrand` (atop `fe3b99d`, uncommitted working changes; zero D5 navigation redesign)
- **Active Model**: **Claude Opus 5.5 / Gemini (Antigravity)**
- **Summary of Changes**:
  - **D1 (`ACTION_SEND` Precedence & Routing)**:
    - Extracted pure testable [`IncomingShareRouter.kt`](android/app/src/main/kotlin/com/example/enprive/IncomingShareRouter.kt) (`fromSendIntent`) and wired it in [`MainActivity.kt#L171`](android/app/src/main/kotlin/com/example/enprive/MainActivity.kt#L171). Enforces explicit priority: genuine PDF/DOCX document stream → genuine TXT/MD stream (`fromExtraStream` or blank `EXTRA_TEXT` without a shared URL) → public HTTP(S) `EXTRA_TEXT` URL (ignoring incidental Chrome preview PNGs in `EXTRA_STREAM` / `clipData`) → ordinary shared text → explicit media/stream rejection (`unsupportedMime`) → empty/malformed share rejection (`empty_share` / `invalid_share`).
    - Mapped `empty_share` (`empty`) and `invalid_share` (`readError`) cleanly in [`policy_intake_helper.dart`](lib/services/intake/policy_intake_helper.dart).
    - Added 8 unit tests in [`IncomingShareRouterTest.kt`](android/app/src/test/kotlin/com/example/enprive/IncomingShareRouterTest.kt) + widget share E2E coverage in [`test/p0_blocker_closure_widget_test.dart`](test/p0_blocker_closure_widget_test.dart).
  - **D2 (Bounded Cloud Budgets, Live Cancel, Honest Progress & Fallback UI)**:
    - Defined `CLOUD_FIRST_RESPONSE_TIMEOUT_MS = 20_000L`, `CLOUD_TOTAL_TIMEOUT_MS = 45_000L`, `UserAnalysisCancelledException`, `AnalysisTimeoutCancellationException`, and `collectWithTimeoutBudgets` in [`HybridAiPolicy.kt`](android/app/src/main/kotlin/com/example/enprive/HybridAiPolicy.kt); wired request cancellation (`cancelAnalysis`), `TIMED_OUT` vs `CANCELLED` `onCancel` propagation, and 0 automatic retries in [`MainActivity.kt`](android/app/src/main/kotlin/com/example/enprive/MainActivity.kt).
    - Extended [`HybridAiBridge`](lib/services/platform/hybrid_ai_bridge.dart) (`HybridOperationCancelledException.isTimeout`, `cancelAnalysis`), updated all 12 ARB localization files (`checkingPolicyWithCloudAi`, `reviewingOnPhone`, cancel & fallback strings) and regenerated `app_localizations*.dart`.
    - Updated [`ReviewProgressCard`](lib/widgets/review_progress_sheet.dart) with accurate cloud vs local status headings/subtitles and live `review_progress_cancel_btn`; wired live cancel handlers + clean timeout/cancel SnackBars in [`lib/main.dart`](lib/main.dart), [`ReviewResultScreen`](lib/screens/review_result_screen.dart), and [`WhyThisFindingSheet`](lib/widgets/why_this_finding_sheet.dart), plus `cloud_fallback_notice_card` on `ReviewResultScreen`.
  - **D3 (Clause-Aware Deterministic Scanner & Permission Separation)**:
    - Created [`DeterministicClauseScanner`](lib/domain/review/deterministic_clause_scanner.dart) with sentence/sub-clause splitting, negation suppression (`isNegatedClause` including multi-word `_noneSoldSharedPattern` and passive/active negation guards), masked-IP imprecise-location distinction (never escalating into exact GPS/background tracking), and scoped advertising vs third-party operational service distinction, plus `formatDeterministicSummary` fallback explanations; wired into [`ReviewCoordinator`](lib/domain/review/review_coordinator.dart).
    - Tightened [`PermissionComparator`](lib/domain/permissions/permission_comparator.dart) (`_assessKeywordDisclosure`) so coarse masked-IP estimation, generic `"device identifiers"`, and `"background"` wording stay distinct from `AD_ID` and `ACCESS_FINE_LOCATION` / `ACCESS_BACKGROUND_LOCATION`.
    - Added 10 regression cases in [`test/deterministic_clause_scanner_test.dart`](test/deterministic_clause_scanner_test.dart) and expanded [`test/review_coordinator_test.dart`](test/review_coordinator_test.dart) (`TIMED_OUT` `isTimeout: true`, `CANCELLED` `isTimeout: false`, App Check/429/`UnknownHostException` `cloudUnavailableLocalFallback`, `InvalidStateException`/`ServerException` `failedModelInference`, 0 retries).
  - **D4 (R8 PDFBox Release Build & Safe Signing Posture)**:
    - Created [`android/app/proguard-rules.pro`](android/app/proguard-rules.pro) (`-dontwarn com.gemalto.jp2.JP2Decoder`, `-dontwarn com.gemalto.jp2.JP2Encoder` — verified optional `Class.forName` guard in `JPXFilter.readJPX()`) and [`android/key.properties.example`](android/key.properties.example).
    - Configured [`android/app/build.gradle.kts`](android/app/build.gradle.kts) with `isMinifyEnabled = true`, `isShrinkResources = true`, ProGuard rules, and clean release signing lookup (`android/key.properties` or `ENPRIVE_RELEASE_*` env vars, defaulting `signingConfig = null` for unsigned release artifacts instead of debug signing).
    - Added `LinkageError` fallback guard in [`DocumentTextExtractor.kt`](android/app/src/main/kotlin/com/example/enprive/DocumentTextExtractor.kt) and raw PDF `/Filter /JPXDecode` + `FilterFactory` tests in [`DocumentTextExtractorTest.kt`](android/app/src/test/kotlin/com/example/enprive/DocumentTextExtractorTest.kt).
- **Challenges & Root-Cause Fixes**:
  - Restored `M3ELoadingIndicator(size: 24)` in [`enprive_bento_posture_card.dart`](lib/widgets/m3e/enprive_bento_posture_card.dart#L148-L156) (matching `HEAD`; local `size: 22` violated M3E `24.0–240.0` assertion in `theme_and_deni_lod_test.dart`).
  - Expanded `_noneSoldSharedPattern`, removed misleading `"rather than exact GPS..."` disclaimer phrasing that triggered negation/location assertions, and added plurals/background phrases (`advertising identifiers`, `even when the application is running in the background`) to `PermissionComparator`.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **94/94 passed (100%)**.
  - `cd android && ./gradlew :app:testDebugUnitTest --rerun-tasks --console=plain`: **29/29 Kotlin JUnit tests passed** (`DocumentTextExtractorTest`: 4, `HybridAiPolicyTest`: 17, `IncomingShareRouterTest`: 8).
  - `flutter build apk --debug --target-platform android-arm64`: **Built** (`151M`).
  - `flutter build apk --profile --target-platform android-arm64`: **Built** (`59M` / `62.1MB`).
  - `flutter build apk --release --target-platform android-arm64`: **Built** (`30M` / `31.4MB`, R8 minified, `pdfbox/resources/**` preserved, unsigned `signingConfig = null` verified via `apksigner`).
  - **Physical `RMX5303` (`007446c410310e84`) Verification**: **NOT EXECUTED** (`adb devices -l` returned empty list — physical handset disconnected over USB; no emulator substituted).
- **Next Immediate Action & Recommended Model**:
  - Reconnect `RMX5303` over USB to execute physical D1–D4 smoke checks + finish `Knowunity`, `Quizlet`, `Transave`, and `5E`; commit/PR on explicit approval.
  - Recommended Model: **Claude Opus 5.5 / Gemini 4 Argon**.

---

## Iteration 33: Quick Settings Companion (`QS-0`–`QS-5`) & Physical `RMX5303` Validation (2026-11-16 to 2026-11-18)

- **Branch / Commit State**: `feature/m3-expressive-rebrand` atop `b8c2169` (uncommitted working tree awaiting user commit/PR approval)
- **Model(s)**: Claude Opus 5.5 / Gemini Argon
- **What Was Built & Modified**:
  - **Native Quick Settings Tile & Resolver (`android/app/src/main/`)**:
    - Created `EnpriveCheckTileService.kt`, `CompanionContract.kt`, `ForegroundAppResolver.kt`, `AppPackageInspector.kt`, `res/drawable/ic_qs_enprive_check.xml` (24dp monochrome white silhouette), `res/values/strings.xml`, and updated `AndroidManifest.xml` & `MainActivity.kt`.
    - Implemented normal action `TileService` (`ACTIVE_TILE=false`, `unlockAndRun` + `KeyguardManager` lock-screen gating, API 34+ `PendingIntent` `startActivityAndCollapse`), `StatusBarManager.requestAddTileService` tile onboarding, `ACTION_USAGE_ACCESS_SETTINGS` launcher, bounded one-time `UsageStatsManager.queryEvents()` lookup (`30s` active, `120s` stale, `8s` ambiguity, skipping transient SystemUI/PermissionController/Launcher without discarding Chrome/preinstalled apps), shared `AppPackageInspector` curating sensitive runtime permissions + `AD_ID` (`manifestDeclaredOnly`), single-instance `OPEN_COMPANION` routing + `InvocationTracker` deduplication, and `moveTaskToBack` return helper. Zero new dependencies (`quick_settings`, `usage_stats`, Accessibility, overlay libraries rejected).
  - **Flutter Evidence Engine & Contextual Deni Companion (`lib/`)**:
    - Added `lib/services/platform/companion_bridge.dart`, `lib/domain/companion/companion_policy_resolver.dart`, `lib/screens/companion_screen.dart`, `inspectPermissionMentionInPolicy` in `permission_comparator.dart`, `askDeniAboutPermission` in `review_coordinator.dart`, non-intrusive Quick Settings & Usage Access setup in `settings_screen.dart`, and cold/warm launch routing in `main.dart`.
    - Enforced strict privacy boundaries (never fabricating policy URLs, never sending `packageName` or full Android permission inventory to cloud AI or consent previews, zero cloud calls when policy is unverified, reusing existing `DeniAnimatedMascot`, M3E semantic tokens, `InstalledAppPickerSheet`, and `CloudConsentSheet`).
  - **Tests & Documentation (`test/`, `android/app/src/test/`, `docs/quick_settings_companion/`)**:
    - Added 14 Kotlin JUnit cases in `CompanionTileAndResolverTest.kt` and 5 domain/E2E/privacy/Settings widget test groups in `test/quick_settings_companion_test.dart`.
    - Authored 7 deliverables under `docs/quick_settings_companion/`: `README.md`, `architecture.md`, `permission_and_data_flow.md`, `dependency_decisions.md`, `implementation_report.md`, `test_matrix.md`, and `physical_device_validation.md` with RMX5303 & Pixel 9 screenshot evidence.
- **Challenges & Exact Root-Cause Fixes**:
  1. **Cold-start splash deduplication race (caught on `Pixel_9`)**: `_handleCompanionInvocation` recorded `invocationId` in `_handledCompanionIds` before dismissing the splash screen, causing post-splash continuation to skip opening `CompanionScreen`. Fixed in `lib/main.dart` to record `_handledCompanionIds` only when `CompanionScreen` pushes and to query `getInitialCompanionInvocation()` before capability polling.
  2. **`DEVICE_OBSERVED` quote leak into Section 3 (caught on physical `RMX5303` over `Math Makers`)**: `CompanionPolicyResolver.buildExplanation` inspected `verifiedReceipt.findings` where `f.isVerified` is true for both `sourceMatched` and `deviceObserved`, matching `"Android Manifest Observation: android.permission.CAMERA (REQUESTED) — no matching disclosure found in policy snapshot."` under `FindingCategory.dataCollection` and falsely reporting `"Mentioned in verified policy text"`. Fixed to require `f.status == EvidenceStatus.sourceMatched` plus explicit keyword matching via `inspectPermissionMentionInPolicy`, tightened button padding on `360dp` screens in `CompanionScreen`, added regression coverage, and re-verified on `RMX5303` (`Camera` -> `"Not clearly explained in verified policy text"`; `Google Advertising ID` -> verbatim Ululab AppsFlyer quotes).
- **Verification Status**:
  - `flutter analyze`: **0 issues** (`6.3s` pre-hardening -> **3.9s** post-hardening below)
  - `flutter test`: **99 / 99 passed (`41s`)** pre-hardening (updated to **102 / 102** after Iteration 34 pre-commit hardening)
  - `cd android && ./gradlew :app:testDebugUnitTest --rerun-tasks --console=plain`: **43 / 43 passed** (`CompanionTileAndResolverTest`: 14, `DocumentTextExtractorTest`: 4, `HybridAiPolicyTest`: 17, `IncomingShareRouterTest`: 8)
  - Builds (`android-arm64`, pre-hardening baseline): `app-debug.apk` (`151M`), `app-profile.apk` (`59M` / `62.4MB`), `app-release.apk` (`30M` / `31.6MB`, unsigned `signingConfig = null`).
  - **Physical `RMX5303` (`007446c410310e84`, Android 15 SDK 35)**: Verified ColorOS `requestAddTileService` (`Add tile` -> `Added` + button tile in QS), `ACTION_USAGE_ACCESS_SETTINGS` -> live `Granted` refresh, live QS launches & returns across **Math Makers**, **Knowunity**, **Quizlet**, and **Transave**, fixed `DEVICE_OBSERVED` separation, `GET_USAGE_STATS ignore` + `"Continue without app context"`, single `MainActivity` reuse (`dumpsys activity activities`), zero Accessibility/overlay permissions, ColorOS lock-screen QS gating, and live Chrome `ACTION_SEND` URL+thumbnail -> `PolicyUrlRetriever` + masked `CloudConsentSheet` (`D1`/`D2` sanity). Open boundaries recorded honestly in `docs/quick_settings_companion/physical_device_validation.md` (passive launches did not trigger an external `PermissionController` dialog and interactive keyguard PIN entry was not automated).
- **Next Immediate Action & Recommended Model**:
  - Proceeded to **Iteration 34 (Final Pre-Commit Hardening)** to resolve the two P1 evidence-classification findings identified during read-only pre-commit audit before requesting commit approval.
  - Recommended Model: **Claude Opus 5.5 / Gemini Argon**.

---

## Iteration 34: Final Pre-Commit Hardening — Evidence Classification, Quotation Fallback & QA Housekeeping (2026-11-18)

- **Branch / Commit State**: `feature/m3-expressive-rebrand` atop `b8c2169` (uncommitted working tree awaiting user commit/PR approval; D5 not started)
- **Model(s)**: Claude Opus 5.5
- **What Was Built & Modified**:
  1. **P1 Quotation-Fallback Fix (`lib/domain/companion/companion_policy_resolver.dart`, `lib/domain/review/review_coordinator.dart`, `lib/domain/permissions/permission_comparator.dart`)**:
     - Added `CompanionDisclosureStatus` (`unverifiedPolicy`, `missingDisclosure`, `ambiguousDisclosure`, `verifiedDisclosure`) and `_hasAmbiguousCondition` in `CompanionPolicyResolver`.
     - Removed the `snapshotText` opening-sentence quotation fallback in `ReviewCoordinator.askDeniAboutPermission` so missing policy excerpts keep `exactExcerpt: ''` and `EvidenceStatus.unverified`, emit `Matched Policy Excerpt: None` (instead of `Quoted Clause: "..."`) in `askDeniAboutFinding`, and render honest missing-disclosure guidance in `_buildDeterministicDeniExplanation` without `'Policy quote: “”'`.
     - Fixed pre-existing `'camera input'` / `'microphone audio, or camera input'` substring bug in `PermissionComparator` `disclaimPhrases` so affirmative `"Camera input..."` disclosures are not misclassified as disclaimed.
  2. **P1 Source-Matched Evidence Metrics & UI Separation (`review_models.dart`, `enprive_finding_m3e_card.dart`, `enprive_receipt_card.dart`, `why_this_finding_sheet.dart`, `review_result_screen.dart`, `receipts_screen.dart`, `main.dart`)**:
     - Added `VerifiedFinding.isSourceMatched` and `VerifiedFinding.isDeviceObserved` while keeping `VerifiedFinding.isVerified` (`isSourceMatched || isDeviceObserved`), changed `PolicyReviewReceipt.sourceMatchedCount` to count strictly `EvidenceStatus.sourceMatched`, and added `PolicyReviewReceipt.verifiedEvidenceCount`.
     - Separated `QUOTE MATCHED` vs `DEVICE OBSERVED` vs `UNVERIFIED` badges/typography across `EnpriveFindingM3ECard` and `WhyThisFindingSheet` (rendering `DEVICE_OBSERVED` without curly quotation marks or snapshot digests), and appended `· N observed on phone` alongside policy quote counts on `EnpriveReceiptCard`, `ReceiptsScreen`, `main.dart`, and `ReviewResultScreen`.
  3. **Regression Tests & Documentation Housekeeping (`test/`, `docs/quick_settings_companion/`)**:
     - Added missing/unrelated-opening/ambiguous/verified quotation regression coverage in `test/quick_settings_companion_test.dart` and `VerifiedFinding` / `PolicyReviewReceipt` / card / sheet / result-screen regression tests in `test/m3e_custom_cards_test.dart`.
     - Authored `docs/quick_settings_companion/native_permission_dialog_qa_strategy.md` defining an isolated standalone helper APK (`dev.enprive.qa.permissionprobe`) protocol without modifying Enprive's production manifest.
     - Pruned `docs/quick_settings_companion/screenshots/` from `33` -> `15` representative captures and updated `README.md`, `physical_device_validation.md`, `implementation_report.md`, and `test_matrix.md` with zero broken links.
- **Challenges & Root-Cause Fixes**:
  - Regression testing `askDeniAboutPermission` exposed that `PermissionComparator` listed bare `'camera input'` inside `CAMERA`'s `disclaimPhrases`, causing affirmative disclosures (`"Camera input is used to scan printed math worksheets locally on the tablet."`) to classify as `ambiguousDisclosure` (`isDisclaimed == true`). Scoped disclaimer phrases to negated phrasing (alongside `DeterministicClauseScanner.isNegatedClause`).
- **Verification Status**:
  - `flutter analyze`: **0 issues** (`3.7s` final post-edit run)
  - `flutter test`: **102 / 102 passed** (zero assertions weakened)
  - `cd android && ./gradlew :app:testDebugUnitTest --rerun-tasks --console=plain`: **43 / 43 passed** (`0` failures, `0` skipped, `0` errors)
  - Debug build (`flutter build apk --debug --target-platform android-arm64`): Built `app-debug.apk` (`151M`) cleanly.
- **Outstanding Items for Pre-Release Sign-Off**:
  1. Physical `RMX5303` (`007446c410310e84`) post-hardening UI walkthrough (disconnected during Iteration 34 hardening pass).
  2. Standalone Android runtime permission-dialog E2E test (`dev.enprive.qa.permissionprobe` per `docs/quick_settings_companion/native_permission_dialog_qa_strategy.md`).
  3. Interactive keyguard PIN validation (`EnpriveCheckTileService.unlockAndRun` end-to-end user unlock).
  4. Signed release build (`signingConfig`) and production Play Integrity App Check verification.
- **Next Immediate Action & Recommended Model**:
  - Committed on `feature/m3-expressive-rebrand` (`6aff3b3`), followed by approved D5.1 audit and D5.2 implementation below.
  - Recommended Model: **Claude Opus 5.5 / Gemini Argon**.

---

## Iteration 35: D5.1 Navigation Audit & D5.2 Adaptive M3 Expressive Navigation Shell (2026-11-18)

- **Branch / Commit State**: `feature/m3-expressive-rebrand` atop `6aff3b3` (uncommitted D5.2 working tree awaiting user review before D5.3/D5.4 or commit)
- **Model(s)**: Claude Opus 5.5 / Gemini 4 Argon
- **What Was Built & Modified**:
  1. **D5.1 Read-Only Audit & Locked Decisions**: Completed 16-section navigation & Protect/Understand/Learn IA investigation, evaluated 4 navigation concepts against Material 3 Expressive and `android-design` rules, and locked Concept A (`Check` · `Receipts` · `Learn`, secondary `Settings`, explicit manual Save, calm Quick Settings card on `Check`, offline Learn MVP scoped for D5.4).
  2. **Adaptive M3E Navigation Shell (`lib/widgets/navigation/enprive_navigation_shell.dart`)**:
     - Replaced custom `_FloatingBottomNavDock` (`extendBody: true`) with grounded `M3ENavigationBar` on Compact (`< 600dp`) and leading `M3ENavigationRail` on Medium (`600–839dp`, collapsed) / Expanded (`>= 840dp`) / Large (`>= 1200dp`, expanded), using `material_3_expressive: 1.2.1` directly with zero new packages.
     - Relocated `Settings` to a single accessible `48dp` AppBar trailing button (`Key('nav_settings_btn')`) on Compact and to the `M3ENavigationRail` footer (`trailingAtBottom: true`) on `>= 600dp`.
     - Added `PopScope` tab-back restoration (`Receipts`/`Learn` -> `Check` before exiting), reselect-to-scroll-top per destination, and removed duplicated headers across `Check`, `Receipts`, `Learn`, and `Settings`.
  3. **Sculpted Archival Folder-Tab M3E Cards (`lib/widgets/m3e/enprive_folder_tab_card.dart`) & Offline Learn Foundation (`lib/screens/learn_home_screen.dart`)**:
     - Added RTL-aware `EnpriveFolderTabCard` (smooth S-curve raised top-start folder tab + hairline stroke + high-contrast circular icon medallion) and `EnpriveStackedFolderDeck` (3-layer peeking archival deck) strictly on brand-locked `EnpriveM3ETheme` tokens (zero hardcoded hexes).
     - Styled sample dossiers and Recently Reviewed deck on `Check`, added a calm `Quick Settings Companion` entry tile (`Key('check_quick_settings_card')`), and created the offline `LearnHomeScreen` (`2x2` folder-tab pillars + stacked deck + interactive offline guide sheets + Check bridge).
  4. **Quick Settings Back/Restoration & Warm-Intent Hygiene (`lib/screens/companion_screen.dart`, `lib/main.dart`, `lib/screens/settings_screen.dart`, `lib/screens/receipts_screen.dart`)**:
     - Added `PopScope` on `CompanionScreen` so System Back, AppBar Close (`X`), and `"Done · Return to <App>"` uniformly call `returnToPreviousApp()` (`moveTaskToBack(true)`) + pop when launched from Quick Settings, plus a secondary `"Open full Enprive app"` exit option.
     - Cleared transient pushed routes on warm `OPEN_COMPANION` and `ACTION_SEND` / `ACTION_PROCESS_TEXT` intents, synced live state updates into pushed `SettingsScreen` via `ValueListenableBuilder`, passed `urlRetriever` from `ReceiptsScreen`, and localized `navCheck` & `navLearn` across all 12 ARB files (`flutter gen-l10n`).
  5. **Tests (`test/d5_navigation_shell_test.dart`, `test/widget_test.dart`, `test/theme_and_deni_lod_test.dart`)**:
     - Added 4 dedicated D5.2 widget tests covering Compact/Medium/Large adaptive switching, `PopScope` tab back, Quick Settings `PopScope` + AppBar Close + warm launch over Settings + `"Open full Enprive app"`, and Arabic RTL + Dark Mode + `200%` text scale.
     - Updated 4 navigation selectors in existing widget/theme tests without weakening any behavioral assertions.
- **Challenges & Root-Cause Fixes**:
  - **200% text-scale horizontal overflow (`lib/main.dart:1185`)**: Caught by the new `360dp` + `200%` Arabic RTL test (`RenderFlex overflowed by 91 pixels`) on the `"Try a sample app check"` + `"Synthetic example"` `Row`. Switched to `Wrap` so badge wraps cleanly below title at extreme text scales.
  - **Selected `Receipts` icon currency glyph**: Live `Pixel_9` screenshot inspection caught `LucideIcons.receipt` rendering a `$` sign when selected; switched to `LucideIcons.receiptText` across `M3ENavigationBar` and `M3ENavigationRail`.
- **Verification Status**:
  - `flutter analyze`: **0 issues**
  - `flutter test`: **106 / 106 passed** (see post-edit verification run)
  - Live `Pixel_9` (`emulator-5554`) visual screen check completed across Light & Dark modes (`Check`, `Learn`, `Receipts`, `Settings`) + debug `arm64` APK installed to both `Pixel_9` and physical `RMX5303`.
- **Next Immediate Action & Recommended Model**:
  - Present D5.2 results + live visual captures for user review before starting **Phase D5.3** (Unified smart policy intake sheet, two-way App ↔ Policy links, `InstalledAppPickerSheet` cleanup, synced `isAlreadySaved` state + unsaved-exit hint, Companion/Settings ARB localization) and **Phase D5.4** (full offline Learn MVP: 8–12 micro-lessons, 4–6 interactive permission/scam scenarios, local progress).
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

### Iteration 36: D5.2 Acceptance Walkthrough & Authorized Accessibility/Layout Fix Pass (2026-11-18)

- **Branch / Commit State**: `feature/m3-expressive-rebrand` atop `6aff3b363adeee0f9f8a37e45c0426a8becf7e3e` (uncommitted working tree awaiting user commit review; zero commits/pushes made)
- **Model(s)**: Orchestrator / Gemini 4 Argon (Planning) + Gemini Flash (Execution)
- **What Was Built & Modified**:
  1. **P1 Top-Alignment of Scrollable Destinations (`lib/screens/learn_home_screen.dart`, `lib/main.dart`, `lib/screens/settings_screen.dart`)**:
     - Replaced `Center(...)` wrapping `ConstrainedBox -> SingleChildScrollView` with `Align(alignment: Alignment.topCenter, ...)` so `Learn` headers remain pinned cleanly at the top (`174px` on `411dp`, `165px`/`82.5dp` on `900×1200dp`) when filtering to a single category or rendering on tall tablet viewports.
  2. **P2 Accessible High-Contrast Filter Chips (`lib/widgets/m3e/enprive_filter_chip.dart`, `lib/core/theme/enprive_m3e_theme.dart`, `lib/widgets/m3e/enprive_m3e_components.dart`, `lib/screens/learn_home_screen.dart`, `lib/screens/receipts_screen.dart`)**:
     - Added `EnpriveFilterChip` built on `M3EChip(type: M3EChipType.filter)` with a leading `LucideIcons.check` indicator and brand-locked token contrast (`surfaces.tactilePrimaryBg` / `surfaces.tactilePrimaryFg` + `surfaces.strongBorder`, leaving global `NavigationBar` indicators untouched), `48×48dp` minimum hit targets, and unified `Semantics(container: true, button: true, selected: ..., onTap: ..., excludeSemantics: true)` exposing `clickable="true"` and `selected` accurately to TalkBack/UIAutomator.
  3. **P2 Duplicate Screen-Reader Semantics Cleanup (`lib/widgets/m3e/enprive_folder_tab_card.dart`, `lib/widgets/enprive_tactile_button.dart`)**:
     - Added conditional `excludeSemantics: widget.onTap != null` and `onTap: widget.onTap` on `EnpriveFolderTabCard` when `semanticLabel` is provided (so tappable cards emit one summary announcement without silencing nested buttons inside `EnpriveStackedFolderDeck`).
     - Added `container: true` + `ExcludeSemantics` around the visual `FittedBox` inside `EnpriveTactileButton`.
  4. **Section 4 Responsive Polish (`lib/widgets/m3e/enprive_receipt_card.dart`, `lib/screens/companion_screen.dart`, `lib/widgets/navigation/enprive_navigation_shell.dart`)**:
     - Raised `EnpriveReceiptCard` footer vertical-stack threshold to `constraints.maxWidth < 300` (`maxLines: 2` on `metricsSummary`) so `360dp` stacks without footer ellipsis and `411dp` displays `"7 Findings · 6 Verified · 1 Device observed"` cleanly.
     - Replaced `Row -> Expanded` secondary Companion actions (`Choose another app`, `Without app context`) with `Wrap` so neither label truncates at `411dp`.
     - Added adaptive `badgeTheme` vertical offset + compact bar top padding when `textScale > 1.25` in `EnpriveNavigationShell` so the `Receipts` count badge does not clip at `200%` text scaling.
  5. **Regression Tests (`test/d5_navigation_shell_test.dart`)**:
     - Added widget tests verifying `900×1200dp` top alignment and `0px` filter jump on `Learn`, `EnpriveFilterChip` `>= 48dp` target / `M3EChip` / `Tristate.isSelected` / `SemanticsAction.tap`, and single non-duplicated card/button semantics while keeping nested `EnpriveStackedFolderDeck` CTA semantics intact.
- **Verification Status**:
  - `flutter analyze`: **0 issues** (`7.5s`)
  - `flutter test`: **107 / 107 passed**
  - `cd android && ./gradlew :app:testDebugUnitTest --rerun-tasks --console=plain`: **43 / 43 passed** (`0` failed, `0` skipped)
  - `flutter build apk --debug --target-platform android-arm64`: Built & installed onto `emulator-5554` (`RMX5303` physical walkthrough Sections A & C completed pre-fix; post-fix live verification completed on `emulator-5554` across Light/Dark themes, Arabic RTL, `360dp`, `200%` text scaling, `900dp` rail breakpoint, Companion `411dp`, and 1/2/all-card filters).
- **Next Immediate Action & Recommended Model**:
  - Committed on `feature/m3-expressive-rebrand` (`757a970`) and pushed to `origin/feature/m3-expressive-rebrand`, followed by D5.3 Read-Only Audit and authorized D5.3-A implementation below.
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

## Iteration 37: D5.3-A — Explicit Receipt Persistence & Lifecycle Integrity (2026-11-18)

- **Branch / Commit State**: `feature/m3-expressive-rebrand` atop `757a970` (uncommitted D5.3-A working tree awaiting review; zero commits/pushes made)
- **Model(s)**: Orchestrator / Gemini 4 Argon (Planning) + Gemini Flash (Execution)
- **What Was Built & Modified**:
  1. **Explicit Receipt Lifecycle & Historical Lineage (`lib/domain/review/review_models.dart`, `lib/services/storage/receipt_repository.dart`)**:
     - Added `ReceiptLifecycleState` (`draft`, `saved`, `modifiedSavedDraft`, `saving`, `saveFailure`, `discarded`, `deleted`), `PolicyReviewReceipt.supersedesReceiptId` (stored inside `payload_json` with zero SQLite schema changes), and `PolicyReviewReceipt.copyWith(...)`.
     - Synchronized `ReceiptRepository._memoryFallback` on `loadReceipts()` and added `containsReceiptSync`, `getReceiptSync`, and `containsReceipt` so `ReceiptRepository` serves as the persistence source of truth across callers.
  2. **Unsaved Exit Confirmation (`lib/widgets/review/unsaved_review_exit_sheet.dart`)**:
     - Created M3 Expressive `UnsavedReviewExitSheet` (`"Save this privacy review?"`, `"Save to Receipts"`, `"Discard without saving"`, `"Continue reviewing"`).
  3. **Removed Auto-Save & Protected Historical Receipts (`lib/screens/review_result_screen.dart`)**:
     - Removed silent `widget.onSaveReceipt?.call(updated)` from `_openAttachPolicySheet`, assigned distinct non-colliding draft IDs with `supersedesReceiptId`, added `"Attach updated privacy policy"` for app-linked receipts, added explicit Delete (`Key('review_result_delete_btn')`), guarded concurrent Save operations (`ReceiptLifecycleState.saving`), retained drafts on save error (`Key('review_result_save_failure_banner')`), and integrated `PopScope` + Close (`X`) with duplicate-prompt suppression.
  4. **Synchronized Callers & Companion Explicit Save (`lib/main.dart`, `lib/screens/receipts_screen.dart`, `lib/screens/companion_screen.dart`)**:
     - Passed `onSaveReceipt`, `onDeleteReceipt`, `receiptRepository`, `isReceiptSaved`, and `isInitiallySaved` across all 4 `ReviewResultScreen` entry points (`_openReviewResult`, `Recently Reviewed`, `_showCheckAppModal`, `ReceiptsScreen`) plus `EnpriveApp(..., receiptRepository:)`.
     - Removed auto-save in `CompanionScreen._attachAndAnalyzePolicy`, kept Companion policy drafts strictly in `_sessionReceipts`, added explicit `"Save receipt to Enprive"` UI (`Key('companion_receipt_persistence_card')` / `Key('companion_save_receipt_btn')`), and preserved Quick Settings `returnToPreviousApp()` (`moveTaskToBack`).
  5. **Regression Tests (`test/receipt_save_state_machine_test.dart`, `test/p0_blocker_closure_widget_test.dart`, `test/widget_test.dart`)**:
     - Added 12 dedicated scenarios covering all D5.3-A lifecycle states, historical snapshot protection, System Back/`X` exit flows, save failure draft retention, and Companion session isolation; updated 6 existing unsaved `ReviewResultScreen` Close taps to confirm `"Discard without saving"`.
- **Challenges & Root-Cause Fixes**:
  - Companion tests exposed `A TextEditingController was used after being disposed` and bottom `RenderFlex` overflow in `_openAttachPolicyModal` caused by disposing local controllers before the modal close animation finished; refactored into a stateful `_CompanionAttachPolicySheet` with `SingleChildScrollView` and `SafeArea`.
- **Verification Status**:
  - `flutter analyze`: **0 issues** (`4.2s`)
  - `flutter test`: **119 / 119 passed** (`107` existing + `12` new scenarios in `test/receipt_save_state_machine_test.dart`)
  - `cd android && ./gradlew :app:testDebugUnitTest --rerun-tasks --console=plain`: **43 / 43 passed** (`0` failed, `0` skipped)
  - `flutter build apk --debug --target-platform android-arm64`: Built `build/app/outputs/flutter-apk/app-debug.apk` (`151M`) cleanly.
- **Next Immediate Action & Recommended Model**:
  - Committed on `feature/m3-expressive-rebrand` (`dc627b3c65903aaee018197b1bfa94bb80f9ab96` / `dc627b3`).
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

## Iteration 38: D5.3-B — Application Identity & Association Intelligence (2026-11-18)

- **Branch / Commit State**: `feature/m3-expressive-rebrand` atop `dc627b3` (uncommitted D5.3-B working tree awaiting review; zero commits/pushes made)
- **What Was Built & Modified**:
  1. **Pure Dart Association Model & Evaluator (`lib/domain/review/app_policy_association.dart`)**:
     - Added 7 evidence-calibrated states (`unlinked`, `userLinkedUnverified`, `packageIdentifierMentioned`, `appNameMentioned`, `unmatched`, `ambiguousIdentity`, `sampleFixture`), `AssociationMatchSource` (`policyText`, `policyUrl`, `sampleFixture`), `TrustedSampleFixture` (`eduTrackDemo`, `calmMathDemo` matching `PermissionComparator`), `AppIdentityCandidate`, `AppPolicyAssociationInput` (with optional deterministic `evaluatedAt`), immutable `AppPolicyAssociationReport` (`provesDeveloperOwnership => false`, zero embedded raw policy text/permissions, additive `toJson`/`fromJson`), and deterministic `AppPolicyAssociationEvaluator`.
     - Enforced strict package boundary matching (`com.example.app` never matches `.pro`, `mycom.*`, `*2`, or `-beta`), stopword filtering (`Free Mobile App`, `My Games`, `Kids Study App`), Latin diacritic folding + CJK/Hangul non-spaced script handling, URL host vs policy text distinction, `?id=` vs domain/email filtering, peer `AppIdentityCandidate` display-name collision detection, and metadata-only `TrustedSampleFixture` matching.
  2. **Native Android Helper Intents (`android/app/src/main/kotlin/com/example/enprive/CompanionContract.kt`, `MainActivity.kt`)**:
     - Added user-initiated `openPlayStoreListing` (`market://details?id=...` with `ActivityNotFoundException` fallback to `https://play.google.com/store/apps/details?id=...` plus calm share-back instruction and missing-activity guidance tip) and `openAppSystemSettings` (`Settings.ACTION_APPLICATION_DETAILS_SETTINGS` scoped via `package:` URI), validated via `CompanionContract.isValidAndroidPackageName` and wired through `com.enprive/companion`.
     - Explicitly deferred `PackageManager.getInstallSourceInfo()` after scoping review: no D5.3-B product workflow requires installer metadata yet, and omitting it avoids implying Play-distributed apps are publisher-verified or safe. Zero new Android permissions requested.
  3. **Flutter Bridge Extensions (`lib/services/platform/companion_bridge.dart`)**:
     - Added `ExternalAppNavigationStatus`, `ExternalAppNavigationResult` (`isSuccess`, `fromMap`), strict local package validation before MethodChannel calls, `openPlayStoreListing(packageName)`, and `openAppSystemSettings(packageName)` with `PlatformException`/`MissingPluginException` handling.
  4. **Unit & Regression Tests (`test/app_policy_association_test.dart`, `android/app/src/test/kotlin/com/example/enprive/CompanionTileAndResolverTest.kt`)**:
     - Added 32 Flutter unit/channel tests covering all 16+ association scenarios, display-name ambiguity (`AppIdentityCandidate`), strict non-ownership invariants across all 7 states, UTC `evaluatedAt`/JSON round-tripping, P2-1 `fromJson` sample-fixture hardening (missing/unknown/mismatched/malformed JSON + non-fixture preservation), P2-2 embedded prose Play Store `?id=` attribution + single trailing sentence punctuation trimming + malformed URL rejection, and `CompanionBridge` MethodChannel behaviors.
     - Extended `CompanionTileAndResolverTest` with JVM unit tests 15–19 covering Play Store `market://` and HTTPS fallback specs, share-back instructions, unavailable store/browser guidance, `Settings.ACTION_APPLICATION_DETAILS_SETTINGS` `package:` specs, invalid package rejection, and `ExternalNavigationResult.toMap()`.
  5. **Post-Audit P2 Hardening (`app_policy_association.dart`)**:
     - **P2-1**: Hardened `AppPolicyAssociationReport.fromJson()` so `sampleFixture` is restored only with a registered `sampleFixtureId` matching `selectedPackageName` (degrading invalid/unknown/mismatched records to `userLinkedUnverified` while stripping `sampleFixture`/`AssociationMatchSource.sampleFixture`), and required blank `packageName` in `evaluate()` rather than matching `normalizedPackage == null` on invalid non-blank strings.
     - **P2-2**: Attributed embedded `?id=<selected_pkg>` URLs inside `policyText` to `AssociationMatchSource.policyText` rather than canonical `policyUrl`, trimmed single trailing sentence punctuation (`,` `;` `:` `!` `?` and single `.` while preserving malformed `..`), and rejected hostless URLs in `_parseWebOrMarketUri()`.
     - **P2-3**: Explicitly documented the boundary between standalone policy review (`unlinked`), permission-only inspection (`missingPolicyPermissionOnly`), and `unlinked` association for D5.3-C/D callers.
- **Challenges & Root-Cause Fixes**:
  - Japanese test phrase `'学習アプリのプライバシーポリシーです'` initially missed `[\p{L}\p{N}]+` token matching because CJK/Japanese text does not separate app nouns from trailing particles (`アプリ`) with spaces; added a compact contiguous script match limited strictly to CJK/Kana/Hangul tokens while keeping Latin matching word-boundary strict.
- **Verification Status**:
  - `flutter analyze`: **0 issues**
  - `flutter test`: **151 / 151 passed** (`119` existing + `32` tests in `test/app_policy_association_test.dart`)
  - `cd android && ./gradlew :app:testDebugUnitTest --rerun-tasks --console=plain`: **48 / 48 passed** across 4 suites (`CompanionTileAndResolverTest`: 19, `DocumentTextExtractorTest`: 4, `HybridAiPolicyTest`: 17, `IncomingShareRouterTest`: 8; `0` skipped, `0` failures, `0` errors)
  - `flutter build apk --debug --target-platform android-arm64`: Built `build/app/outputs/flutter-apk/app-debug.apk` cleanly.
  - `git diff --check`: **0 issues**.
- **Next Immediate Action & Recommended Model**:
  - Committed (`5d21de73dc502b122f1c57350030090148e698b7`) and pushed D5.3-B to `origin/feature/m3-expressive-rebrand`, followed by D5.3-C below.
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

## Iteration 39: D5.3-C — Installed App Picker Redesign (2026-11-18)

- **Branch / Commit State**: `feature/m3-expressive-rebrand` atop `5d21de7` (uncommitted D5.3-C working tree awaiting review; zero commits/pushes made)
- **What Was Built & Modified**:
  1. **Redesigned `InstalledAppPickerSheet` (`lib/widgets/installed_app_picker_sheet.dart`)**:
     - Added pure `InstalledAppPickerModel` helpers (`latestSavedReceiptByPackage`, `statusForPackage`, `recentCheckedApps`, `filterApps`, `toIdentityCandidates` mapping to D5.3-B `AppIdentityCandidate`) and enums `InstalledAppFilter` / `InstalledAppReviewStatus`.
     - Removed the duplicate full EduTrack Classroom and CalmMath Kids bento cards when real installed applications exist; retained a single compact optional sample action (`Key('app_picker_empty_sample_action')`) only when `listLaunchableApps()` returns an empty list and sample policy text is supplied.
     - Removed the silent `.take(25)` cap and switched the app list from eager `Column` cards inside `ListView` to a lazy `SliverList.builder` inside `CustomScrollView` with a pinned `M3ESearchBar` and wrapped `EnpriveFilterChip` filters (`All apps`, `Downloaded`, `System`) that remain accessible while scrolling large lists without rescanning `PackageManager`.
     - Rendered transparent application rows combining `InstalledAppIcon` (cached), wrapped/ellipsized app name, LTR full package identifier, neutral receipt-backed status (`Policy review saved`, `Permissions inspected`, `Not reviewed`), and RTL-mirrored chevron, with `48dp` minimum interactive touch targets and compact `<600dp` (`16dp` margins) / expanded (`720dp` max width) responsive rules.
     - Added in-memory **Recently checked** section (up to 3 unique installed packages sorted by latest saved receipt `createdAt`, excluding standalone and synthetic sample receipts, hidden during active search/filtering).
  2. **Persisted Receipt Wiring (`lib/main.dart`, `lib/screens/companion_screen.dart`)**:
     - Passed `savedReceipts` from `HomeScreen` (`_savedReceipts`) and `CompanionScreen` (`widget.savedReceipts` — persisted receipts only, excluding unsaved session drafts) to `InstalledAppPickerSheet.show(...)`.
  3. **Localization Template Keys (`lib/l10n/app_en.arb`, regenerated `lib/l10n/app_localizations*.dart` & `untranslated_messages.json`)**:
     - Added 10 template English ARB keys (`appPickerFilterAll`, `appPickerFilterDownloaded`, `appPickerFilterSystem`, `appPickerRecentlyChecked`, `appPickerStatusPolicySaved`, `appPickerStatusPermissionsInspected`, `appPickerStatusNotReviewed`, `appPickerSearchHint`, `appPickerEmptyInstalledTitle`, `appPickerEmptyInstalledBody`) and regenerated localizations via `flutter gen-l10n` without adding unreviewed machine translations to the other 11 `.arb` files.
  4. **Regression Tests (`test/installed_app_picker_sheet_test.dart`, `test/theme_and_deni_lod_test.dart`, `test/quick_settings_companion_test.dart`)**:
     - Added comprehensive tests covering empty state + compact optional sample action, absence of duplicate synthetic cards when apps exist, lazy 120-app rendering without rescanning, name & package search, Downloaded & System filtering, Recently checked deduplication/ordering/3-cap, neutral receipt statuses + `AppIdentityCandidate` conversion, distinguishable same-name apps, `360dp`/`900dp`/`200%` text scale + `>=48dp` targets, Arabic RTL, Light/Dark WCAG AA (`>=4.5:1`) contrast, and `AndroidManifest.xml` non-`QUERY_ALL_PACKAGES` guard.
- **Challenges & Root-Cause Fixes**:
  - Moving `M3ESearchBar` into the pinned header placed `EditableText`'s internal horizontal `Scrollable` before `CustomScrollView` in tree order, so explicit `find.descendant(of: find.byType(CustomScrollView), matching: find.byType(Scrollable))` keeps scroll tests targeting the vertical app list; `M3EMaterialApp` requires `EnpriveM3ETheme.localizationsDelegates` (modern + legacy Material localization delegates) for Arabic locale rendering.
- **Verification Status**:
  - `flutter analyze`: **0 issues**
  - `flutter test`: **162 / 162 passed** (`test/installed_app_picker_sheet_test.dart` + all existing suites)
  - `cd android && ./gradlew :app:testDebugUnitTest --rerun-tasks --console=plain`: **48 / 48 passed** (`CompanionTileAndResolverTest`: 19, `DocumentTextExtractorTest`: 4, `HybridAiPolicyTest`: 17, `IncomingShareRouterTest`: 8)
  - `flutter build apk --debug --target-platform android-arm64`: Built cleanly.
- **Next Immediate Action & Recommended Model**:
  - Await D5.3-C review before starting D5.3-D (`UnifiedPolicyIntakeSheet`). Do not commit or push yet.
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

### Iteration 39a: D5.3-C — Accessibility & State-Synchronization Hardening (P1-1, P2-1, P2-2, P2-3) (2026-11-18/19)

- **Branch / Commit State**: `feature/m3-expressive-rebrand` atop `5d21de7` (uncommitted; zero commits/pushes). Model: Claude Opus 5.5.
- **What Was Changed**:
  1. **P1-1 Duplicate TalkBack announcements** (`installed_app_picker_sheet.dart`): `M3ECard` forwards the curated `semanticLabel` with `excludeSemantics: false`, so child `Text` widgets merged into the button node. Wrapped the visual children of `_InstalledAppRowTile` and `_CompactEmptySampleAction` in `ExcludeSemantics`; button role and tap action preserved on the parent.
     - Before (observed via `tester.ensureSemantics()`): `"Talkback Notes, com.example.talkback, Not reviewed\nTalkback Notes\ncom.example.talkback\nNot reviewed"` and `"Try a sample app check, Synthetic example\nTry a sample app check\n…"`.
     - After: `"Talkback Notes, com.example.talkback, Not reviewed"` / `"Try a sample app check, Synthetic example"`, `isButton`, `SemanticsAction.tap`, each element announced once.
  2. **P2-1 Companion Recently-checked freshness** (`companion_screen.dart`): added `_persistedReceiptsForPicker()` merging `widget.savedReceipts` with session receipts passing `_isSessionReceiptPersisted` (dedup by ID); unsaved drafts excluded. Negative control: test fails when reverted to `widget.savedReceipts`.
  3. **P2-2 Insufficient policy material status**: new `InstalledAppPickerModel.hasCompletedPolicyReview` (only `validated` / `cloudUnavailableLocalFallback`, non-empty `snapshotText`, not permission-only). Used by `statusForPackage` and both equal-timestamp tie-breakers; everything else with a receipt reports `Permissions inspected`.
  4. **P2-3 Coverage**: `receiptRepository` fallback when `savedReceipts` omitted; empty app list with empty sample text hides sample action; with valid sample text shows it.
  5. **Localization manifest**: `untranslated_messages.json` contains exactly the 10 new picker keys for all 11 secondary locales; secondary `.arb` files unchanged; retained as tracked manifest for D5.3-F.
- **Tests added**: `test/installed_app_picker_sheet_test.dart` 16–28 (TalkBack ×2, P2-2 ×8, P2-3 ×3); `test/receipt_save_state_machine_test.dart` 13 (P2-1, additive-only diff with opt-in `withLaunchableApps` mock).
- **Challenges**: `dart format` on `receipt_save_state_machine_test.dart` reformatted 113 unrelated lines; reconstructed an additive-only version from HEAD (verified identical after formatting). `companion_screen.dart` edited via script to avoid IDE format churn (+16 lines only).
- **Verification Status**: `git diff --check` clean; `flutter analyze` 0 issues; `flutter test` **176 / 176 passed**; Gradle `:app:testDebugUnitTest --rerun-tasks` **48 / 48 passed** (19 / 4 / 17 / 8); debug arm64 APK build recorded in the hardening report. Physical-device TalkBack verification **not executed** (widget-test semantics only).
- **Next**: Await D5.3-C commit authorization; then D5.3-D. Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

## Iteration 40: D5.3-D Phase 0 & Phase 1 — Working-Tree Recovery, Intake Domain Models & PolicyIntakeCoordinator (2026-11-19)

- **Branch / Commit State**: `feature/m3-expressive-rebrand` atop `fa2aaf651146351aac769459c83a5bac9fde5050` (D5.3-C pushed; Phase 1 audited and authorized for commit without pushing). Model: Orchestrator.
- **What Was Built & Verified**:
  1. **Phase 0 (Trustworthy Working-Tree Recovery)**: Backed up IDE-modified diffs for `lib/screens/companion_screen.dart` and `lib/widgets/why_this_finding_sheet.dart` outside the repo (`scratch/d53d_phase0_backup.diff`), verified zero intentional work (100% whitespace/formatting churn + an accidental stale-buffer revert of D5.3-C's `_persistedReceiptsForPicker()`), restored both files cleanly to `HEAD` (`fa2aaf65`), and confirmed `_persistedReceiptsForPicker()` intact.
  2. **Phase 1A (`lib/domain/intake/policy_intake_models.dart`)**: Created immutable domain contracts separating `SelectedAppReference` (on-device identity & `forTrustedSample` factory), sealed `PolicyLocator` (`TextPolicyLocator`, `UrlPolicyLocator`, `DocumentPolicyLocator`, `SampleFixturePolicyLocator`), `CapturedPolicySnapshot` (runtime-enforced sufficiency + non-empty SHA-256 + URL `retrieved` requirement + non-failed status), `PolicyIntakeFailureKind`, and sealed `PolicyIntakeOutcome` (`PolicyIntakeSuccess` / `PolicyIntakeFailure` preserving locator on every failure and blocking non-fixture `sampleFixture` provenance).
  3. **Phase 1B/1C (`lib/services/intake/policy_intake_coordinator.dart`)**: Created UI-independent `PolicyIntakeCoordinator` and injectable `PolicyDocumentPlatformBridge` / `HybridAiDocumentPlatformBridge`, orchestrating `PolicyUrlRetriever`, `PolicySufficiencyValidator`, `PolicyIntakeHelper`, `AppPolicyAssociationEvaluator` (D5.3-B), and document extraction without triggering AI inference, `CloudConsentSheet`, or SQLite writes.
  4. **Phase 1D (`lib/services/network/policy_url_retriever.dart`)**: Added `PolicyUrlCancellationToken` (with `hasActiveListeners` inspection hook) and additive `cancelToken` + `hasSelectedApp` parameters on `fetchPolicy(...)` and `validateDestination(...)`, closing each created `http.Client` once across DNS validation, redirects, headers, and response-body streaming while cancelling timers, detaching streams, removing listeners on every completion path, and guarding synchronous streams.
  5. **Phase 1F Tests (`test/policy_intake_coordinator_test.dart`, `test/policy_url_retriever_test.dart`)**: Added comprehensive pure-Dart coordinator and URL cancellation/provenance tests (including exact-once client close, listener cleanup, initial DNS cancel, and synchronous stream coverage).
- **Verification Status**: `git diff --check` clean; `flutter analyze` **0 issues**; full `flutter test` **193 / 193 passed**.
- **Next Immediate Action & Recommended Model**:
  - Commit Phase 1 on `feature/m3-expressive-rebrand` (`feat(intake): establish unified policy intake domain and coordinator`) without pushing, and await explicit approval before starting **Phase 2 (`UnifiedPolicyIntakeSheet`)**.
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

## Iteration 41: D5.3-D Phase 2 — UnifiedPolicyIntakeSheet (2026-11-19)

- **Branch / Commit State**: `feature/m3-expressive-rebrand` atop pushed Phase 1 commit `72f0bff0db1c40982575281e7c5c053f2bafc305`; audited and committed locally as `feat(intake): add reusable unified policy intake sheet` (not pushed). Model: **Claude Opus 5.5 / Gemini 4 Argon** (planned/executed cleanly across Plan-Execute cadence).
- **What Was Built & Verified**:
  1. **Reusable M3E Intake Sheet (`lib/widgets/intake/unified_policy_intake_sheet.dart`)**: Implemented `UnifiedPolicyIntakeSheet.show(...)`, `PolicyIntakeSheetConfig`, `PolicyIntakeMode`, `InstalledAppSelector`, and `PlayStoreListingOpener`, supporting Paste text, Public URL, and Local Document (`PDF`, `TXT`, `DOCX`) while delegating all retrieval, SSRF/redirect checks, sufficiency validation, SHA-256 provenance, and D5.3-B identity evaluation strictly to a required `PolicyIntakeCoordinator` (zero duplicated Phase 1 logic, zero AI/consent/SQLite side effects, and zero caller migrations yet).
  2. **Final Audit Config & Lifecycle Hardening**: Removed redundant `hybridBridge`, `urlRetriever`, and `savedReceipts` dependencies from `PolicyIntakeSheetConfig`; narrowed imports; fixed unlocked pre-selected `_selectedApp` card visibility when `onSelectInstalledApp` is omitted (showing Remove without Change); added `_hasPopped` double-pop protection (`_popOnce`), `_isSelectingApp` re-entrancy locking, unified `_cancelInFlightOperation()`, synchronous cancel-on-dismiss via Close button and `PopScope` (barrier scrim & system Back), title-edit invalidation of stale warnings, and calm idle reset on document picker cancel.
  3. **Optional & Locked App Context + Association Warnings + Play Store Link**: Supported optional installed-app selection/change/removal, locked app context via `initialSelectedApp` or `initialFailure?.selectedApp`, Play Store convenience linking via `onOpenPlayStoreListing` or `CompanionBridge.openPlayStoreListing` (without scraping or discarding URL/app/mode/title/error state), and non-blocking D5.3-B warning actions (`Continue anyway`, `Change selected app`, and `Inspect policy without app` for Paste/URL).
  4. **Localization (`lib/l10n/app_en.arb`, `app_localizations*.dart`, `untranslated_messages.json`)**: Added 29 English template `intake*` keys strictly to `lib/l10n/app_en.arb`, regenerated localization files via `flutter gen-l10n`, preserved root `untranslated_messages.json` with 39 keys (10 D5.3-C + 29 D5.3-D) across all 11 secondary locales (`ar`, `de`, `es`, `fr`, `hi`, `it`, `ja`, `ko`, `pt`, `ru`, `zh`), and left all 11 secondary `.arb` files untouched.
  5. **Widget Tests (`test/unified_policy_intake_sheet_test.dart`)**: Added 11 deterministic fake-backed widget tests covering all 3 modes, failure recovery, busy/mode-switch locks, Cancel fetch, System Back/scrim dismissal, late document disposal, double-pop guard, prefilled OS shares, optional removal -> `unlinked`, URL without-app, genuine `ambiguousIdentity`, fresh `Change selected app` re-evaluation, locked `unmatched` warning, callback + native `CompanionBridge` Play Store state preservation, TalkBack semantics (`>= 48dp` targets), Arabic RTL (with LTR package/URL), `360dp` compact + `200%` text scaling, `900dp` tablet width clamp (`<= 720dp`), and Light/Dark WCAG AA (`>= 4.5:1`) contrast. Physical-device TalkBack verification was not executed in this CLI pass.
- **Verification Status**: `git diff --check` clean; `flutter analyze` **0 issues**; `flutter test test/unified_policy_intake_sheet_test.dart` **11 / 11 passed**; full `flutter test` **204 / 204 passed**.
- **Next Immediate Action & Recommended Model**:
  - Await explicit approval (and push decision if desired) before starting **Phase 3 (Caller Migration across `CompanionScreen`, `ReviewResultScreen`, `HomeScreen`, and OS intents)**; keep physical-device TalkBack validation scheduled on hardware.
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

## Iteration 42: D5.3-D Phase 3a — Quick Settings Companion Migration (2026-11-20)

- **Branch / Commit State**: `feature/m3-expressive-rebrand` atop pushed Phase 2 commit `98c93f566fad00cd147e257eee9eab1dd2950d40`; audited and committed locally as `feat(companion): migrate policy intake to unified sheet` (not pushed; zero Phase 3b/3c changes). Model: **Gemini 4 Neon**.
- **What Was Built & Modified**:
  1. **Companion Unified Intake Migration (`lib/screens/companion_screen.dart`)**:
     - Deleted the duplicated `_CompanionAttachPolicySheet` (`_CompanionAttachPolicySheetState`) and replaced inline URL fetching / `PolicySufficiencyValidator` logic inside `_attachAndAnalyzePolicy` with `UnifiedPolicyIntakeSheet.show(...)` backed by one authoritative `PolicyIntakeCoordinator` (injectable via optional `CompanionScreen.intakeCoordinator`, defaulting to `PolicyIntakeCoordinator(urlRetriever: widget.urlRetriever, hybridBridge: widget.hybridBridge)` so `main.dart` remains untouched).
     - Constructed a locked `SelectedAppReference(isLocked: true)` from the confirmed Companion app (`_confirmedPackageName`, `_confirmedAppLabel`, on-device `_resolution?.candidates` peer candidates, and valid `_existingConfirmedAppSnapshot` when available — returning `null` instead of fabricating an empty snapshot when permission metadata is unavailable).
     - Enabled **Paste text**, **Public URL** (with `CompanionBridge.openPlayStoreListing` helper), and **Local Document (`PDF`, `TXT`, `DOCX`)** intake directly inside Companion while keeping errors, retries, cancellation, and D5.3-B association mismatch / ambiguity warnings inside `UnifiedPolicyIntakeSheet`.
  2. **Review Execution, Cloud Consent Parity & Final Audit Hardening**:
     - Added `_runPolicyReviewForIntake(PolicyIntakeSuccess, expectedAppSeq: ...)` refreshing permissions through `_intakeCoordinator.hydrateAppPermissions(...)` (reusing only genuine on-device observations, never passing package lists or permissions to cloud prompts).
     - Fixed Companion's `CloudConsentSheet` parity defect in both policy reviews and `_askDeni`: passes raw `policyText` plus `canonicalRedactedPreview: canonicalPayload` (`outcome.redactedPreview ?? ReviewCoordinator.canonicalCloudPayload(policyText)`) to `CloudConsentSheet.show(...)` (avoiding double redaction and preserving exact `Masked (N)` counts) and forwards the identical `canonicalPayload` as `canonicalRedactedPayload` to `widget.coordinator.runPolicyReview(...)`.
     - Exposed `companion_update_policy_btn` (`Check updated privacy policy`) alongside `ReviewProgressCard` when a verified receipt already exists, linked `supersedesReceiptId` against `_persistedReceiptsForPicker()` with strictly distinct unsaved draft IDs and monotonic `createdAt`, added `_isOpeningIntakeSheet` modal double-tap protection, checked `_appContextSequence` after every async boundary, and cancelled active policy/Ask Deni jobs immediately on app switch, `_finishCompanion()`, and `dispose()`.
  3. **Expanded Test Coverage (`test/quick_settings_companion_test.dart`, `test/receipt_save_state_machine_test.dart`)**:
     - Updated Companion intake interactions in Tests 11–13 of `receipt_save_state_machine_test.dart` to exercise `UnifiedPolicyIntakeSheet`, and added Test 14 verifying updated-policy reviews against an existing saved receipt (distinct draft ID, `supersedesReceiptId`, discard preserving historical receipt, explicit Save keeping both).
     - Added 4 Phase 3a E2E widget tests in `quick_settings_companion_test.dart` covering URL 404 retry + locked identity + Play Store link + unmatched/ambiguous warnings, PDF/TXT/DOCX document intake + picker cancel + password-protected failure recovery, `CloudConsentSheet` byte-for-byte canonical payload parity + zero permission leakage + local/denied/unavailable/cancel flows, and AppBar Close return-to-previous-app + no fabricated permission snapshot + app-switch stale async guard + disposal-with-pending-review cleanup. Physical-device Quick Settings / TalkBack verification remains outstanding on Android hardware.
- **Verification Status**: `git diff --check` clean; `flutter analyze` **0 issues**; `flutter test test/quick_settings_companion_test.dart test/receipt_save_state_machine_test.dart` **24 / 24 passed**; full `flutter test` **209 / 209 passed**; `flutter build apk --debug --target-platform android-arm64` succeeded.
- **Next Immediate Action & Recommended Model**:
  - Await explicit authorization before pushing or starting **Phase 3b (`ReviewResultScreen` migration)**; keep physical-device TalkBack and Quick Settings Companion return verification scheduled on Android hardware.
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

## Iteration 43: D5.3-D Phase 3b — ReviewResultScreen Migration (2026-11-21)

- **Branch / Commit State**: `feature/m3-expressive-rebrand` atop pushed Phase 3a commit `066248c253661a63a7e64ef1cf6f5755cfa26f5f`; final-audited, committed (`feat(review): migrate policy intake to unified sheet`), and pushed to `origin/feature/m3-expressive-rebrand`. Model: **Gemini 4 Argon / Claude Opus 5.5**.
- **What Was Built & Modified**:
  1. **Unified Policy Intake Integration (`lib/screens/review_result_screen.dart`)**:
     - Deleted the duplicated `_AttachPolicyMode`, `_AttachedPolicyInput`, and `_AttachPolicySheet` / `_AttachPolicySheetState` (~387 lines) along with newly unused imports (`material_3_expressive`, `policy_sufficiency.dart`, `policy_intake_helper.dart`).
     - Added optional backwards-compatible `intakeCoordinator` and `companionBridge` constructor dependencies (leaving `lib/main.dart`, `lib/screens/companion_screen.dart`, Phase 1/2 contracts, D5.3-B evaluator, `ReviewCoordinator`, SQLite schema, `pubspec.yaml`, and `android/` completely untouched).
     - Initialized one authoritative `PolicyIntakeCoordinator` (`_resolveIntakeCoordinator()`) refreshed in `didUpdateWidget`, and routed all 4 existing attachment entry points (hero source/policy attachment chip, hero primary CTA, permission-only card CTA, and `review_result_attach_new_policy_btn`) through `UnifiedPolicyIntakeSheet.show(...)`.
     - Built locked `SelectedAppReference(isLocked: true)` strictly from a validated `AppPermissionSnapshot` (`_validPermissionSnapshot` requires non-empty `packageName`, never fabricating an observation when missing or malformed), differentiated initial (`addAppPrivacyPolicyBtn`) vs updated-policy (`Update privacy policy for <title>`) presentation with prefilled URL locator when updating a URL-sourced receipt, enabled all 3 modes (Paste, Public URL with Google Play Store helper, and PDF/TXT/DOCX local documents), and preserved redirect provenance (`Redirected from:`), SHA-256 hash, and non-persisted in-memory D5.3-B association notices (`review_result_association_notice`).
  2. **Review Execution, Consent Parity, Lifecycle & Accessibility Hardening**:
     - Audited and preserved `CloudConsentSheet` byte-for-byte `canonicalRedactedPreview` / `canonicalRedactedPayload` parity, per-operation consent, zero permission/inventory leakage into cloud prompts, `EvidenceValidator` matching, and deterministic local fallback.
     - Preserved D5.3-A receipt lifecycle guarantees: first-review attachment stays an unsaved `draft` (0 writes); updated-policy attachment against a saved receipt keeps the historical snapshot untouched, generates a guaranteed-distinct draft ID with monotonic `createdAt`, anchors `supersedesReceiptId` to `_persistedBaselineReceipt.id`, enters `modifiedSavedDraft`, requires explicit Save, and leaves historical records intact on Discard.
     - Added `_isOpeningAttachSheet` double-launch guard, `_isExiting` double-pop guard, `_cancelInFlightAttachSilently()` on `dispose()` and `didUpdateWidget` receipt changes (cancelling exact `${reqId}_appcheck` for cloud jobs), and fixed a `360dp / 200%` text-scale overflow in `ReviewResultScreen`'s snapshot button and SHA-256 copy row.
  3. **Tests (`test/review_result_unified_intake_test.dart`, `test/receipt_save_state_machine_test.dart`, `test/p0_blocker_closure_widget_test.dart`, `test/widget_test.dart`)**:
     - Updated existing `ReviewResultScreen` attachment tests in `receipt_save_state_machine_test.dart` (Tests 6 & 8), `p0_blocker_closure_widget_test.dart`, and `widget_test.dart` to drive `UnifiedPolicyIntakeSheet`.
     - Added 6 comprehensive Phase 3b E2E widget tests in `test/review_result_unified_intake_test.dart` covering Paste/URL/PDF/TXT/DOCX for both initial and updated attachment, 404 URL retry & Play Store helper, document cancel & password-protected recovery, locked app identity & invalid-snapshot non-fabrication, D5.3-B unmatched & ambiguous warnings (non-persisted), redirect provenance & SHA-256, `CloudConsentSheet` parity / denial / local scan / HTTP 429 fallback / zero permission leakage, D5.3-A Save/Discard/multi-update `supersedesReceiptId` & historical immutability, on-device & cloud (`_appcheck`) cancellation / late-response suppression / `didUpdateWidget` receipt replacement / disposal / double-tap safety, and `360dp / 200%` TalkBack semantics.
- **Challenges & Fixes**:
  - The new `360dp / 200%` accessibility test uncovered a 62px horizontal `RenderFlex` overflow in `ReviewResultScreen`'s `"View reviewed policy snapshot"` `TextButton.icon`; resolved by replacing with a flexible wrapping `TextButton` row and changing `_SourceProvenanceBlock`'s SHA-256 copy row to `Wrap`.
  - During the final source audit, added Test 6 to explicitly lock in cloud-inference cancellation (`${reqId}_appcheck` parity and late-result suppression) and `didUpdateWidget` receipt swap protection while `UnifiedPolicyIntakeSheet` is active.
- **Verification Status**: `git diff --check` clean; scope guard `SCOPE_CLEAN`; dead-code check `ZERO_LEFTOVER_CODE`; `flutter analyze` **0 issues**; focused `test/review_result_unified_intake_test.dart` **6 / 6 passed**; focused `test/receipt_save_state_machine_test.dart` **14 / 14 passed**; full `flutter test` **215 / 215 passed**; `flutter build apk --debug --target-platform android-arm64` succeeded (`build/app/outputs/flutter-apk/app-debug.apk`). Physical-device TalkBack, real SAF document picking, and live Play Store intent checks remain manual hardware checks.
- **Next Immediate Action & Recommended Model**:
  - Await explicit authorization before starting **Phase 3c (`HomeScreen` / OS intent migration)**.
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

## Iteration 44: Step A / B1 - Android DOCX Parser Remediation (2026-11-21)

- **Branch / Commit State**: `fm/enprive-docx-fix` atop `feature/m3-expressive-rebrand` HEAD `67e6046`; committed locally as `fix(docx): extract DOCX with a hardened streaming pull parser on Android` (not pushed; push and PR into `feature/m3-expressive-rebrand` await approval). Model: **Claude Opus 5.5**.
- **Root Cause (P1)**: `DocumentTextExtractor.extractDocx` built a DOM `DocumentBuilderFactory` and called five Xerces `setFeature`s. Android's Harmony `DocumentBuilderFactoryImpl` throws `ParserConfigurationException` on the first one, and the blanket `catch (_: Exception)` reported every DOCX (valid or not) as `corrupt` / "Could not parse DOCX XML content cleanly." Host tests passed because the JVM resolves to Xerces. Reproduced end to end on the Android 16 emulator through the unified intake sheet (ReviewResultScreen -> Attach updated privacy policy -> Document -> SAF).
- **What Was Built & Modified**:
  1. **Streaming extractor (`DocumentTextExtractor.kt`)**: Replaced the DOM block and recursive walk with `readDocxText`, an `XmlPullParser.nextToken()` loop. `FEATURE_PROCESS_NAMESPACES` on and `FEATURE_PROCESS_DOCDECL` explicitly off (never `android.util.Xml.newPullParser()`, which turns it on). Fails closed on any `DOCDECL`, on non-predefined `ENTITY_REF`, past element depth 512 (`MAX_DOCX_ELEMENT_DEPTH`), and on unclosed or missing root elements; output capped at `MAX_DOCX_TEXT_CHARS`. Paragraph/row/cell/tab/break semantics and `delText`/`instrText` skipping match the DOM walk; CDATA text is now kept (the DOM walk dropped it). ZIP entry/uncompressed/`document.xml` caps, OLE2 and `EncryptedPackage` detection, and all statuses and messages are unchanged.
  2. **Failure separation**: `XmlPullParserException`, `IOException` and fail-closed rejections map to `corrupt`; the text cap maps to `too_large` ("DOCX text stream exceeds local safety limits."); parser creation/configuration or any other failure maps to the existing `read_error` status with "Could not extract DOCX document locally." and logs only the exception class name (`EnpriveDocExtractor`). No Dart mapping change was needed.
  3. **Injectable parser**: `extractFromBytes` / `extractDocx` take an optional `xmlPullParserFactory` (defaults to the platform `XmlPullParserFactory`); the extractor configures every parser it receives.
  4. **`DocumentUriExtractor.kt`**: Moved `MainActivity.extractDocumentFromUri` verbatim into `DocumentUriExtractor.extract(contentResolver, uri, declaredMime)` so the content:// path (metadata, size cap, permission handling) runs in instrumented tests. Behaviour and log tag unchanged; MainActivity's two call sites now delegate.
  5. **Tests**: Host JVM (`DocumentTextExtractorTest.kt` + `HostXmlPullParsers.kt`): a SAX-backed `XmlPullParser` (android.jar exposes no StAX) that reports DTDs instead of refusing them, plus a scripted token parser, cover layout (paragraphs, tables, tabs, breaks, entities), namespaces, deleted text/field instructions, DOCTYPE, external entity, billion laughs, depth cap (512 ok / 513 / 60,000), output cap, truncated/no-root input, parser configuration and setup failures, entry/size limits, `EncryptedPackage`, and missing `document.xml`. Instrumented (`src/androidTest`, `AndroidJUnitRunner`, 16 tests) runs the production parser on device with a real LibreOffice 7.6.7.2 DOCX (`enprive_libreoffice_policy.docx`, generated from the bundled `.fodt` with tracked deletion and a `PAGE` field), the synthetic QA DOCX, all B1 cases 1-13, a MediaStore content:// DOCX (filename, MIME, byte length, channel keys) and a permission-denied content:// URI (case 14).
  6. **Config**: Only `testInstrumentationRunner` plus `androidTestImplementation` `androidx.test:runner:1.7.0` and `androidx.test.ext:junit:1.3.0` in `android/app/build.gradle.kts`.
- **Challenges & Fixes**:
  - The first instrumented run caught a device-only gap: KXmlParser's `nextToken()` returns `END_DOCUMENT` on truncated XML instead of throwing, so a cut-off `document.xml` came back `empty`. `readDocxText` now rejects input that ends with open elements or without a root.
  - The unit-test classpath is android.jar, which has no `javax.xml.stream`, so the host adapter uses the JDK SAX parser and replays parse errors in token order.
  - `connectedDebugAndroidTest` uninstalls the app after a run by default; runs used `-Pandroid.injected.androidTest.leaveApksInstalledAfterRun=true` to keep the installed app and its data.
- **Verification Status** (device results are Android 16 emulator, Pixel_9 AVD, not physical): `flutter analyze` **0 issues**; full `flutter test` **215 / 215 passed**; `./gradlew :app:testDebugUnitTest` **59 / 59 passed**; `./gradlew :app:connectedDebugAndroidTest` **16 / 16 passed**; `flutter build apk --debug --target-platform android-arm64` succeeded. Emulator before/after via SAF: pre-fix build showed "Could not parse DOCX XML content cleanly."; fixed build extracted the QA DOCX and the LibreOffice DOCX and kept DOCX provenance (filename, MIME, status, SHA-256). Physical Realme `RMX5303` verification is still pending.
- **Next Immediate Action & Recommended Model**:
  - Await push approval, then open the PR into `feature/m3-expressive-rebrand`; run the DOCX SAF and instrumented checks on the Realme when it is available.
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

## Iteration 45: Step C / B4 & E1 - Picker Search Clear Button Accessibility & Permanent URL Failure Retry Guard (2026-11-21)

- **Branch / Commit State**: `fm/enprive-picker-clear` atop `origin/feature/m3-expressive-rebrand` HEAD `8f22b69`; committed locally (not pushed; push and PR into `feature/m3-expressive-rebrand` await approval). Model: **Gemini 4 Neon**.
- **Root Causes**:
  1. **Defect 4 / B4 (P2 — Picker search clear button)**: `InstalledAppPickerSheet` enabled `M3ESearchBar(showClearButton: true)` (`material_3_expressive` 1.2.1). Inside the package, `M3EIconButton` wraps its actionable focusable/tappable node inside a non-container `Semantics(button: true, label: tooltip)` with hardcoded English `'Clear'`. The non-container label leaked upward into the parent search field (`"Search by app or package name…\nClear"`) while leaving the actionable clear button node unlabeled.
  2. **E1 (Minor — "Retry fetch" dead end)**: `PolicyIntakeCoordinator.captureFromUrl` returned `canRetrySameLocator: true` for every unusable URL retrieval, including SSRF-blocked destinations (`unsafeDestination`), invalid/malformed URLs (`invalidUrl`), oversized responses (`sizeExceeded`), and unsupported content types (`unsupportedContentType`), causing `UnifiedPolicyIntakeSheet` to offer `"Retry fetch"` for destinations guaranteed to be rejected again.
- **What Was Built & Modified**:
  1. **Accessible Localized Picker Clear Action (`lib/widgets/installed_app_picker_sheet.dart`)**: Set `showClearButton: false` on `M3ESearchBar` (without forking or patching `material_3_expressive`) and provided a trailing Flutter `IconButton` (`Key('app_picker_clear_search_btn')`) rendered only when `_searchQuery.isNotEmpty`, with `tooltip: l10n.tooltipClearSearch`, explicit `48×48dp` minimum constraints, and `_clearSearch()` clearing both `_searchController` and `_searchQuery` to restore the app list while keeping active filter chips intact. Receipts search bar, developer preview screen, `enprive_tactile_button.dart`, and `enprive_review_hero_card.dart` were left untouched.
  2. **Permanent vs. Transient URL Retry Policy (`lib/services/intake/policy_intake_coordinator.dart`, `lib/widgets/intake/unified_policy_intake_sheet.dart`)**: Added `_canRetryUrlFailure` returning `false` for `unsafeDestination`, `invalidUrl`, `sizeExceeded`, and `unsupportedContentType`, while keeping `true` for transient/recoverable failures (`timeout`, `networkError`, `httpError`, `cancelled`, `emptyOrErrorPage`, `insufficientPolicy`). Updated `_urlRecoveryHint` to direct users to edit the URL, paste text, or import a local document. Added `_urlFocusNode` and an explicit `Edit URL` (`Key('intake_recovery_edit_url_btn')`, `>= 48dp` target) recovery action in `UnifiedPolicyIntakeSheet` when `_mode == PolicyIntakeMode.url && !failure.canRetrySameLocator` that focuses and selects the URL input for immediate replacement alongside `Paste text instead` and `Import document`.
  3. **Localization (`lib/l10n/app_en.arb`, regenerated `lib/l10n/app_localizations*.dart`, `untranslated_messages.json`)**: Added English template keys `tooltipClearSearch` (`"Clear search"`) and `intakeRecoveryEditUrl` (`"Edit URL"`) strictly to `lib/l10n/app_en.arb`, regenerated localization files via `flutter gen-l10n`, and tracked both keys as untranslated across all 11 secondary locales in `untranslated_messages.json` (41 keys each; zero secondary `.arb` files modified, preserving D5.3-C/D conventions for human review in D5.3-F).
  4. **Regression Tests (`test/installed_app_picker_sheet_test.dart`, `test/policy_intake_coordinator_test.dart`, `test/unified_policy_intake_sheet_test.dart`)**: Reproduced both defects with failing tests prior to the fix, then verified all new tests pass:
     - `installed_app_picker_sheet_test.dart` Tests 29–30: empty query hides clear control; non-empty renders Flutter `IconButton` (no `M3EIconButton`) with `>= 48×48dp` target; parent search field label equals `l10n.appPickerSearchHint` and never contains `"Clear"`; actionable focusable clear button carries `l10n.tooltipClearSearch` announced exactly once; `SemanticsAction.tap` and pointer tap clear controller/query and restore list while keeping active filter chips intact without rescanning `listLaunchableApps`; Arabic RTL + `200%` text scaling (`360×800dp`) places the clear control cleanly on the trailing-left side with `>= 48dp` target and zero overflow.
     - `policy_intake_coordinator_test.dart`: expanded URL failure matrix distinguishing `unsafeDestination` (loopback, metadata, private DNS, redirect to loopback), `invalidUrl`, `sizeExceeded`, and `unsupportedContentType` (`canRetrySameLocator == false` + recovery hints) from `httpError` (404, 503), `timeout`, `networkError` (socket & DNS), `emptyOrErrorPage`, and `cancelled` (`canRetrySameLocator == true`).
     - `unified_policy_intake_sheet_test.dart` Test 2b: blocked host (`127.0.0.1`), invalid URL (`ftp://`), and oversized URL hide `Retry fetch` and offer `Edit URL` (focusing/selecting the URL field), `Paste text instead`, and `Import document`; transient `networkError` and `timeout` keep `Retry fetch` and succeed on retry.
- **Verification Status** (widget/unit & build checks only; live emulator/physical TalkBack verification remains in Step D): `git diff --check` clean; `flutter analyze` **0 issues**; full `flutter test` **218 / 218 passed** across all 19 test files; `flutter build apk --debug --target-platform android-arm64` succeeded (`build/app/outputs/flutter-apk/app-debug.apk`).
- **Next Immediate Action & Recommended Model**:
  - Await push approval before pushing `fm/enprive-picker-clear` and opening the PR into `feature/m3-expressive-rebrand`; verify live TalkBack on the picker clear button in Step D.
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

## Iteration 46: Step B / B2-B3 - Shared Accessible Tactile Pressable (2026-11-21)

- **Branch / Commit State**: `fm/enprive-a11y-button` rebased atop `feature/m3-expressive-rebrand` HEAD `f8c8dc6`; committed as `fix(a11y): shared focusable tactile pressable for tactile buttons and hero CTA` and pushed to open PR into `feature/m3-expressive-rebrand`. Models: **Claude Opus 5.5 / Gemini 4 Argon**.
- **Root Cause**: `EnpriveTactileButton` and `_HeroArrowPillButton` were a `Semantics` over a bare `GestureDetector` that fired on `onTapUp`: no focus node, no `Shortcuts`/`Actions`, no focus visual, so Tab skipped them and Enter/Space did nothing (26 call sites in 13 files, including the CloudConsentSheet decision). The hero's `Semantics` was not a container and its `Text` was not excluded, so the label merged twice (`"Add this app's privacy policy\nAdd this app's privacy policy"`).
- **What Was Built**:
  1. `lib/widgets/enprive_tactile_pressable.dart`: one container `Semantics` (button, enabled, focusable/focused, explicit `onTap`/`onFocus`, `excludeSemantics: true`) over a `FocusableActionDetector` (`ActivateIntent` + `ButtonActivateIntent`) over a `GestureDetector(excludeFromSemantics: true)` whose `onTapDown/Up/Cancel` only drive the pressed state and whose `onTap` activates. A null `onPressed` removes actions and focusability. A 3dp stadium focus ring, 2dp outside the face, in `colorScheme.onSurface` (>= 3:1 on every canvas/card/sheet surface in light and dark) is painted only when keyboard focus highlight is active.
  2. `EnpriveTactileButton` and `_HeroArrowPillButton` became stateless faces built by the primitive; visuals, pressed lip and reduced-motion behaviour unchanged. No call-site API change.
  3. Tests: `test/tactile_button_accessibility_test.dart` (14), Companion keyboard test in `test/quick_settings_companion_test.dart`, ReviewResultScreen hero + permission-only CTA test in `test/review_result_unified_intake_test.dart`, shared helpers in `test/support/keyboard_focus.dart`.
- **Challenges & Fixes**:
  - `adb shell input keyevent` injects with device id -1, which Flutter treats as a virtual IME keyboard and never switches to keyboard highlight mode, so no ring shows. Emulator keyboard checks used a real external keyboard registered through `adb shell uinput -` (shell is in the `uhid` group).
  - Semantic actions in widget tests must go through the view's `SemanticsOwner` (`tester.renderObject(f).owner!.semanticsOwner`), not `rootPipelineOwner`.
- **Verification**: 7 new widget tests and 2 screen tests failed on `8f22b69` and pass with the fix. `flutter analyze` **0 issues**; full `flutter test` **234 / 234 passed**; `flutter build apk --debug --target-platform android-arm64` succeeded. Android 16 emulator (Pixel_9 AVD, not physical), uinput hardware keyboard, `uiautomator` dumps (`01..23`): Home tactile buttons (`Check an app`, `Paste terms or URL`), `ReviewResultScreen` hero CTA (`Add this app's privacy policy` and `Ask Deni`, each a single label with no duplicate newline), unified intake submit (`Inspect policy text`), `CloudConsentSheet` both decision buttons (`Use cloud for this check`, `Review on this phone`), `CompanionScreen` tactile buttons (`Choose app manually`, `Done`), and `UnsavedReviewExitSheet` both buttons (`Save to Receipts`, `Discard without saving`) are all exposed as single-label `class=Button clickable=true focusable=true`, Tab-reachable with a visible 3dp focus ring (`focused=true`), and Enter activated each. Physical Realme `RMX5303` TalkBack/Switch Access verification remains pending (Step D).
- **Next Immediate Action & Recommended Model**: Proceed to Step D (physical Realme & emulator re-acceptance after Steps A–C) following PR review on `feature/m3-expressive-rebrand`. Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

## Iteration 47: C1.8 — Firebase App Check BoM Alignment, Debug Isolation & Process-Level Initialization (2026-11-21)

- **Branch / Commit State**: `fm/enprive-appcheck-fix` atop `origin/feature/m3-expressive-rebrand` HEAD `953c7bd` (includes merged PRs #10, #12, #13); committed and pushed for direct PR into `feature/m3-expressive-rebrand`. Model: **Gemini 4 Neon**.
- **Root Causes**:
  1. `android/app/build.gradle.kts` pinned `firebase-bom:33.7.0` alongside explicit `firebase-ai:18.2.0`, creating a 2-major-version split: Gradle resolved `firebase-appcheck:20.0.0` (via `firebase-ai:18.2.0`) while pinning `firebase-appcheck-debug` and `firebase-appcheck-playintegrity` at `18.0.0`. Bytecode (`javap`) confirmed neither `18.0.0` provider overrides `AppCheckProvider.getLimitedUseToken()` or emits `"limited_use": true`, so `useLimitedUseAppCheckTokens = true` delivered no replay protection in debug or release.
  2. `firebase-appcheck-debug` was declared with `implementation(...)`, packaging debug App Check classes into `profileRuntimeClasspath` and `releaseRuntimeClasspath`.
  3. `defaultConfig` populated `manifestPlaceholders["firebaseAppCheckDebugSecret"]`, which is dead configuration never read by any manifest or `firebase-appcheck-debug` (`18.0.0` or `20.1.0`).
  4. `MainActivity.onCreate()` installed the App Check provider factory *after* `super.onCreate(savedInstanceState)` had already started `FlutterEngine` / Dart, and re-installed it on Activity recreation.
- **What Was Built & Modified**:
  1. **Aligned Dependencies & Removed Dead Placeholder (`android/app/build.gradle.kts`)**: Upgraded `firebase-bom` from `33.7.0` to `35.2.0`, dropped the explicit `:18.2.0` version on `firebase-ai` so it is managed by BoM `35.2.0`, kept `firebase-ai-ondevice:16.0.0-beta08` explicit, scoped `firebase-appcheck-debug` to `debugImplementation`, kept `firebase-appcheck-playintegrity` as `implementation`, and removed the dead `firebaseAppCheckDebugSecret` `manifestPlaceholders` block.
  2. **Source-Set-Scoped `AppCheckProviderInstaller`**:
     - `android/app/src/debug/kotlin/com/example/enprive/AppCheckProviderInstaller.kt`: process-wide thread-safe once-only installer selecting `DebugAppCheckProviderFactory` only when `ApplicationInfo.FLAG_DEBUGGABLE` is set, refusing debug and falling back to `PlayIntegrityAppCheckProviderFactory` as defense-in-depth if ever unset.
     - `android/app/src/profile/kotlin/com/example/enprive/AppCheckProviderInstaller.kt` and `android/app/src/release/kotlin/com/example/enprive/AppCheckProviderInstaller.kt`: unconditionally install `PlayIntegrityAppCheckProviderFactory` once per process with zero compile-time or runtime reference to `firebase-appcheck-debug`.
  3. **Process-Level Initialization (`android/app/src/main/kotlin/com/example/enprive/EnpriveApplication.kt`, `android/app/src/main/AndroidManifest.xml`, `android/app/src/main/kotlin/com/example/enprive/MainActivity.kt`)**: Added minimal `EnpriveApplication : Application` wired via `android:name=".EnpriveApplication"` calling `AppCheckProviderInstaller.installIfNeeded(this)` in `Application.onCreate()` (strictly after `FirebaseInitProvider` and before `MainActivity`, `EnpriveCheckTileService`, or `FlutterEngine`), and removed the post-`super.onCreate` App Check install block and unused imports from `MainActivity.kt`.
  4. **Tests (`android/app/src/testDebug/kotlin/com/example/enprive/AppCheckProviderInstallerDebugTest.kt`, `android/app/src/androidTest/kotlin/com/example/enprive/AppCheckInitializationInstrumentedTest.kt`)**: Added 5 JVM unit tests (debug selection, once-only idempotency, `FLAG_DEBUGGABLE` defense-in-depth fallback, failure-retry safety, concurrency) and 2 instrumented tests (verifying `EnpriveApplication` runs App Check once before Activity launch and confirming runtime `20.1.0` `getLimitedUseToken()` overrides on both providers).
  5. **Preserved Untouched**: Baseline enforcement (no Console/API changes), `useLimitedUseAppCheckTokens = true` at both `MainActivity.kt` call sites, `GenerativeBackend.googleAI()`, `gemini-3.8-flash`, `CloudConsentSheet`, `PiiRedactor`, preview/payload parity, `HybridAiPolicy` guards, `EvidenceValidator`, deterministic local fallback, application ID, and all UI files; zero debug tokens in VCS/Gradle.
- **Skills Followed & Conflict Flagged**:
  - Followed `.agents/skills/firebase-ai-logic-basics/SKILL.md` (`references/usage_patterns_android.md`), `.agents/skills/firebase-basics/SKILL.md`, `.agents/skills/dart-run-static-analysis/SKILL.md`, `.agents/skills/dart-add-unit-test/SKILL.md`, and `.agents/skills/flutter-add-integration-test/SKILL.md` (checked; new tests are native Android JUnit/AndroidJUnit4 matching existing Kotlin suites, with full Flutter suite re-verified).
  - **Skill Conflict Flagged (approved change set wins)**: `firebase-ai-logic-basics/references/usage_patterns_android.md` §6 prescribes `manifestPlaceholders["firebaseAppCheckDebugSecret"]` in `defaultConfig` and `if (BuildConfig.DEBUG)` with direct `DebugAppCheckProviderFactory` usage; actual `firebase-appcheck-debug` bytecode (`18.0.0` and `20.1.0`) proves that manifest placeholder is dead configuration and keeping the debug dependency on `implementation` leaks it into release builds. Followed the approved change set (removed dead placeholder; isolated debug provider via `debugImplementation` + source sets).
- **Challenges & Root-Cause Fixes**:
  - Flutter's Android Gradle setup does not define a `:app:testReleaseUnitTest` task, so variant-specific debug installer unit tests are placed under `android/app/src/testDebug/kotlin` (compiled and run via `:app:testDebugUnitTest`), while release exclusion is verified via `dependencyInsight`, `flutter build apk --profile` / `--release`, DEX inspection, and R8 mapping inspection.
  - Preserved emulator app data (including the registered App Check debug token in `SharedPreferences`) by installing in place with `adb-axi app install` and running `:app:connectedDebugAndroidTest` with `-Pandroid.injected.androidTest.leaveApksInstalledAfterRun=true`.
- **Verification Status** (live runtime & instrumented results are **Android 16 emulator `emulator-5554` / `Pixel_9` AVD only — NOT physical device**):
  - `dependencyInsight` before → after: `firebase-bom` `33.7.0` → `35.2.0`; `firebase-appcheck` `20.0.0` → `20.1.0`; `firebase-appcheck-debug` `18.0.0` (debug & release) → `20.1.0` (`debugRuntimeClasspath` only; **absent** from `profileRuntimeClasspath` and `releaseRuntimeClasspath`); `firebase-appcheck-playintegrity` `18.0.0` → `20.1.0`; `firebase-ai` `18.2.0` (explicit) → `18.2.0` (BoM-managed); `firebase-ai-ondevice:16.0.0-beta08` unchanged.
  - `javap` before (`18.0.0`) vs after (`20.1.0`): confirmed both `DebugAppCheckProvider` and `PlayIntegrityAppCheckProvider` at `20.1.0` override `getLimitedUseToken()` and serialize `"limited_use": true`.
  - `flutter analyze`: **0 issues**; full `flutter test`: **234 / 234 passed**; `./gradlew :app:testDebugUnitTest --rerun-tasks`: **64 / 64 passed** (`AppCheckProviderInstallerDebugTest`: 5, `CompanionTileAndResolverTest`: 19, `DocumentTextExtractorTest`: 15, `HybridAiPolicyTest`: 17, `IncomingShareRouterTest`: 8); `./gradlew :app:connectedDebugAndroidTest -Pandroid.injected.androidTest.leaveApksInstalledAfterRun=true` (emulator): **18 / 18 passed** (`AppCheckInitializationInstrumentedTest`: 2, `DocumentTextExtractorInstrumentedTest`: 16).
  - Builds (`android-arm64`): `app-debug.apk` (163.2 MB), `app-profile.apk` (51.6 MB; `0` debug App Check DEX matches), and unsigned R8-minified `app-release.apk` (32.1 MB; `0` debug App Check DEX matches, `0` R8 mapping hits, `117` `PlayIntegrityAppCheckProvider` mapping hits) all succeeded.
  - **Emulator live consented cloud retest (`emulator-5554`, synthetic dummy-PII policy)**:
    - Startup order confirmed: `FirebaseInitProvider` (`16:54:53.045`) → `EnpriveHybridAi: Firebase App Check initialized (debug=true)` (`16:54:53.059`) → `I/FirebaseAppCheck: Debug token loaded from SharedPreferences.` (`16:54:53.062`) → `20.1.0` `DebugAppCheckProvider` log (`16:54:53.065`) → `FlutterJNI: Beginning load of flutter...` (`16:54:53.088`) → Impeller (`16:54:53.553`) → Dart VM (`16:54:53.597`). Existing registered debug token was preserved (no new token generated).
    - `CloudConsentSheet` masked all 5 dummy PII tokens (`[EMAIL]`, `[PHONE]`, `[PERSON]`, `[ID]`, `[IP_ADDRESS]`) after `ONLY_ON_DEVICE` returned unavailable.
    - **App Check token exchange (reported separately from model outcome)**: **Succeeded** on two user-initiated consented checks (`1.58s` first, `200ms` second) with **0** `Error obtaining AppCheck token` lines and **0** HTTP 403 `App attestation failed.` errors, proceeding cleanly to benign `W/GenerativeModel: Auth not registered, skipping`.
    - **Gemini model call outcome**: Per the 2026-11-21 read-only Firebase API check, baseline App Check enforcement for Firebase AI Logic (`firebaseml.googleapis.com`) is currently `UNENFORCED` (Spark plan, billing disabled; untouched), so model results are independent of App Check. Neither check returned HTTP 403 or 503 (`ServerException`); both exceeded Enprive's 20s `CLOUD_FIRST_RESPONSE_TIMEOUT_MS` before first chunk and cancelled cleanly with 0 automatic retries (`"Cloud AI timed out before responding. No automatic retry was sent."`, no `inferenceSource`).
- **Next Immediate Action & Recommended Model**:
  - Physical **Realme RMX5303** (Android 15) live verification and production **Play Integrity** signed-release verification (plus Firebase Console enforcement / Replay Protection review) remain pending.
  - Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

## Iteration 48: D5.3-D Phase 3c — Complete Policy Intake Migration (F1–F6) & Warm-Intent Draft-Loss Guard (N1) (2026-11-21)

- **Branch / Commit State**: `fm/enprive-phase3c` atop `origin/feature/m3-expressive-rebrand` HEAD `63a64df` (includes merged PRs #10, #12, #13, #14); committed and pushed for direct PR into `feature/m3-expressive-rebrand`. Model: **Gemini 4 Neon**.
- **Reproduce First (TDD)**:
  - Wrote 3 failing tests in `test/phase3c_unified_intake_and_intents_test.dart` before editing `lib/`:
    1. **N1 draft-loss reproduction**: warm `ACTION_SEND` and warm Quick Settings (`OPEN_COMPANION`) over an unsaved `ReviewResultScreen` draft failed (`Found 0 widgets with type "UnsavedReviewExitSheet"`) because imperative `Navigator.popUntil` bypassed `ReviewResultScreen`'s `PopScope` exit guard.
    2. **Legacy bypass reproduction (EP-6)**: incoming `ACTION_SEND` 404 URL failed (`Found 1 widget with type "ReviewResultScreen"`) because `_executeUrlReview` called `PolicyUrlRetriever.fetchPolicy` directly and pushed a dead-end failure receipt instead of opening `UnifiedPolicyIntakeSheet` recovery.
    3. **Legacy bypass reproduction (EP-8)**: `ACTION_PROCESS_TEXT` failed (`Found 0 widgets with type "UnifiedPolicyIntakeSheet"`) because `_handleIncomingPayload` opened legacy `_showPasteModal`.
- **What Was Built & Modified**:
  1. **Single Authoritative Intake Pipeline (`lib/services/intake/policy_intake_coordinator.dart`, `lib/services/intake/policy_intake_helper.dart`)**:
     - Added pure `classifyIncomingPayloadLocator(IncomingIntentPayload)` to `PolicyIntakeCoordinator` so `lib/main.dart` holds zero duplicated URL/text/document classification or retriever helper logic.
     - Deleted dead legacy `buildUrlFailureReceipt` and `buildDocumentFailureReceipt` failure-receipt glue from `lib/services/intake/policy_intake_helper.dart`.
  2. **Home Check Manual Intake (F1 / EP-1), Sample Fixtures (F2 / EP-2), and Incoming Intents (F3–F5 / EP-6..EP-8) (`lib/main.dart`, `lib/widgets/installed_app_picker_sheet.dart`)**:
     - Deleted legacy `_PasteModalMode`, `_showPasteModal`, `_executeUrlReview`, `_handleDocumentOutcome`, and `_resolveCustomTitle` from `lib/main.dart` (-366 legacy lines; zero direct `PolicyUrlRetriever` or `policy_intake_helper.dart` calls remain).
     - Added optional `intakeCoordinator` injection on `EnpriveApp`/`HomeScreen`; instantiated one authoritative `_intakeCoordinator` and `_reviewExitGuard` and forwarded them to `CompanionScreen`, `ReceiptsScreen`, and all `ReviewResultScreen` call sites.
     - Wired EP-1 (`_openPolicyIntakeSheet` + `_selectOptionalInstalledAppForIntake`) onto `UnifiedPolicyIntakeSheet` (policy-first with optional app selection via `InstalledAppPickerSheet`, change/remove app, D5.3-B association warnings + Play Store helper, all three modes, inline recovery). Extended `SelectedAppInspectionChoice` with backwards-compatible `peerCandidates` populated via `InstalledAppPickerModel.toIdentityCandidates` for D5.3-B peer-name ambiguity checks without extra IPC.
     - Wired EP-2 (`_runQuickSampleReview` and `_showCheckAppModal` empty-state sample branch) onto `PolicyIntakeCoordinator.captureSampleFixture`, preserving dedicated Home sample cards, trusted fixture identity, anti-spoofing, and honest synthetic sample wording.
     - Wired EP-6/EP-7/EP-8 (`_handleIncomingPayload`) through `classifyIncomingPayloadLocator`: plain text (`ACTION_SEND` -> `sharedText` / `"Shared text"`, `ACTION_PROCESS_TEXT` -> `selectedText` / `"Selected text"`) opens prefilled `UnifiedPolicyIntakeSheet`; URLs and pre-extracted `ACTION_SEND` documents run headlessly via `PolicyIntakeCoordinator.captureIncomingPayload` (preserving `isPreExtractedIncomingShare`, SSRF/size/timeout limits, and non-retry of stale incoming `content://` URIs) and open prefilled `UnifiedPolicyIntakeSheet` with `initialFailure` recovery on any failure (never presenting an HTTP or document failure as a capture).
     - Restored byte-for-byte `CloudConsentSheet` preview/payload parity in `_executePolicyReview` (passing raw `policyText` alongside `canonicalRedactedPreview`).
  3. **Honest Sample Permission Labeling (`lib/domain/permissions/permission_comparator.dart`, `lib/domain/review/review_coordinator.dart`, `lib/screens/review_result_screen.dart`)**:
     - Added backwards-compatible `bool isSampleFixture = false` to `PermissionComparator.compare(...)` and `enrichFindingsWithDeviceReport(...)`; `ReviewCoordinator._attachPermissionComparison` passes `isSampleFixture` for sample receipts so synthetic fixture permissions use `EvidenceStatus.interpretation` and honest sample copy (never `EvidenceStatus.deviceObserved` or `"OS Granted"`).
     - Updated `ReviewResultScreen` sample rendering to show `"Sample permissions (Synthetic example)"`, `Synthetic example` badge, and hide `"Attach updated privacy policy"` on synthetic `.demo` samples.
  4. **N1 Warm-Intent Draft-Loss Protection & Stale-State Safety (`lib/screens/review_result_screen.dart`, `lib/screens/receipts_screen.dart`, `lib/main.dart`)**:
     - Added `ReviewExitGuardController` and optional `exitGuardController` + `initialAssociationReport` to `ReviewResultScreen` (forwarded from `ReceiptsScreen` and `HomeScreen`). Refactored `_handleExitRequest` to return `Future<bool>` with shared `_pendingExitCompleter` deduplication and added `_requestExternalExit()`, which pops stacked sheets above `ReviewResultScreen`, respects `saving`, and presents `UnsavedReviewExitSheet` (Save / Discard / Continue) for `draft`, `modifiedSavedDraft`, and `saveFailure`.
     - Replaced imperative `Navigator.popUntil` in warm incoming intent and Quick Settings handlers with `_prepareForWarmNavigation()` + `_cancelActiveHomeOperationSilently()`, sequencing overlapping intents (`_warmNavigationSequence`), cancelling active URL fetches (`_activeUrlCancelToken`) and in-flight native analysis (including exact `${reqId}_appcheck` cloud IDs), and invalidating dismissed intake sheets (`_intakeSheetGeneration`) so no stale results can appear.
  5. **Zero Kotlin/Gradle Changes**: `MainActivity.kt`, `IncomingShareRouter.kt`, and `build.gradle.kts` were left untouched (preserving PR #14 App Check alignment and existing cold/warm intent routing without merge risk).
- **Skills Followed & Conflicts Flagged**:
  - Followed `.agents/skills/flutter-apply-architecture-best-practices`, `flutter-add-widget-test`, `flutter-add-integration-test`, `dart-add-unit-test`, `dart-generate-test-mocks`, `dart-run-static-analysis`, `dart-fix-runtime-errors`, `flutter-setup-localization`, `flutter-build-responsive-layout`, `android-design`, and `material-3` (including all six `references/*.md`: `component-catalog.md`, `typography-and-shape.md`, `color-system.md`, `layout-and-responsive.md`, `navigation-patterns.md`, `theming-and-dynamic-color.md` — keeping UI edits strictly within Phase 3c scope without redesigning Home/sheet surfaces).
  - **Skill Conflicts Flagged**:
    1. `android-design` and `material-3` are Jetpack Compose / `@material/web`-first; Enprive is Flutter + pinned `material_3_expressive: 1.2.1` (applied M3 color pairing, tonal surfaces, 48dp targets, modal sheet conventions, and dynamic color within Flutter without out-of-scope redesign).
    2. `dart-generate-test-mocks` prescribes `mockito` + `build_runner`; Enprive's test suite uses zero-codegen pure-Dart fakes, `http/testing` `MockClient`, and `MethodChannel` mocks.
    3. `flutter-add-integration-test` injects `enableFlutterDriverExtension()` into `main.dart`; Enprive keeps production `main.dart` clean and pairs end-to-end widget tests with live `adb-axi` / `uiautomator` emulator verification.
    4. `flutter-setup-localization` updates all locale ARBs immediately; Enprive's D5.3-D scope defers secondary-locale translation to D5.3-F.
- **Challenges & Root-Cause Fixes**:
  - Calling `Navigator.maybePop()` in a loop on a `PopScope(canPop: false)` route returns `true` immediately before the async `UnsavedReviewExitSheet` resolves, dismissing the sheet on the next iteration; `ReviewExitGuardController` solves this deterministically by awaiting the sheet's `Completer<bool>`.
  - Calling `maybePop()` on a Quick Settings `CompanionScreen` triggers `returnToPreviousApp()` (`moveTaskToBack`); awaiting `_reviewExitGuard.requestExit()` first and then `popUntil((r) => r.isFirst)` keeps Enprive foregrounded when transitioning to an incoming intent.
  - In `test/p0_blocker_closure_widget_test.dart`, expanding the inline 404 banner inside `UnifiedPolicyIntakeSheet` pushed `intake_primary_submit_btn` below the `800x600` test viewport; resolved with `tester.ensureVisible(submitBtn)`.
  - On Android 16 emulator `adb shell am start` for `ACTION_SEND` documents, `-f 0x20000000` cleared `--grant-read-uri-permission` (bit `0x1`); passing `-d <content_uri> --eu android.intent.extra.STREAM <content_uri> -f 0x00000001` (cold) / `-f 0x20000001` (warm) granted URI read permission cleanly, while omitting `0x1` / using a nonexistent MediaStore ID also verified live expired/denied URI recovery (`Choose replacement document`).
- **Verification Status** (rebased atop `63a64df`; live device checks are **Android 16 emulator `emulator-5554` / `Pixel_9` AVD ONLY — NOT physical device**):
  - `flutter analyze`: **0 issues**
  - Full `flutter test`: **243 / 243 passed** (8 new comprehensive Phase 3c widget tests in `test/phase3c_unified_intake_and_intents_test.dart`, 1 new unit test in `test/policy_intake_coordinator_test.dart`, 3 updated legacy-modal assertions in `test/p0_blocker_closure_widget_test.dart`)
  - `( cd android && ./gradlew :app:testDebugUnitTest --console=plain )`: **64 / 64 passed** (`AppCheckProviderInstallerDebugTest`: 5, `CompanionTileAndResolverTest`: 19, `DocumentTextExtractorTest`: 15, `HybridAiPolicyTest`: 17, `IncomingShareRouterTest`: 8)
  - `flutter build apk --debug --target-platform android-arm64`: built `build/app/outputs/flutter-apk/app-debug.apk` (`SHA-256: ac78aa647f6515b0a8b286c7119d9402ac2e39516975a6c392a73223fff672fa`)
  - **Emulator-5554 live acceptance (in-place install, app data preserved at `134.2 MB`, `Receipts (2)` unchanged, 0 crashes/ANRs on clean run)**:
    - **EP-1**: Home `Paste terms or URL` -> `UnifiedPolicyIntakeSheet` (optional app picker `flowo` select/Change/Remove, Paste insufficient inline recovery, URL SSRF `http://127.0.0.1/privacy` with NO `Retry fetch` + `Edit URL`).
    - **EP-2**: `CalmMath Kids` (`CalmMath Abacus`, `Source provenance · Synthetic sample`, `SHA-256: 00737e4a...`) and `EduTrack Classroom` (`Sample permissions (Synthetic example)`, `Sample Undisclosed Permission: Camera & Photo Capture`, `Synthetic example` badge, ZERO `Observed on this phone`, ZERO `OS Granted`, hides `Attach updated privacy policy`).
    - **EP-3**: `Check an app` -> `flowo` -> permission-only `ReviewResultScreen` -> `"Add this app's privacy policy"` -> locked `UnifiedPolicyIntakeSheet` (`Selected app | flowo | com.example.flowo`).
    - **EP-4**: `Receipts (2)` -> `Open receipt` (`Curre`) -> `"Attach updated privacy policy"` -> locked `UnifiedPolicyIntakeSheet` (`Update privacy policy for Curre`).
    - **EP-5**: `Quick Settings Companion` card -> `CompanionScreen` -> clean return to Home.
    - **EP-6**: Cold `ACTION_SEND` Chrome title + 404 URL (`https://example.com/nonexistent-phase3c-404`) -> prefilled `UnifiedPolicyIntakeSheet` recovery (never a capture `ReviewResultScreen`); warm `ACTION_SEND` SSRF URL -> prefilled sheet with no `Retry fetch`; warm `ACTION_SEND` live HTTPS (`https://policies.google.com/privacy`) -> headless fetch -> `CloudConsentSheet` -> `Review on this phone` -> `ReviewResultScreen` (`17 Findings | 17 Verified`); warm `ACTION_SEND` plain text -> prefilled sheet -> `"Shared text"` provenance.
    - **EP-7**: Cold `ACTION_SEND` PDF (`enprive_qa_policy.pdf`, `Local PDF document`, `[EMAIL]` redacted in `CloudConsentSheet`, `SHA-256: 717d60f7...`), warm `ACTION_SEND` DOCX (`enprive_libreoffice_policy.docx`, `Local DOCX document`, `SHA-256: 50fbad36...`), warm `ACTION_SEND` TXT (`enprive_qa_policy.txt`, `Local text document`), and warm `ACTION_SEND` expired/denied URI -> prefilled `UnifiedPolicyIntakeSheet` with `"Choose replacement document"` (no dead-end review, no stale-URI retry).
    - **EP-8**: Cold `ACTION_PROCESS_TEXT` plain text -> prefilled `UnifiedPolicyIntakeSheet` -> `ReviewResultScreen` with `"Selected text"` provenance; warm `ACTION_PROCESS_TEXT` 404 URL -> prefilled `UnifiedPolicyIntakeSheet` recovery.
    - **N1**: Warm `ACTION_SEND` and warm Quick Settings (`OPEN_COMPANION`) over unsaved `CalmMath Abacus` draft both showed `UnsavedReviewExitSheet` (`Save to Receipts` / `Discard without saving` / `Continue reviewing`); `Continue reviewing` preserved the draft, and `Discard without saving` cleanly transitioned to the incoming prefilled sheet.
  - **Pending Physical Device Verification**: Physical **Realme RMX5303** (Android 15) verification across EP-1..EP-8 and N1 remains pending.
- **Next Immediate Action & Recommended Model**:
  - Merge PR after review, run physical **Realme RMX5303** verification, then proceed to remaining pre-freeze work (D5.3-E/F or UI polish as prioritized). Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

## Iteration 49: Deni Voice — Evidence-Grounded Plain-Language Summary & Expressive Gemini TTS (2026-11-21)

- **Branch / Commit State**: `fm/enprive-deni-voice` atop `origin/feature/m3-expressive-rebrand` HEAD `5bf39fe` (includes merged PR #14 App Check `20.1.0` and PR #15 Phase 3c); committed and pushed for direct PR into `feature/m3-expressive-rebrand`. Model: **Gemini 4 Neon**.
- **Official Documentation Verified via `firecrawl-axi` (2026-11-21)**:
  - `https://firebase.google.com/docs/ai-logic/models.md.txt` (checked 2026-11-21): confirmed `gemini-3.1-flash-tts-preview` shut down on November 17, 2026; current supported Firebase AI Logic TTS models on the free Spark tier (billing not required) are `gemini-3.8-flash-tts` (132 languages) and `gemini-3.8-flash-lite-tts` (103 languages).
  - `https://firebase.google.com/docs/ai-logic/generate-speech.md.txt` (checked 2026-11-21): confirmed current Android `firebase-ai:18.2.0` (already managed by `firebase-bom:35.2.0`) API using `ResponseModality.AUDIO`, `SpeechConfig(voice = Voice("Puck"), languageCode = bcp47)`, and `content { text(text = script, speechMetadata = SpeechMetadata(style = ...)) }` (style passed strictly via `SpeechMetadata.style`, never inline `[Audio Profile: ...]` text directives; unsupported parameters such as `temperature`, `topP`, `topK`, `thinkingConfig`, or `systemInstruction` return `400 INVALID_ARGUMENT`).
  - `https://firebase.google.com/support/release-notes/android` (checked 2026-11-21) + local Gradle cache bytecode verification (`javap` on `firebase-ai-18.2.0`).
- **What Was Built & Modified** (zero new dependencies; zero `PolicyReviewReceipt` or SQLite schema changes):
  1. **Evidence-Grounded Plain-Language Summary Engine (`lib/domain/voice/deni_voice_summary.dart`, `lib/domain/review/review_coordinator.dart`)**:
     - Added immutable `DeniSummaryPointKind`, `DeniSummaryPoint`, `DeniVoiceSummary` (with 1:1 `spokenScript` matching the visible transcript), and `DeniVoiceSummaryBuilder`.
     - Added `ReviewCoordinator.generateDeniVoiceSummary(...)`: tries `ONLY_ON_DEVICE` (`task: "summarize_voice"`) first over verified `sourceMatched` policy findings only (stripping `packageName` and excluding installed app lists, `AppPermissionSnapshot`, `EvidenceStatus.deviceObserved`, and unverified findings); returns an immediate deterministic jargon-free plain-language template with `requiresCloudConsent: true` and canonical `PiiRedactor`-redacted preview when on-device AI is unavailable; runs consented `ONLY_IN_CLOUD` strictly once (`0` retries) using the byte-for-byte `canonicalRedactedPayload` and falls back deterministically on timeout/error.
     - Enforced strict grounding in `validateAndMergeModelOutput`: drops invented, unverified, or `deviceObserved` finding IDs; rejects affirmative safety/compliance certifications (`containsProhibitedCertificationClaim`); keeps every policy point anchored to its trusted local verbatim `exactExcerpt`; appends local-only device/sample permission observations (explicitly labeled as not policy disclosures) and non-ownership association caveats; fails closed to the deterministic template if zero model points validate.
  2. **Expressive Gemini TTS + Upgraded Offline Android TTS (`android/app/src/main/kotlin/com/example/enprive/DeniVoicePolicy.kt`, `DeniVoicePlayer.kt`, `MainActivity.kt`, `lib/services/platform/hybrid_ai_bridge.dart`)**:
     - Added pure-Kotlin `DeniVoicePolicy` (`CLOUD_TTS_MODEL_NAME = "gemini-3.8-flash-tts"`, `DENI_PREBUILT_VOICE_NAME = "Puck"`, `DENI_SPEECH_STYLE`, 24 kHz mono 16-bit PCM constants, 12-locale BCP-47 resolver including `ar-XA` / `cmn-CN`, `<...>` / `[Audio Profile: ...]` sanitizer, raw PCM16 + RIFF/WAV container parser, and `executeSingleCloudTtsAttempt` enforcing `cloudConsent` + `SingleGenerationGuard` + `executeSingleOperation` single-attempt guard).
     - Added `DeniVoicePlayer` combining consented streaming `gemini-3.8-flash-tts` (`useLimitedUseAppCheckTokens = true` via PR #14's `20.1.0` App Check setup, `collectWithTimeoutBudgets(20s / 45s)`, in-memory `AudioTrack` `MODE_STREAM` with zero temp audio files written to disk, automatic fallback to offline local TTS on timeout/error with `0` cloud retries) and upgraded Android `TextToSpeech` (runtime `isLanguageAvailable` check, `UtteranceProgressListener` completion callbacks, `AudioFocusRequest` handling, and `onStop()` / `onDestroy()` cleanup).
     - Extended `MainActivity.kt` and `HybridAiBridge` with `checkTtsAvailability`, `speakWithGeminiTts` (blocked locally on Dart when `cloudConsent == false`), `voicePlaybackEvents` (`onVoicePlaybackEvent`), backwards-compatible `speakText`/`stopSpeaking`, and the `task == "summarize_voice"` branch in `analyseText`.
  3. **Accessible Summary + Voice UI (`lib/widgets/deni_voice_summary_card.dart`, `lib/screens/review_result_screen.dart`, `lib/widgets/cloud_consent_sheet.dart`, `lib/widgets/m3e/enprive_review_hero_card.dart`, `lib/l10n/app_en.arb`)**:
     - Created `DeniVoiceSummaryCard` showing the plain-language summary text alongside above-the-fold audio controls (`Listen` offline, `Expressive voice` gated by `CloudConsentSheet` showing exact redacted spoken script + `"Use expressive voice once"` / `"Speak on this phone"`, optional `Summarize with Cloud AI`), expandable inline verbatim `Source quote` and `Inspect finding` links per policy point, distinct non-policy badges for device/sample permissions, and always-visible unknowns + calibrated non-certification notice (never audio-only).
     - Upgraded the hero voice `IconButton` in `EnpriveReviewHeroCard` to `>= 48×48dp`, added optional backwards-compatible copy overrides on `CloudConsentSheet`, synced Deni's `listening`/`thinking` poses on `ReviewResultScreen` with clean stop/cancel on receipt change and `dispose`, and added 23 English template `voice*` keys strictly to `lib/l10n/app_en.arb` + `flutter gen-l10n` (preserving secondary `.arb` files and tracking untranslated keys in `untranslated_messages.json`).
  4. **Tests (`android/app/src/test/kotlin/com/example/enprive/DeniVoicePolicyTest.kt`, `test/deni_voice_summary_test.dart`, `test/deni_voice_ui_test.dart`)**:
     - Added 11 Kotlin JUnit tests (`DeniVoicePolicyTest`), 15 Dart unit/channel tests (`deni_voice_summary_test.dart`), and 3 comprehensive widget/accessibility tests (`deni_voice_ui_test.dart` covering verbatim quote links, consent/redaction/fallback, TalkBack `SemanticsAction.tap` + single non-duplicated labels + `>= 48dp` targets, reduced-motion, Dark Mode, `200%` text scaling, and Arabic RTL).
- **Skills Followed & Conflict Flagged**:
  - Followed `.agents/skills/firebase-ai-logic-basics/SKILL.md` (and all 5 references including `tts_generation.md` and `usage_patterns_android.md`), `.agents/skills/firebase-basics/SKILL.md`, `.agents/skills/flutter-setup-localization/SKILL.md`, `.agents/skills/flutter-add-widget-test/SKILL.md`, `.agents/skills/dart-add-unit-test/SKILL.md`, and `.agents/skills/dart-run-static-analysis/SKILL.md`.
  - **Skill Conflict Flagged (official docs + installed SDK win)**: `.agents/skills/firebase-ai-logic-basics/references/tts_generation.md` specifies `gemini-3.1-flash-tts-preview`, inline `[Audio Profile: ...]` text directives, and legacy nested `speechConfig { voiceConfig { prebuiltVoiceConfig { ... } } }`. Official Firebase AI Logic docs checked 2026-11-21 confirm `gemini-3.1-flash-tts-preview` shut down on November 17, 2026, and `firebase-ai:18.2.0` uses `gemini-3.8-flash-tts`, `SpeechConfig(voice = Voice("Puck"), languageCode = ...)`, and `SpeechMetadata(style = ...)`. Also kept `app_en.arb`-only template additions per Enprive's D5.3-C/D localization convention.
- **Challenges & Root-Cause Fixes**:
  - **Live TalkBack `clickable=false` catch on `emulator-5554`**: Wrapping Material buttons in `Semantics(excludeSemantics: true)` suppressed `SemanticsAction.tap` in Android `uiautomator`; wrapping in `Semantics(container: true)` left the inner button node unlabeled. Moving `Semantics(label: ..., excludeSemantics: true)` inside each button's `child` merged label + role + `SemanticsAction.tap` into a single `clickable=true focusable=true` `>= 48dp` TalkBack node.
  - **Reduced-motion `AnimatedSize(duration: Duration.zero)` assertion**: Triggered `RenderAnimatedSize was mutated in its own performLayout implementation` during `200%` scale relayout under `disableAnimations: true`. Bypassed `AnimatedSize` completely when `reduceMotion` is true.
  - **False-positive `[ADDRESS]` redaction in consent preview**: Live `Choose Deni's voice` inspection on `emulator-5554` caught `"6 policy clauses stood out"` matching `PiiRedactor._addressPattern` (`[ADDRESS]ood`). Reworded deterministic headlines to `"need(s) a closer look"` without weakening `PiiRedactor`, and added a unit regression test.
  - **Preserved existing test invariants**: Used summary-specific `_SummarySourcePill` (`Offline plain summary` / `On-device AI summary` / `Cloud AI summary`) so `ReviewResultScreen` preserves a single `"Offline local scan"` provenance chip, and wrapped button labels in `Row(mainAxisSize: MainAxisSize.min, children: [Icon, SizedBox, Flexible(Text)])` for `0px` overflow at `360dp / 200%` text scaling.
- **Verification Status** (live runtime checks are **Android 16 emulator `emulator-5554` / `Pixel_9` AVD ONLY — NOT physical device**):
  - `flutter analyze`: **0 issues**
  - Full `flutter test`: **261 / 261 passed** (+18 new tests across `test/deni_voice_summary_test.dart` and `test/deni_voice_ui_test.dart`)
  - `( cd android && ./gradlew :app:testDebugUnitTest --console=plain )`: **75 / 75 passed** (`DeniVoicePolicyTest`: 11, `AppCheckProviderInstallerDebugTest`: 5, `CompanionTileAndResolverTest`: 19, `DocumentTextExtractorTest`: 15, `HybridAiPolicyTest`: 17, `IncomingShareRouterTest`: 8; 0 Kotlin compiler warnings)
  - `flutter build apk --debug --target-platform android-arm64`: built `build/app/outputs/flutter-apk/app-debug.apk` (`SHA-256: dba007f51e730527d6805e0b2e051d9f0bafbce9bf53a75592bed23678911b18`)
  - **Emulator-5554 live walkthrough (in-place install preserving app data at `134.5 MB` and registered debug App Check token; `0` crashes/ANRs)**:
    - Verified `DeniVoiceSummaryCard` renders above the fold beneath the hero card with `clickable=true focusable=true` and `>= 126px` (`48dp`) touch targets across `Listen`, `Expressive voice`, `Summarize with Cloud AI`, `Source quote`, and `Inspect finding` plus hero speaker button (`126×126px`).
    - Verified inline verbatim `Source quote` expand/collapse cleanly shows the quoted policy text.
    - Verified offline `Listen` / `"Speak on this phone"` starts Android local `TextToSpeech` (`Device voice · Offline` badge, Deni `listening` pose, `Stop reading aloud` `click=true`) and stops cleanly.
    - **Honest live Gemini TTS result (emulator only, Spark plan)**: Tapping `Expressive voice` opened `Choose Deni's voice` (`CloudConsentSheet`) with the redacted spoken script; approving `"Use expressive voice once"` succeeded through `20.1.0` App Check limited-use token exchange (`22:08:07.245 W GenerativeModel: Auth not registered, skipping`, `0` App Check or HTTP 403 errors), received streaming audio from `gemini-3.8-flash-tts` (`Puck`) in ~3.7s (`22:08:10.925` `AudioSystem` / `AudioTrack` active), transitioned from `"Preparing Deni's expressive voice..."` into active `Expressive voice · Puck` playback with Deni in `listening` pose, logged `0` raw speech text in logcat, and stopped cleanly on `Stop reading aloud`. Deterministic/local fallback paths on timeout/error/offline/denied consent are verified by unit, widget, and JVM tests.
  - **Pending Physical Device Verification**: Live audio auditioning and TalkBack verification on physical hardware (**Realme RMX5303**) remain pending.
- **Next Immediate Action & Recommended Model**:
  - Review PR into `feature/m3-expressive-rebrand`, audition Deni's `Puck` voice and TalkBack on physical **Realme RMX5303**, and translate the tracked `voice*` keys during D5.3-F localization review. Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

## Iteration 50: Android Application ID Migration (`com.mitechdlin.enprive`) & Signed Release Verification (2026-11-22)

- **Branch / Commit State**: `fm/enprive-app-id` atop `origin/feature/m3-expressive-rebrand` HEAD `293f806` (includes merged PR #17 Deni Voice); committed and pushed for direct PR into `feature/m3-expressive-rebrand`. Model: **Gemini 4 Neon**.
- **What Was Built & Modified** (zero UI/widget edits, zero keystore/secret files committed, Kotlin `namespace = "com.example.enprive"` intentionally retained independent of `applicationId`):
  1. **Android Application ID & Firebase Config (`android/app/build.gradle.kts`, `android/app/google-services.json`)**:
     - Updated `defaultConfig.applicationId` from `"com.example.enprive"` to `"com.mitechdlin.enprive"` while keeping `namespace = "com.example.enprive"` unchanged (relative manifest class names `.EnpriveApplication`, `.MainActivity`, `.EnpriveCheckTileService` continue resolving cleanly to `com.example.enprive.*` inside the `com.mitechdlin.enprive` APK, and `${applicationId}`-derived provider authorities `firebaseinitprovider`, `mlkitinitprovider`, `androidx-startup`, and `DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION` automatically switch to `com.mitechdlin.enprive`).
     - Replaced `android/app/google-services.json` with the updated `enprive-hybrid-ai` Firebase Android SDK configuration registering `com.mitechdlin.enprive` (`mobilesdk_app_id`: `1:71373777460:android:b8983622f3315d6d3d7861`, with release and debug keystore SHA-1/SHA-256 fingerprints).
  2. **Runtime Companion Intent Contract (`android/app/src/main/kotlin/com/example/enprive/CompanionContract.kt`)**:
     - Updated `ACTION_OPEN_COMPANION`, `EXTRA_INVOCATION_SOURCE`, `EXTRA_INVOCATION_TIMESTAMP_MS`, and `EXTRA_INVOCATION_ID` from `com.example.enprive.*` to `com.mitechdlin.enprive.*`.
     - Verified all self-package exclusions (`AppPackageInspector.listLaunchableApps`, `ForegroundAppResolver.checkUsageAccess` / `resolveCurrentForegroundApp`), Usage Access settings URI (`MainActivity.openUsageAccessSettingsScreen`), Quick Settings tile registration (`ComponentName(this, EnpriveCheckTileService::class.java)`), and tile launch intent (`CompanionContract.buildCompanionLaunchIntent`) dynamically resolve `context.packageName` (`com.mitechdlin.enprive`) while targeting `MainActivity::class.java.name` (`com.example.enprive.MainActivity`).
  3. **Tests & Standing Documentation (`android/app/src/test/kotlin/com/example/enprive/CompanionTileAndResolverTest.kt`, `android/app/src/androidTest/kotlin/com/example/enprive/AppCheckInitializationInstrumentedTest.kt`, `docs/quick_settings_companion/architecture.md`, `docs/quick_settings_companion/native_permission_dialog_qa_strategy.md`, `journal.md`)**:
     - Updated `CompanionTileAndResolverTest.ownPkg` to `"com.mitechdlin.enprive"` and explicitly asserted decoupled `targetPackage = "com.mitechdlin.enprive"` with `targetClassName = "com.example.enprive.MainActivity"` plus the updated `ACTION_OPEN_COMPANION` and `EXTRA_*` constants.
     - Updated `AppCheckInitializationInstrumentedTest` to assert runtime `targetContext.packageName == "com.mitechdlin.enprive"` and `FirebaseApp.getInstance().options.applicationId == "1:71373777460:android:b8983622f3315d6d3d7861"`.
     - Updated current project snapshot in `journal.md` and active architecture/QA docs (`docs/quick_settings_companion/architecture.md`, `native_permission_dialog_qa_strategy.md`), leaving historical dated test reports and non-Android Flutter templates (`ios/`, `macos/`, `linux/`) untouched.
- **Skills Followed**:
  - `.agents/skills/firebase-basics/SKILL.md`, `.agents/skills/firebase-ai-logic-basics/SKILL.md`, and `.agents/skills/dart-run-static-analysis/SKILL.md`.
- **Challenges & Root-Cause Fixes**:
  - Rebased mid-flight atop newly merged PR #17 (`293f806`, Deni Voice) and verified its 3 new Kotlin files (`DeniVoicePlayer.kt`, `DeniVoicePolicy.kt`, `DeniVoicePolicyTest.kt`) contained no hardcoded application IDs.
  - Shared `emulator-5554` became active with another lane (`com.example.enprive`) immediately after `com.mitechdlin.enprive` installed, launched, registered its Quick Settings tile, and emitted its new App Check debug token (saved outside the repo with `0600` permissions and registered in App Check); deferred interactive QS tile click + local review check to a follow-up PR comment once `emulator-5554` is free.
- **Verification Status**:
  - `flutter analyze`: **0 issues**
  - Full `flutter test`: **261 / 261 passed**
  - `( cd android && ./gradlew :app:testDebugUnitTest :app:compileDebugAndroidTestKotlin --rerun-tasks --console=plain )`: **75 / 75 passed** (`AppCheckProviderInstallerDebugTest`: 5, `CompanionTileAndResolverTest`: 19, `DeniVoicePolicyTest`: 11, `DocumentTextExtractorTest`: 15, `HybridAiPolicyTest`: 17, `IncomingShareRouterTest`: 8)
  - `flutter build apk --debug --target-platform android-arm64`: succeeded (`aapt2 dump badging`: `package: name='com.mitechdlin.enprive' versionCode='1' versionName='1.0.0'`)
  - Signed release `zsh -lc 'flutter build apk --release --target-platform android-arm64'`: succeeded (`32.3 MB`; `aapt2 dump badging`: `package: name='com.mitechdlin.enprive' versionCode='1' versionName='1.0.0'`; `aapt2 dump resources`: `string/google_app_id = "1:71373777460:android:b8983622f3315d6d3d7861"`, `string/project_id = "enprive-hybrid-ai"`; `aapt2 dump xmltree`: `com.example.enprive.EnpriveApplication`, `com.example.enprive.MainActivity`, `com.example.enprive.EnpriveCheckTileService`, authorities `com.mitechdlin.enprive.{firebaseinitprovider,mlkitinitprovider,androidx-startup}`; `apksigner verify --verbose --print-certs`: **Verifies** via v2, Signer #1 DN `CN=Enprive Release, O=MI-TECHDLIN, C=NG`, SHA-256 `8a7819e0a79b74fa338e8abcd9b9828ecb5c4f1b0ca94836a49e827e27508f21`)
  - **Emulator-5554 (`Pixel_9`, Android 16, partial — shared emulator busy)**: installed `com.mitechdlin.enprive` alongside untouched `com.example.enprive`, launched Home cleanly (`Fully drawn com.mitechdlin.enprive/com.example.enprive.MainActivity`), verified `FirebaseInitProvider` -> `EnpriveHybridAi: Firebase App Check initialized (debug=true)` -> `DebugAppCheckProvider` targeting `1:71373777460:android:b8983622f3315d6d3d7861` (new debug token saved outside VCS at `0600` and registered), and verified `pm query-services` + `sysui_qs_tiles` registration of `com.mitechdlin.enprive/com.example.enprive.EnpriveCheckTileService`. Interactive QS tile click + local review check on `emulator-5554` pending free emulator slot (to be posted as a PR comment).
- **Next Immediate Action & Recommended Model**:
  - Complete interactive `com.mitechdlin.enprive` Quick Settings tile click and local review verification on `emulator-5554` once free and post results on the PR; then verify signed release + Play Integrity on physical Android hardware. Recommended Model: **Gemini 4 Neon / Claude Opus 5.5**.

---

## Iteration 51: UI Rebuild P0-P2 - Direction A "Calm Evidence" (2026-11-22)

- **Branch / Commit State**: `fm/enprive-ui-rebuild` atop `origin/feature/m3-expressive-rebrand` HEAD `86f5939` (includes merged PR #17 Deni Voice and PR #18 application ID). Commits: P0 `58d4a54` (foundation), P1 `7e3c8ea` (Review + consent), P2 `3104eb2` (Check, Receipts, Settings, onboarding), polish `fa70e69`; direct PR into `feature/m3-expressive-rebrand`. Model: **Claude Opus 5.5**.
- **Source**: owner-approved M3 Expressive audit (`firstmate/data/enprive-m3e-audit/report.md` and `report.html`): Direction A "Calm evidence", last onboarding screen Option 1, scope P0-P2 before the 26 Nov freeze. Out of scope and untouched: P3 (Learn tiles, Companion, sheets beyond consent, transitions), the Deni painter (`deni_animated_mascot.dart`, owned by the Deni hands lane), Deni voice logic, consent logic, persistence and architecture.
- **What Was Built**:
  1. **P0 Foundation (`lib/core/theme/*`, `enprive_material_card_surface.dart`, `enprive_tactile_button.dart`, `enprive_navigation_shell.dart`, `main.dart`)**:
     - Every color role is generated with `material_color_utilities` from Deni's teal `#1F9E8F` (primary H185 C40, secondary H185 C14, tertiary H250 C28, warm neutrals H75 C2.5/C5) in `EnpriveM3ETheme.colorSchemeFor`, with standard and high contrast levels; light primary `#006A60`, dark `#75D7C8`, same hue in both themes. The legacy `ColorScheme`, `EnpriveSurfaceTokens` and `EnpriveSemanticColors` are derived from it. New statics: one review amber (H70) and five evidence-category hues (`EnpriveCategoryColors`); "no concern" uses the secondary container, never a green.
     - Type: Nunito on display/headline/title large at 700, Inter elsewhere (title medium/small 600, body 400, labels 500, tracking tuned for Inter); emphasized is one step heavier. Shape tokens: cards 20, heroes 32, chips 8, segmented 4/20.
     - `EnpriveMaterialCardSurface` and `EnpriveTactileButton` keep their APIs and the PR #13 `EnpriveTactilePressable` core but draw tonal faces: no outline, no lip, press shape morph on an M3E spring (`EnpriveSpringCurve`), labels that wrap instead of shrinking at large text. Gear icon button for Settings; app bars take the `surfaceContainer` tone when content scrolls under them; stale `#0D5C56` comment removed with the old palette.
  2. **P1 Review + consent (`enprive_review_hero_card.dart`, `widgets/review/*`, `finding_detail_screen.dart`, `review_result_screen.dart`, `cloud_consent_sheet.dart`, `enprive_provenance_chip.dart`)**: state chip plus evidence ring hero (one arc per category, finding count in the centre, single TalkBack node such as "7 findings: 3 Data Collection, ... Review recommended.", draw-in disabled under reduced motion, counter-clockwise in RTL); one filled Ask Deni pill with compact Deni and a turning gradient ring, Source and Read aloud as tonal icon buttons in both themes; findings as segmented rows opening a new finding detail page that keeps the serif quote card (device observations never shown as quotes); neutral provenance chip; neutral permission chips with amber only for permissions missing from the policy; ICU plurals for the "6 Quote verified in policy" bug; "How Enprive checked this"; sentence-case permission copy in `PermissionComparator`. Consent sheet: "What would be sent" summary first and a split action pair with "Review on this phone" first and filled, cloud tonal (decisions and payload unchanged).
  3. **P2 Check, Receipts, Settings (`main.dart`, `widgets/home/enprive_home_hero.dart`, `enprive_receipt_card.dart`, `receipts_screen.dart`, `settings_screen.dart`, `enprive_connected_button_group.dart`, `onboarding_flow_screen.dart`)**: gradient Home hero (primaryContainer to tertiaryContainer, slow drift, static under reduced motion) holding the only filled action; Recently reviewed and Receipts as rich cards (state chip, finding count numeral, quote/phone evidence line) that open as a whole; delete via swipe or overflow with an Undo snackbar (the existing delete callback runs only after the snackbar closes without Undo); no red badge on the Receipts tab; standard filter chips; Settings with a compact readiness row, connected button groups (fill plus check, stacking at large text) and segmented rows without chevrons; onboarding steps fade through without overlapping; last screen Option 1 (gradient promise card, Deni seated on its edge, three shape-library promise tiles in plain words).
- **Skills Followed**: `.agents/skills/material-3/SKILL.md` and all six references, `android-design/SKILL.md` and `references/components.md`, `theming.md`, `layout.md`, `android-conventions.md`, `mobile-app-ui-design/SKILL.md` and `references/industry-conventions.md`, `flutter-build-responsive-layout`, `flutter-add-widget-test`, `flutter-setup-localization` (new English strings; secondary locales tracked in `untranslated_messages.json`), `dart-run-static-analysis`. Skill conflict flagged: `android-design` targets Compose; the Flutter build follows its design rules with `material_3_expressive 1.2.1` and framework widgets.
- **Challenges & Root-Cause Fixes**:
  - **Dark mode never received the app's scheme**: `M3EMaterialApp` wraps its own adaptive `M3ETheme` scope beneath `appBuilder`, and that scope re-derives the dark theme from `M3EThemeData.dark(seedColor: primary)`, so every `M3ETheme.of` in dark mode read a generic seed palette. The app now uses the `material_ui` `MaterialApp` that `M3EMaterialApp` wraps, with `EnpriveM3EBridgeScope` as its `builder` (which also sets the transparent system bar style).
  - **1px black hairline around every card in light mode**: passing `border: BorderSide.none` to `M3ECard` becomes `Border.all(width: 0)`, which Flutter paints as a hairline. The card surface no longer passes a border.
  - **Emulator ANR then crash**: `emulator-5554` (2.5 GB RAM) thrashed swap with three app builds resident and the host at load average 12 to 18; the system showed "isn't responding" and the emulator process died. Relaunched the same `Pixel_9` AVD cold (no wipe, snapshots untouched, `-memory 4096` for the session) after firstmate handed the emulator over; theme data is now cached per brightness and contrast so the bridge no longer rebuilds full theme data on every rebuild.
  - **Honest sample labels**: on synthetic samples the new neutral chips first read "Allowed on this phone"; they now read "Allowed in sample", matching PR #15's honest sample labelling.
- **Verification Status** (live checks are **Android 16 emulator `emulator-5554` / `Pixel_9` AVD only, NOT a physical device**):
  - `flutter analyze`: **0 issues**.
  - Full `flutter test`: **270 / 270 passed** (new `test/ui_rebuild_calm_evidence_test.dart`: consent order and emphasis, swipe delete with Undo, overflow and TalkBack delete, connected group selection and 200% stacking; updated tests that asserted the lip, old weights, old hero, finding cards and receipt CTA; new theme tests for the shared hue, category 3:1 marks and high contrast).
  - `flutter build apk --debug --target-platform android-arm64`: succeeded (`SHA-256: e6938b47377bd6a443227aa45ff639040cb390f083246945c25f425e776be289`), installed in place on `com.mitechdlin.enprive` with data kept.
  - Emulator captures (`/Users/mi-tech/firstmate/data/enprive-ui-rebuild/after/`, before set in `before/` from the audit): light and dark Home, onboarding (welcome, depth, last screen), consent sheet, review hero, findings, permissions, finding detail, Ask Deni sheet, Receipts (swipe then Undo restores), Settings; 200% text (Home, Settings, review hero); Arabic RTL (Home, Settings, review hero with the ring running counter-clockwise). Only on-device reviews were run; no cloud request was made. App theme, language and system font scale were restored afterwards.
  - **Pending**: physical **Realme RMX5303** verification; translations of the new strings in the 11 secondary locales.
- **Next Immediate Action & Recommended Model**: review and merge the PR, then P3 after the freeze only as fixes (Learn tiles, Companion, remaining sheets, transitions) and physical-device verification. Recommended Model: **Claude Opus 5.5 / Gemini 4 Argon**.

---

## Iteration 52: Deni Priority Intent Hand Poses & One-Shot `DeniGesture` (2026-11-22)

- **Branch / Commit State**: `fm/enprive-deni-hands` atop `origin/feature/m3-expressive-rebrand` HEAD `675e06c` (includes merged PR #17 Deni voice, PR #18 app ID and PR #19 Direction A UI rebuild); direct PR into `feature/m3-expressive-rebrand`. Model: **Claude Opus 5.5**. Parallel lane to the Direction A reskin (PR #19), per the owner's M3E audit decision 4 ("Deni hands: priority poses before the freeze").
- **What Was Built & Modified** (Concept C kept exactly: the existing painter gained states, nothing was redrawn; zero new packages, zero new strings):
  1. **Intent poses (`lib/widgets/deni_animated_mascot.dart`)**: five new `DeniPose` values `pointing`, `raiseHand`, `holdShield`, `carryReceipt`, `peek`, plus the `DeniPoseIntent` extension (`hasIntentGesture`, `isDirectional`).
     - `_drawArticulatedArm` now ends in a mitten hand (`_drawMitten`: palm highlight, small thumb; `grip`, `point` with an extended index finger, `openPalm`), so the existing thinking, explaining and listening arms read as hands too. Intent-pose arms are about twice the old length and rotate about the shoulder.
     - Prop painters: `_drawReceiptSlip` reuses the crown tab's cream gradient and curl so the receipt reads as Deni's own paper; `_drawHoldShieldScene` draws the privacy shield with a keyhole emblem (never a check mark) in world space so it stays still while only Deni breathes; `_drawPeekLedge` clips the body behind a ledge with mitten hands resting on it.
     - Gaze follows the hand (`_gazeTarget`); directional poses mirror in RTL; compact (48-64 dp) keeps at most one hand and no props; the grounded contact shadow is kept (peek drops it because Deni stands behind the ledge).
  2. **One-shot `DeniGesture` (`lib/widgets/deni_gesture.dart`)**: anticipation 0.34 s, release 0.06 s, damped-spring settle 0.70 s (`zeta 0.32`, `fn 3.2 Hz`, one overshoot), separate from the 3.6 s idle loop. It plays once per arrival, pose change or tap, then rests on the story pose (`reach = 1.0`) with only breathing.
  3. **Motion and accessibility guardrails**: reduced motion and the new `holdStill` flag (for reading or speech) stop the idle loop, blink, spring and gesture, so no ticker runs, and show the still story pose. Deni is now decorative for TalkBack (`ExcludeSemantics`) unless tappable; a tappable Deni is a button named by `semanticLabel` (the Ask Deni sheet uses the existing `btnAskDeni` key), replacing the old label that read internal pose and LOD names aloud.
  4. **Existing placements only**: Check home hero at rest `pointing` (`lib/main.dart`, `EnpriveHomeHero`); Ask Deni sheet `raiseHand` before the first answer and after cancel (`lib/widgets/why_this_finding_sheet.dart`); the compact Deni inside PR #19's review hero Ask Deni button `raiseHand`, keeping `listening` and `thinking` for voice work (`lib/screens/review_result_screen.dart`); onboarding last screen `holdShield` on PR #19's promise card (`lib/screens/onboarding_flow_screen.dart`); Receipts empty state `carryReceipt` (`lib/screens/receipts_screen.dart`); Quick Settings Companion locked peeking card `peek` (`lib/screens/companion_screen.dart`). The design system preview cycles every pose automatically.
  5. **Tests (`test/deni_intent_poses_test.dart`, `test/goldens/`)**: 33 goldens (5 poses x 3 size tiers x light and dark, plus RTL for the 3 directional poses), gesture timeline unit tests (anticipation dip, single overshoot, exact settle, timing budget), reduced-motion and `holdStill` no-ticker tests, arrival gesture test, and decorative versus button semantics tests.
- **Skills Followed**: `.agents/skills/svg-mascot-animator/SKILL.md` with `references/creative-directions.md` (Guide the Eye, Carry and Place, Curious Peek), `references/rigging.md` (one concern per transform, story-frame reduced-motion pose) and `references/physics.md` (anticipation and release timing, damped spring, area-preserving `squash(sy, 0.55)` crouch, 6-10% lagged follow-through); `.agents/skills/mobile-app-ui-design/SKILL.md`; `.agents/skills/material-3/SKILL.md`; `.agents/skills/android-design/SKILL.md` (hero restraint, one custom thing moves); `.agents/skills/flutter-build-responsive-layout/SKILL.md`; `.agents/skills/flutter-add-widget-test/SKILL.md`; `.agents/skills/flutter-setup-localization/SKILL.md` (no new strings; reused `btnAskDeni`); `.agents/skills/dart-run-static-analysis/SKILL.md`. Sources: M3E audit report "Deni: identity and hands", Master spec v3 section 10, Deni addendum v2 placement rules.
- **Challenges & Root-Cause Fixes**:
  - **Two `ThemeData` types in tests**: `material_ui`'s `M3EThemeData.toThemeData()` is not Flutter's `ThemeData`; the golden stage uses Flutter `ThemeData(brightness:)` plus the real Enprive surface color, since the painter only reads brightness and the semantic glow fallback.
  - **Arrival frame readability**: the first gesture frames hung the resting arm below the ground line and started the shield off-canvas; the rest angle moved from 1.30 to 1.10 rad and the shield rise from 0.16 to 0.10 `ph`, and the home point was steepened to 0.62 rad so it aims down toward "Check an app" instead of empty space.
  - **Emulator ANRs (environmental)**: input-dispatch ANRs appeared on `emulator-5554` while the AVD had 157 MB free RAM and 1.3 GB swap in use, host load about 20 on 10 cores, and `system_server` itself skipped 217 frames; a hung `uiautomator dump` (continuous animation never idles) also held accessibility. Captures continued with screenshots and coordinate taps only.
  - **Rebase onto PR #19**: `lib/main.dart` and `lib/screens/onboarding_flow_screen.dart` conflicted because the reskin rebuilt Home (`EnpriveHomeHero`) and the last onboarding card (`_PromiseCard`); kept PR #19's structure and Direction A styling and re-applied only the pose choices. PR #19 also moved the review hero Deni to a 30 dp compact avatar inside the Ask Deni button, where props are not allowed, so that placement now raises a hand instead of carrying the receipt; the receipt story stays on the standard-size Receipts placement.
  - **Observed, not fixed here (theme lane)**: on a cold debug start the app shows the system theme until `_initializeDeviceAndIntent` restores the saved theme preference asynchronously.
- **Verification Status** (live checks are **Android 16 emulator `emulator-5554` / `Pixel_9` AVD only, NOT physical device**):
  - `flutter analyze`: **0 issues**
  - Full `flutter test`: **310 / 310 passed** after rebasing onto PR #19 (+40 new in `test/deni_intent_poses_test.dart`; the 30 tier goldens were regenerated because PR #19 changed the Direction A surface color behind Deni, with Deni itself unchanged)
  - `flutter build apk --debug --target-platform android-arm64`: succeeded for both `com.example.enprive` (before PR #18) and `com.mitechdlin.enprive`, installed in place with data kept
  - **Emulator-5554 captures** (`/Users/mi-tech/firstmate/data/enprive-deni-hands/captures/`): light Home pointing, Ask Deni sheet raise hand (compact, button named "Ask Deni"), saved review carry receipt (before PR #19 moved Deni into the Ask Deni button); dark Home pointing, Receipts empty state carry receipt, onboarding last screen hold shield, and the same screen at 200% system font scale. Only on-device sample reviews were run; the saved sample receipt was deleted again.
  - **Not captured on the emulator**: the emulator process exited mid-session (host memory pressure, see Challenges) before the Arabic RTL pass and the post-PR #19 Ask Deni button capture; RTL mirroring is covered by the three RTL goldens. The peek placement only appears on a locked phone, so it is covered by goldens only.
  - **Pending Physical Device Verification**: gesture feel, TalkBack and reduced motion on physical hardware (**Realme RMX5303**).
- **Next Immediate Action & Recommended Model**:
  - Review the PR into `feature/m3-expressive-rebrand`; after the freeze add the remaining poses (wave, inspect, present evidence, read book, open palms) on the same `DeniGesture` and mitten rig, wire `holdStill` to TTS playback on the review hero, and capture Arabic RTL and the Ask Deni button pose on the emulator once it is back. Recommended Model: **Claude Opus 5.5 / Gemini 4 Argon**.

---

## Iteration 53: D5.3-E — Two-Way App-Policy Linking (2026-11-22)

- **Branch / Commit State**: `fm/enprive-d53e-linking` rebased atop `origin/feature/m3-expressive-rebrand` HEAD `567d95c` (includes merged PR #19 Direction A UI rebuild and PR #20 Deni priority intent hand poses); committed and pushed for direct PR into `feature/m3-expressive-rebrand`. Model: **Gemini 4 Neon**.
- **Goal**: Remove the policy-first friction gap (Master Backlog H1): after a standalone policy-first review opens (Paste, URL, Document, `ACTION_SEND`, or `ACTION_PROCESS_TEXT`), let users link an installed Android app right on `ReviewResultScreen` to add the D5.3-B association check and local Android permission comparison without starting over, and unify the combined UX across policy-first and app-first paths.
- **Persistence & Schema Decision**: Zero receipt schema or SQLite (`enprive_receipts.db` v1) changes were needed. `PolicyReviewReceipt` already persists nullable `permissionReport`, `findings`, `sourceSnapshot.appIdentityMatchStatus`, and `supersedesReceiptId`. `AppPolicyAssociationReport` remains strictly in memory (`toJson().containsKey('associationReport') == false`), and reopening a saved linked receipt deterministically recomputes its in-memory textual/URL association signals on-device via `PolicyIntakeCoordinator.evaluateAppPolicyAssociation(...)`. Because `InstalledAppPickerModel` and `CompanionPolicyResolver` key off `receipt.permissionReport?.snapshot.packageName`, saving a policy-first receipt after linking an app automatically enables `"Policy review saved"` / `"Recently checked"` in the app picker and Quick Settings Companion lookup.
- **What Was Built & Modified** (zero Kotlin/Gradle changes; zero new dependencies; strict reuse of all four D5.3-D domain concepts without merging or parallel pipelines):
  1. **On-Device Linking & Unlinking Engine (`lib/domain/review/review_models.dart`, `lib/domain/permissions/permission_comparator.dart`, `lib/domain/review/deterministic_clause_scanner.dart`, `lib/services/intake/policy_intake_coordinator.dart`, `lib/domain/review/review_coordinator.dart`)**:
     - Added `PolicySourceSnapshot.copyWith(...)`, `clearPermissionReport` on `PolicyReviewReceipt.copyWith(...)`, and immutable `AppPolicyLinkResult` (pure in-memory bundle of updated `PolicyReviewReceipt` + `AppPolicyAssociationReport`).
     - Added `PermissionComparator.standaloneAndroidReportText` and `PermissionComparator.stripDeviceReportFromFindings(...)` so switching or unlinking apps cleanly strips previous `EvidenceStatus.deviceObserved` findings and restores standalone `whatAndroidReports` copy without touching verbatim policy quotes, SHA-256 digests, or URL/document provenance.
     - Exposed `PolicyIntakeCoordinator.evaluateAppPolicyAssociation(...)` delegating directly to `AppPolicyAssociationEvaluator.evaluate` (`provesDeveloperOwnership` remains structurally `false`).
     - Added `ReviewCoordinator.linkInstalledAppToReceipt(...)` and `unlinkInstalledAppFromReceipt(...)`: strictly on-device, deterministic, 0 AI/cloud calls, 0 persistence writes; strips previous device observations and mismatch summary suffixes before attaching a new app so Link -> Change -> Unlink -> Relink is idempotent; preserves `supersedesReceiptId` and `subjectTitle`; recalculates `overallState` cleanly on change/unlink while never promoting `insufficientEvidence` / `failedModelInference` / zero-finding `cloudUnavailableLocalFallback` receipts.
  2. **Instant Local Voice Summary Refresh (`lib/domain/voice/deni_voice_summary.dart`)**:
     - Added `DeniVoiceSummaryBuilder.withUpdatedDeviceContext(...)` so linking, changing, or unlinking immediately refreshes Deni's local permission and non-ownership association points with 0 AI/cloud calls while preserving any existing on-device/cloud AI policy summary bullets.
  3. **Direction A Two-Way Linking UI (`lib/widgets/review/enprive_linked_app_section.dart`, `lib/widgets/installed_app_picker_sheet.dart`, `lib/screens/review_result_screen.dart`, `lib/main.dart`, `lib/screens/receipts_screen.dart`)**:
     - Extended `InstalledAppPickerSheet` with optional `titleOverride`, `subtitleOverride`, and `selectedPackageName` (rendering a calm tonal `"Linked"` badge and folding it into the single curated TalkBack `semanticLabel` while keeping visual children `ExcludeSemantics`).
     - Created `EnpriveLinkedAppSection` and shared `EnprivePermissionComparisonList` following PR #19 Direction A tonal surfaces (no `enprive_colors.dart` import, no card outlines/lips, `>= 48dp` targets, LTR-isolated package IDs for RTL safety, `Wrap` action buttons for `360dp / 200%` scaling):
       - **Unlinked policy-first state**: calm tonal `"Compare with an app on this phone"` card with `"Link an installed app"` button (`review_result_link_app_card` / `review_result_link_app_btn`).
       - **Linked combined state (identical for policy-first -> link and app-first -> attach)**: linked app card (`review_result_linked_app_card`) with real launcher icon (`InstalledAppIcon`), app name, LTR package ID, plain-language D5.3-B association status (`review_result_association_status` in calm tonal fill) or amber mismatch/peer-ambiguity notice (`review_result_association_notice`, always clarifying that text and web links never prove ownership), `Change app` / `Unlink app` buttons, on-device permission comparison (fixing `!item.isRequested` to render `"Not requested by app"` instead of `"Not allowed"`, adding a calm `"No sensitive permissions matched in this check"` card when `items.isEmpty`, and showing plain non-misconduct wording), plus `Attach updated privacy policy` (`review_result_attach_new_policy_btn`).
     - Preserved D5.3-A lifecycle & safety invariants in `ReviewResultScreen`: explicit Save only; same-app re-selection with identical permissions refreshes peer-candidate association without creating a redundant draft; unlinking an unsaved link on a saved standalone receipt restores the saved baseline cleanly; linking/changing/unlinking a saved receipt enters `modifiedSavedDraft` with distinct draft ID, monotonic `createdAt`, and `supersedesReceiptId` anchored to `_persistedBaselineReceipt.id` while leaving historical saved receipts immutable; warm incoming OS intents remain guarded by `ReviewExitGuardController`; synthetic sample receipts (`EduTrack` / `CalmMath`) and permission-only inspections never expose Link/Change/Unlink actions. Forwarded `savedReceipts` from `main.dart` and `receipts_screen.dart`.
  4. **Plain-Language Localization (`lib/l10n/app_en.arb`, regenerated `lib/l10n/app_localizations*.dart`, `untranslated_messages.json`)**:
     - Added 32 jargon-free English template keys strictly to `lib/l10n/app_en.arb` and ran `flutter gen-l10n` (preserving secondary `.arb` files for human translation in D5.3-F and tracking them cleanly in `untranslated_messages.json`).
  5. **Tests (`test/two_way_linking_coordinator_test.dart`, `test/two_way_linking_ui_test.dart`, `test/receipt_save_state_machine_test.dart`)**:
     - Added 6 unit tests covering local linking (0 AI/cloud calls), Link -> Change -> Unlink -> Relink idempotency, `insufficientEvidence` non-promotion, peer-name ambiguity (`provesDeveloperOwnership == false`), zero-sensitive-permission / `notRequested` handling, JSON schema invariance, and `DeniVoiceSummaryBuilder.withUpdatedDeviceContext`.
     - Added 7 widget/E2E tests covering policy-first -> link -> same-app no-op -> change/mismatch -> empty sensitive permissions -> unlink, peer display-name ambiguity, D5.3-A saved baseline restore + immutable history + `supersedesReceiptId` + reopen recomputation, warm intent `ReviewExitGuardController` guard over unsaved linked draft, synthetic sample & permission-only exclusions, app-first -> attach consistency, and `360dp / 200%` text scale + Dark mode + Arabic RTL + reduced motion + `>= 48dp` touch targets.
     - Updated `test/receipt_save_state_machine_test.dart` Test 10 (`find.text('Focus Reader')` -> `findsWidgets`) because combined linked reviews now show the linked app name in both the hero card and the linked app card.
- **Skills Followed & Conflicts Flagged**:
  - Followed `.agents/skills/flutter-apply-architecture-best-practices`, `material-3` (all 6 references), `mobile-app-ui-design`, `flutter-add-widget-test`, `flutter-add-integration-test`, `dart-add-unit-test`, `dart-generate-test-mocks`, `flutter-setup-localization`, and `dart-run-static-analysis`.
  - Same established Flutter/Enprive skill notes apply: `material-3` targets Compose/Web (applied M3 tonal color/shape/target guidance in Flutter `material_3_expressive: 1.2.1`); tests use zero-codegen fakes & `MethodChannel` mocks rather than `mockito`/`build_runner`; secondary-locale ARB translations remain tracked in `untranslated_messages.json` for D5.3-F.
- **Challenges & Root-Cause Fixes**:
  - `_attachPermissionComparison` previously dropped `supersedesReceiptId` when building the returned `PolicyReviewReceipt`; fixed to preserve `baseReceipt.supersedesReceiptId` across all link/attach flows.
  - `_M3EPermissionListCard` previously rendered `"Not allowed"` even when `!item.isRequested` (`PermissionAlignmentState.notRequested`), and hid the entire permissions section when `report.items.isEmpty`; fixed in shared `EnprivePermissionComparisonList` and `EnpriveLinkedAppSection` (`review_result_permissions_empty_card`).
  - Rebased cleanly onto `origin/feature/m3-expressive-rebrand` (`567d95c`, PR #20 Deni hands) with zero merge conflicts and numbered this entry Iteration 53 after PR #20's Iteration 52.
- **Verification Status** (live runtime checks are **Android 16 emulator `emulator-5554` / `Pixel_9` AVD ONLY — NOT physical device**):
  - `flutter analyze`: **0 issues**
  - Full `flutter test`: **323 / 323 passed** (+13 new D5.3-E unit & widget tests; 0 regressions across PR #19 UI rebuild & PR #20 Deni pose goldens)
  - Gradle unit tests: skipped (0 Kotlin/Gradle changes)
  - `flutter build apk --debug --target-platform android-arm64`: succeeded (`SHA-256: 47b4a2bcddcdda735bcc6069626e603b620bc005061e46ed453fc1cf76a2a063`), installed in place on `com.mitechdlin.enprive` preserving app data (`134.8 MB`)
  - **Emulator-5554 live E2E walkthrough (`adb-axi`, captures in `/Users/mi-tech/firstmate/data/enprive-d53e-linking/emulator/`, `0` crashes/ANRs across 27,545 log lines)**:
    - **Policy-first -> Link installed app**: Delivered policy-first `ACTION_SEND` Chrome policy -> standalone review showed `"Compare with an app on this phone"` + `"Link an installed app"` (`902×147px`, `click=true`) -> tapped `"Link an installed app"` -> picked `Chrome` (`com.android.chrome`) -> linked card displayed real Chrome icon, `"App ID found in this policy"` with non-ownership copy, `Change app` (`351×126px`) & `Unlink app` (`325×126px`), 3 undisclosed permissions (`Allowed on this phone` / `Not allowed` / amber `Not in policy`) with non-misconduct summary, and updated Deni summary (`0` AI/cloud calls).
    - **Change app & Mismatch**: Tapped `Change app` -> picker displayed `"Change linked app"` and single TalkBack row `'Chrome, com.android.chrome, Not reviewed, Linked'` with tonal `"Linked"` badge -> switched to `Curre` (`com.mitech.curre`) -> amber `"This policy may be for a different app"` box explained the policy names `com.android.chrome` with `"Text and web links never prove who published or owns a policy."` and updated permissions (`Not requested by app` chips).
    - **Warm intent over unsaved linked draft (N1)**: Delivered warm `ACTION_SEND` over the unsaved linked draft -> `UnsavedReviewExitSheet` (`Save to Receipts` / `Discard without saving` / `Continue reviewing`) blocked silent loss; `Continue reviewing` kept the linked draft intact.
    - **Unlink app**: Tapped `Unlink app` -> cleanly restored `"Compare with an app on this phone"` / `"Link an installed app"`, `2 steps`, and policy-only findings; `Close` -> `Discard without saving` left `Receipts (2)` untouched.
    - **App-first consistency**: Tapped `Check an app` -> `Chrome` -> permission-only inspection (`40 OS Granted`, `"Add this app's privacy policy"`, no `"Link an installed app"`) -> attached Chrome policy -> combined screen displayed the identical `Linked app on this phone` card (`App ID found in this policy`, `Change app`, `Unlink app`, `Permissions on this phone`).
  - **Pending Physical Device Verification**: Live TalkBack and two-way linking walkthrough on physical hardware (**Realme RMX5303**) remain pending.
- **Next Immediate Action & Recommended Model**:
  - Review PR into `feature/m3-expressive-rebrand`, run the queued plain-language copy pass, translate tracked keys in D5.3-F, and complete physical **Realme RMX5303** verification. Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

## Iteration 54: End-User Plain-Language Copy Audit & Technical Disclosure Simplification (2026-11-22)

- **Branch / Commit State**: `fm/enprive-plain-copy` atop `origin/feature/m3-expressive-rebrand` HEAD `5c526db` (includes merged PR #17 Deni voice, PR #18 app ID, PR #19 Direction A UI rebuild, PR #20 Deni intent hand poses, and PR #21 D5.3-E two-way app-policy linking); direct PR into `feature/m3-expressive-rebrand`. Model: **Claude Opus 5.5**.
- **Source**: Owner & Firstmate plain-language audit brief + Education Wedge Strategy (`/Users/mi-tech/firstmate/data/enprive/education-wedge-strategy.md`), M3 Expressive audit copy notes (`/Users/mi-tech/firstmate/data/enprive-m3e-audit/report.md`), Master Product Specification v3 copy/voice and evidence-category sections, and Deni addendum.
- **What Was Built & Modified** (zero logic, schema, persistence, or consent-gating changes):
  1. **Full Copy Inventory (`docs/plain_copy_inventory.md`, `/Users/mi-tech/firstmate/data/enprive-plain-copy/copy-inventory.md`)**:
     - Catalogued every user-visible string across `lib/l10n/app_en.arb` (including the 32 new two-way linking keys from PR #21) and hardcoded strings in `lib/`, classifying each as `keep`, `simplify`, `remove`, or `move to advanced details` with old text -> new text -> rationale.
  2. **Localization (`lib/l10n/app_en.arb`, `untranslated_messages.json`)**:
     - Rewrote developer vocabulary in `lib/l10n/app_en.arb` for an approx. 10–12 year old / parent / teacher reading level while keeping evidence and consent honesty exact (`"No concern identified in the reviewed evidence. This is not a safety certification."` preserved verbatim; never claims `"safe"`, `"approved"`, or `"compliant"`):
       - Provenance & evidence badges: `"Checked offline on this phone"` (was `"Offline local scan"`), `"Source not available"` (was `"Processing location unavailable"`), `"Source unknown"` (was `"Processing source unknown"`), `"Matched in policy"` (was `"Source matched"`), `"Seen on this phone"` (was `"Device observed"` / `"Observed on this phone"`), `"Deni's explanation"` (was `"Interpretation"`), `"Not found in policy"` (was `"Unverified"` / `"Unverified claim"`), `"Exact quote from policy"` (was `"Quote verified in policy"`), `"Allowed on phone"` (was `"OS Granted"`), `"Sample app"` (was `"Synthetic example"`).
       - Cloud consent & voice disclosures: replaced `"PII"`, `"masked"`, `"scrubbed"`, `"redacted"`, `"payload"`, `"Firebase AI Logic"`, and internal voice model identifier `"Puck"` with `"personal details hidden"`, `"Exact text to be sent"`, `"No personal details found"`, `"Hidden ({count})"`, and `"Expressive cloud voice"`.
       - Policy text & fingerprints: replaced `"Reviewed policy snapshot"` / `"Snapshot digest · FNV-1a 64-bit"` with `"Reviewed policy text"` / `"Document fingerprint"` and a plain explanation (`"A unique code that helps verify this is the exact text Enprive checked. If even one letter changes, this code changes too."`).
       - App picker, intake & two-way linking: replaced `"Search by app or package name…"` with `"Search by app name or App ID…"`, removed `"SHA-256 snapshot hash"` / `"scrapes"` from intake disclosures, simplified `"Android permissions"` / `"Android shows"` in `linkInstalledAppCardBody` and `permissionComparisonLimitationNote` to `"phone permissions"` / `"Your phone shows"`, and added 14 new plain-language ARB keys (`sourceDeviceInspection`, `appIdPrefix`, `advancedDetailsTitle`, `advancedDetailsSubtitle`, `sourceSectionTitle`, `cloudPayloadLabel`, `cloudPayloadNoPiiLabel`, `cloudPayloadHiddenCount`, `summarySourceOnDevice`, `summarySourceInCloud`, `summarySourceOffline`, `summarySourceUnknown`, `notFromPolicySuffix`, `sampleNotFromPolicySuffix`).
     - Stripped modified keys from the 11 secondary `.arb` files (no machine translation) and regenerated `lib/l10n/app_localizations*.dart` + `untranslated_messages.json` via `flutter gen-l10n`.
  3. **Collapsible "Advanced details" & "How Enprive checked this" Disclosures (`lib/screens/review_result_screen.dart`, `lib/screens/finding_detail_screen.dart`, `lib/widgets/analysis_process_trace.dart`, `lib/widgets/review_progress_sheet.dart`, `lib/screens/companion_screen.dart`)**:
     - Converted `_SourceProvenanceBlock` on `ReviewResultScreen` and the reviewed-text modal sheet into a `"Where this policy came from"` summary card with a plain one-line explanation and a collapsible `"Advanced details"` expander (`Key('source_advanced_details_toggle')` / `Key('snapshot_advanced_details_toggle')`) housing UTC capture time, Canonical URL, Redirected from URL, file name/MIME/plain status (`Read on this phone`), Document fingerprint, and SHA-256 source hash.
     - Removed the repetitive `sha256Digest` footer from `FindingDetailScreen` quote cards (kept in the source sheet's `Advanced details` expander).
     - Removed the `"App Check"` developer badge from `ReviewProgressCard` (shows `"In the cloud"` / `"On this device"`), hid the live-streaming `thoughtSignature` token pill during streaming, and moved `"Check ID: ..."` inside the expanded `"How Enprive checked this"` section of `AnalysisSavedTraceCard`.
     - Added an `"Advanced details"` expander (`Key('companion_advanced_details_toggle')`) on `CompanionScreen` for policy document fingerprints and SHA-256 hashes.
  4. **Plain `"App ID:"` Labelling & Companion / Learn Simplification (`lib/widgets/installed_app_picker_sheet.dart`, `lib/widgets/intake/unified_policy_intake_sheet.dart`, `lib/widgets/review/enprive_linked_app_section.dart`, `lib/screens/review_result_screen.dart`, `lib/screens/companion_screen.dart`, `lib/screens/learn_home_screen.dart`, `lib/domain/companion/companion_policy_resolver.dart`, `lib/domain/permissions/permission_comparator.dart`, `lib/domain/review/review_coordinator.dart`)**:
     - Prefixed raw Android package identifiers with `"App ID: "` across the app picker, intake sheet locked/selected app cards, two-way linked app card (`EnpriveLinkedAppSection`), permission-only inspection card, and Quick Settings Companion confirmation card, and removed the raw `(${appPermissions.packageName})` suffix from `ReviewCoordinator` receipt `sourceLabel` headings.
     - Simplified Quick Settings Companion (`"Listed by app · Allowed / Not allowed / Ad ID"`, `"Couldn't read app permissions"`, `"This app doesn't ask for any sensitive permissions on your phone."`, `"Match what the popup on your screen asked for"`) and Learn (`"Camera, mic, location & ad IDs"`, `"Fake links, login codes & scams"`, `"Tricky Design"`).
- **Skills Followed**: `.agents/skills/flutter-setup-localization/SKILL.md`, `.agents/skills/mobile-app-ui-design/SKILL.md`, `.agents/skills/material-3/SKILL.md`, `.agents/skills/flutter-add-widget-test/SKILL.md`, `.agents/skills/dart-run-static-analysis/SKILL.md`.
- **Challenges & Root-Cause Fixes**:
  - **`360dp / 200%` text-scale overflow in `_SourceProvenanceBlock` and `EnpriveProvenanceChip`**: Under Flutter's Ahem test font at `textScale: 2.0` on a `360dp` viewport, unconstrained `Text` children inside `Row(mainAxisSize: MainAxisSize.min)` overflowed horizontally. Wrapped the label `Text` widgets inside `Flexible` across `EnpriveProvenanceChip`, `_SourceProvenanceBlock`, `CompanionScreen`, and `AnalysisSavedTraceCard`.
  - **Distinct card title vs expander label on `AnalysisSavedTraceCard`**: Kept `analysisTraceDefaultTitle` (`"How this review was checked"`) distinct from the toggle CTA (`"How Enprive checked this"`) so widget finders and TalkBack distinguish the card heading from the disclosure button.
- **Verification Status** (live checks on **Android 16 emulator `emulator-5554` / `Pixel_9` AVD only — NOT physical device**):
  - `flutter analyze`: **0 issues**
  - Full `flutter test`: **323 / 323 passed** after rebasing onto `origin/feature/m3-expressive-rebrand` (`5c526db`)
  - `flutter build apk --debug --target-platform android-arm64`: succeeded, installed in place on `com.mitechdlin.enprive` with app data preserved
  - **Emulator-5554 screenshots** (`/Users/mi-tech/firstmate/data/enprive-plain-copy/screenshots/before/` and `after/`): captured Home (`Sample app` badge), App Picker (`Search by app name or App ID...`, `App ID: com.mitech.curre`), Unified Policy Intake Sheet (`Check policy text`), Cloud Consent Sheet (`1 personal detail is hidden first.`, `Hidden (1)`, `Exact text to be sent`), Review Result hero (`Checked offline on this phone`, `Summarized offline on this phone`), Key Findings & `How Enprive checked this`, Sample permissions (`Sample permissions (Sample app)`), Source card collapsed & expanded (`Where this policy came from · Sample app` -> `Advanced details`), Finding Detail screen (clean quote card without hash footer), Learn (`Camera, mic, location & ad IDs`, `Fake links, login codes & scams`, `Tricky Design`), and Settings (`Ready to check policies offline on this phone.`).
- **Next Immediate Action & Recommended Model**:
  - Review and merge the PR into `feature/m3-expressive-rebrand`, translate the updated keys in `untranslated_messages.json` during D5.3-F localization review, and run physical **Realme RMX5303** verification. Recommended Model: **Claude Opus 5.5 / Gemini 4 Argon**.

---

## Iteration 55: Learn Folder Card Label Fix — "3 guides" -> "3 tips" (2026-11-22)

- **Branch / Commit State**: `fm/enprive-learn-label` atop `origin/main` HEAD; code commit `710c7c7`; direct PR into `main`. Model: **Devin CLI (SWE-2 Flash)**.
- **Source**: Learn audit `/Users/mi-tech/firstmate/data/enprive-learn-audit/report.md` section 1 + owner decision 1A (Learn stays untouched before the 28 Nov 2026 feature freeze except for this misleading-label fix).
- **What Was Built & Modified**:
  - `lib/screens/learn_home_screen.dart`: changed `shortStat: '3 guides'` to `'3 tips'` on all four `_LearnPillarGuide` entries (`permissions_consent`, `reading_policies`, `scams_safety`, `manipulative_consent`). Each card opens one sheet containing 3 `keyTakeaways` plus a `quickCheckQuestion` — "3 tips" is accurate; "3 guides" implied three separate guides.
  - `test/d5_navigation_shell_test.dart`: updated the D5.2 folder-card semantic label assertion to `'Permissions & Consent. 3 tips. Camera, mic, location & ad IDs'`.
  - No other Learn content, design, strings, or logic touched.
- **Challenges & Root-Cause Fixes**: None — one-line label correction plus its single asserting test.
- **Verification Status**:
  - `flutter analyze`: **0 issues**
  - Full `flutter test`: **323 / 323 passed**
  - `flutter build apk --debug --target-platform android-arm64`: succeeded (`app-debug.apk`)
- **Next Immediate Action & Recommended Model**:
  - Review and merge the PR into `main`; keep Learn frozen per owner decision 1A until after 28 Nov 2026. Recommended Model: **Devin CLI (SWE-2 Flash)** for any further freeze-window fixes.

---

## Iteration 56: Four Illustrated Offline Full-Screen Learn Lessons (L1–L4) & Offline TTS (2026-11-22)

- **Branch / Commit State**: `fm/enprive-learn-lessons-2` rebased cleanly onto `origin/main` HEAD `dd22b32` (includes merged PR #25 `ThirdPartyDiagram` & `EvidenceLayersDiagram` and PR #26 Phase 2 diagrams); direct PR into `main`. Model: **Gemini 4 Neon**.
- **Source**: Learn audit (`/Users/mi-tech/firstmate/data/enprive-learn-audit/report.md`, Option 2 stretch before 28 Nov 2026 feature freeze), owner decisions 1A/2A/3A/4A, `/Users/mi-tech/firstmate/data/enprive-learn-refs.md`, and Firstmate full-screen lesson & rebase steering.
- **Skills Used**:
  - `material-3` (`SKILL.md` and all six references: `color-system.md`, `typography-and-shape.md`, `component-catalog.md`, `layout-and-responsive.md`, `navigation-patterns.md`, `theming-and-dynamic-color.md`)
  - `mobile-app-ui-design` (`SKILL.md` and `references/industry-conventions.md`)
  - `flutter-apply-architecture-best-practices`
  - `flutter-build-responsive-layout`
  - `flutter-add-widget-test`
  - `flutter-setup-localization` (English `app_en.arb` template only; 11 secondary locales tracked in `untranslated_messages.json`, never machine-translated)
  - `dart-run-static-analysis`
  - `svg-mascot-animator` (`SKILL.md` and `references/creative-directions.md`, `rigging.md`, `physics.md` — compact `DeniAnimatedMascot` with `holdStill: true`, never `holdShield`)
- **What Was Built & Modified**:
  1. **Data-Driven Learn Lesson Registry (`lib/domain/learn/learn_lesson.dart`)**:
     - Defined `LearnTopicCategory`, `LearnLessonIds`, `LearnQuickCheck`, `LearnLesson` (`shortStat`, `spokenText`), and single content registry `buildLearnLessons(AppLocalizations l10n)` covering all four lessons:
       - **L1 (`privacy_policy`)**: What a privacy policy is (and what it can't prove) — Topic 1 (4 steps).
       - **L2 (`android_permissions`)**: Android permissions explained — the 4 Android choices and where to review them — Topic 3 (5 steps).
       - **L3 (`third_parties`)**: Who else gets data: ads, analytics & third parties — Topic 4 (4 steps).
       - **L4 (`evidence`)**: How to read Enprive's evidence — the 4 evidence layers and 5 exact Review categories — Topic 8 (5 steps).
     - Structured so future topics (2, 5, 6, 7, 9, 10) require only content entries without screen or routing rewrites.
  2. **Full-Screen M3E Lesson Experience (`lib/screens/learn_lesson_screen.dart`, `lib/screens/learn_home_screen.dart`, `lib/main.dart`)**:
     - Replaced modal bottom sheets with a full-screen pushed route (`LearnLessonScreen.open(...)` / `.route(...)`, using `Duration.zero` `PageRouteBuilder` when `MediaQuery.maybeDisableAnimationsOf` is set and native `MaterialPageRoute` otherwise).
     - Pinned collapsing M3E `SliverAppBar` (`surfaceContainer` on scroll, `48dp` RTL-mirrored Back button, crossfading collapsed title excluded from Semantics while invisible so TalkBack reads the title once), Direction A tonal hero header (`Lesson X of N` + segmented progress bar + `Semantics(header: true)`), scrollable body (plain intro, generous diagram surface, segmented tonal steps, interactive 3-option quick check with compact still Deni + live-region feedback, `'Check an app on this phone'` bridge into the real Check flow, and responsive Previous/Next lesson navigation).
     - Pinned `Scaffold.bottomNavigationBar` (`learn_lesson_audio_bar`) keeps an always-reachable `>= 48dp` offline `Listen` / `Stop` control wired exclusively to Android's local TTS path (`HybridAiBridge.speakText` / `stopSpeaking` + `voicePlaybackEvents`) reading the plain lesson script (`< 2,200` chars, well within `DeniVoicePolicy.MAX_TTS_INPUT_CHARS = 3200`) with zero cloud calls, zero consent sheets, and zero new packages.
     - Preserved `LearnHomeScreen` structure, topic filter chips, 2x2 folder cards, and Check bridge; updated folder titles/subtitles/stats to localized `app_en.arb` strings and forwarded `hybridBridge: _bridge` from `lib/main.dart`.
  3. **Custom Flutter Vector Diagrams (`lib/widgets/learn/diagrams/`)**:
     - **L1 (`policy_limit_diagram.dart`)**: New `PolicyLimitDiagram` showing *Policy says* (`SourceSerif4` policy quotation snippet) -> *Phone shows* -> dashed *Still unknown* boundary + compact still Deni callout.
     - **L2 (`permissions_ladder_diagram.dart`)**: New `PermissionsLadderDiagram` depicting Android's 4 permission levels (*Don't allow*, *Ask every time*, *While using the app*, *All the time* with hatched amber dashed caution bar) + Deni feature-fit reminder.
     - **L3 (`third_party_diagram.dart`)**: Reused PR #25's merged `ThirdPartyDiagram` wired to localized strings from `app_en.arb`, with surgical polish (top `Wrap` legend replacing negative-width `Positioned`, RTL x-mirroring, centered nodes, curved horizontal S-connectors preventing arrow-over-text on `"Helpers & crashes"`, vertical side trunk at 200% text scale, non-English-dependent `isFirstParty` icon flag, and bounded-height scroll safety).
     - **L4 (`evidence_layers_diagram.dart`, `evidence_categories_legend.dart`)**: Reused PR #25's merged `EvidenceLayersDiagram` wired to the exact Review screen labels (`Matched in policy`, `Seen on this phone`, `Deni's explanation`, `Not found in policy`) with surgical fixes removing fixed-height clipping and mid-word wrap at 200% scale, paired with new `EvidenceCategoriesLegend` pulling all 5 categories directly from `EvidenceCategoryStyle.order` & `EvidenceCategoryStyle.of(context, category)`.
     - All diagrams follow Direction A tonal styling (light & dark), carry meaning via icons/line styles/labels (never color alone), mirror cleanly in RTL, scale to 200% text without overflow, respect reduced motion, and expose a single story-telling `Semantics` description for TalkBack.
  4. **Plain-Language Original Copy & Localization (`lib/l10n/app_en.arb`, generated `lib/l10n/app_localizations*.dart`, `untranslated_messages.json`)**:
     - Added all lesson, diagram, navigation, and Learn home strings strictly to `lib/l10n/app_en.arb` (100% original wording, no Common Sense CC BY-NC-ND text, no developer jargon, no legal advice, no binary safety claims, no external links or videos). Regenerated localizations via `flutter gen-l10n`; all 11 secondary `.arb` files remain untouched and tracked in `untranslated_messages.json`.
  5. **Tests (`test/learn_lessons_test.dart`, `test/learn_diagrams_test.dart`, `test/d5_navigation_shell_test.dart`)**:
     - Added full-screen lesson widget & accessibility tests across L1–L4 (Light, Dark, `200%` text at `360dp`, Arabic RTL, reduced motion, TalkBack Semantics, offline Listen/Stop TTS toggling, interactive quick check, Previous/Next traversal, Back/system-back, Check bridge, and topic filters).
     - Preserved PR #25's L3/L4 diagram tests and PR #26's 25 Phase 2 diagram tests (`test/learn_diagrams_batch2_test.dart`), and added full Light/Dark/320dp/420dp/200%/RTL/Semantics tests for `PolicyLimitDiagram`, `PermissionsLadderDiagram`, and `EvidenceCategoriesLegend`.
- **Challenges & Root-Cause Fixes**:
  - **Bounded-height test overflow at 200% text scale**: `test/learn_diagrams_test.dart` mounts diagrams directly in bounded `Scaffold(body: Center(...))` containers; wrapping diagram bodies in `SingleChildScrollView(primary: false)` only when `constraints.maxHeight.isFinite` eliminated bounded-height overflows while keeping unconstrained vertical flow inside `LearnLessonScreen`'s `CustomScrollView`.
  - **Visual polish from live emulator review**: Emulator captures uncovered mid-word wrapping (`"Deni's explanatio/n"`) in `EvidenceLayersDiagram` Layer 3 and straight connector lines crossing `"Helpers & crashes"` plus hidden negative-width badges in `ThirdPartyDiagram`. Resolved by placing badge + icon above full-width titles in `EvidenceLayersDiagram` and switching `ThirdPartyDiagram` to a `Wrap` top legend, curved cubic horizontal branches, and a vertical side trunk in stacked mode.
  - **Continuous idle Deni animation vs. `pumpAndSettle()`**: On `LearnHomeScreen`, Deni's idle breathing ticker never settles when `disableAnimations: false`; replaced `pumpAndSettle()` in navigation tests with explicit route-transition pumps (`pump` + `2x pump(350ms)`).
- **Verification Status** (live runtime checks are **Android 16 emulator `emulator-5554` / `Pixel_9` AVD ONLY — NOT physical device**):
  - `flutter analyze`: **0 issues**
  - Full `flutter test`: **374 / 374 passed** (rebased atop `origin/main` `dd22b32`; includes all 25 PR #26 Phase 2 diagram tests and +15 new lesson/diagram tests)
  - `flutter build apk --debug --target-platform android-arm64`: succeeded (`SHA-256: d26b22a30229975261a94bff850506973c14a3d450ce3e0b68f66380f468eafc`), installed in place on `com.mitechdlin.enprive` preserving app data (`135.4 MB`)
  - **Emulator-5554 live full-screen captures** (`/Users/mi-tech/firstmate/data/enprive-learn-lessons-2/captures/`, **0 crashes / 0 ANRs** across `7,736` log lines since `learn-fullscreen-qa`, **0 cloud calls**):
    - Light (100% EN): `light_learn_home.png`, `light_l1_policy.png`, `light_l1_policy_bottom.png`, `light_l1_policy_listening.png` (verified live offline Android TTS toggling to `Stop` + `Phone voice · Offline`), `light_l2_permissions.png`, `light_l3_third_parties.png`, `light_l4_evidence.png`, `light_l4_evidence_categories.png`.
    - Dark (100% EN): `dark_learn_home.png`, `dark_l1_policy.png`, `dark_l2_permissions.png`, `dark_l3_third_parties.png`, `dark_l4_evidence.png`.
    - 200% text (`font_scale=2.0`, Light EN): `scale200_learn_home.png`, `scale200_l1_policy.png`, `scale200_l2_permissions.png`, `scale200_l3_third_parties.png`, `scale200_l4_evidence.png`.
    - Arabic RTL (`ar`, Light 100%): `ar_learn_home.png`, `ar_l1_policy.png`, `ar_l2_permissions.png`, `ar_l3_third_parties.png`, `ar_l4_evidence.png`.
    - Emulator restored to original settings (`language_code=en`, `theme_mode=system`, `font_scale=1.0`, `Night mode: yes`).
  - **Pending Physical Device Verification**: Live TalkBack and offline TTS walkthrough on physical **Realme RMX5303** remain pending.
- **Next Immediate Action & Recommended Model**:
  - Review and merge into `main`, then wire PR #26's Phase 2 diagrams (Topics 2, 5, 7, 9) into `buildLearnLessons` after freeze, translate tracked keys in `untranslated_messages.json` during D5.3-F, and complete physical **Realme RMX5303** verification. Recommended Model: **Gemini 4 Argon / Claude Opus 5.5**.

---

## Iteration 57: D5.3-F Stage 1 (PR 1) - 12-Locale Glossary, Audit Tooling, Settings Draft Note, and ar/es/fr/hi Translations (2026-11-23)

- **Branch / Commit State**: `fm/enprive-d53f-l10n` atop `origin/main` HEAD `5fafa43`; direct PR into `main`. Model: **Gemini 4 Neon**.
- **Skills Used**: `flutter-setup-localization`, `dart-run-static-analysis`, `flutter-add-widget-test`.
- **What Was Built & Modified**:
  1. **Step 0 Glossary & Tooling (`docs/l10n_glossary.md`, `tool/l10n_status.py`)**:
     - Authored a 12-locale terminology, register, punctuation, and CLDR plural glossary anchored to the 142 previously translated keys in each secondary ARB.
     - Added stdlib-only `tool/l10n_status.py` reporting missing/extra keys, placeholder mismatches, CLDR plural validity, em dashes, identical-to-English strings, and length outliers, plus `--write-untranslated` and `--changed-since <git-ref>` for cheap pre-freeze delta passes.
  2. **Honest AI-Translation Draft Note (`lib/l10n/app_en.arb`, `lib/screens/settings_screen.dart`)**:
     - Added one new English key `translationDraftNotice` and rendered it calmly in the Language `ListTile` subtitle using existing Settings `bodySmall` styling (no other UI changes).
  3. **Stage 1 Locales (`lib/l10n/app_ar.arb`, `app_es.arb`, `app_fr.arb`, `app_hi.arb`, generated `app_localizations*.dart`, `untranslated_messages.json`)**:
     - Translated all 406 missing keys per locale (548/548 keys complete in `ar`, `es`, `fr`, `hi`), including all Learn L1-L8 lessons, plain-language copy, two-way linking, consent disclosures, and Deni voice strings. Preserved all 142 legacy keys, exact ICU placeholders, CLDR plurals (6 forms in `ar`), product names (`Enprive`, `Deni`, `App ID`), and zero em dashes.
  4. **Tests (`test/l10n_completeness_test.dart`, `test/m3e_custom_cards_test.dart`)**:
     - Added ARB integrity and completeness tests asserting zero em dashes across all 12 ARBs, identical placeholder sets, no extra keys, 100% English key coverage for completed locales (`ar`, `es`, `fr`, `hi`), and Settings draft-note rendering in EN and Arabic RTL at 200% text scale.
     - Updated `test/m3e_custom_cards_test.dart` Arabic RTL `EnpriveReceiptCard` test to assert `lookupAppLocalizations(const Locale('ar')).quotesVerifiedCount(1)` instead of the old untranslated English fallback.
- **Challenges & Root-Cause Fixes**:
  - Back-translation & self-review caught 4 polish fixes prior to shipping: Arabic masculine/feminine agreement in `permissionComparisonMismatchNote` (`many`/`other`), French `tu`/`vous` register consistency in Lesson 8 (`Stop, Réfléchir, Partager`), French parity for `hideStreamedThoughts`, and Hindi `btnUnlinkApp` (`ऐप लिंक हटाएँ` instead of `ऐप हटाएँ` to avoid confusion with uninstalling).
  - Shared `emulator-5554` had a concurrent install at 17:42; re-installed our debug APK cleanly with `lastUpdateTime` verification (`MATCH: True`) before capturing final Arabic, Hindi, and French 200% screens.
- **Verification Status** (`emulator-5554` Pixel_9 AVD only, not physical device; 0 cloud calls):
  - `python3 tool/l10n_status.py --locales ar,es,fr,hi --strict`: 548/548 keys, 0 missing, 0 placeholder mismatches, 0 plural errors, 0 em dashes.
  - `flutter gen-l10n` & `flutter analyze`: **0 issues**.
  - Full `flutter test`: **391 / 391 passed**.
  - `flutter build apk --debug --target-platform android-arm64`: succeeded.
  - Visual QA PNGs saved in `/Users/mi-tech/firstmate/data/enprive-d53f-l10n/` and inspected: all 6 Arabic RTL screens (Home, Settings, Learn home, Lesson 1, Consent sheet, Review result), all 6 Hindi screens, and French 200% Home + Settings (0 crashes across 13,144 log lines; zero text clipping or overflow).
- **Next Immediate Action & Recommended Model**: Open PR 1 into `main`, then proceed to Stage 2 (PR 2: `de`, `it`, `pt`, `ru`). Recommended Model: **Gemini 4 Neon / Claude Opus 5.5**.

---

## Iteration 58: Pause checkpoint: waiting for the Nano 4 phone (2026-11-23)

- **Date**: 2026-11-23
- **Branch / Base Commit**: `fm/enprive-readme-pause` atop `origin/main` HEAD `bb247b9`
- **Models Used**: Gemini 4 Neon
- **What Was Built / Changed** (docs only; zero app code, Gradle, or ARB changes):
  - Rewrote [`README.md`](README.md) in warm, plain English (~10-12 year old reading level up front, technical map below) explaining who Enprive is for, what it does and will never do, how on-device-first hybrid AI + consent + redaction + quote verification + document fingerprints work, where things honestly stand, how to build and test it, a #BuildHybridAI 2026 judge file map, accessibility/languages, a "What this README does not promise" note, roadmap, contributing, and MIT license.
  - Updated the `Current Project Snapshot` header in `journal.md` to reflect `origin/main` (`bb247b9`), the `paused for physical testing` state, the 28 November 2026 feature freeze, and the 30 November 2026 competition deadline without rewriting historical entries.
- **What Is Merged on `main` (PRs #10 to #30 by theme)**:
  - **DOCX extraction fix**: https://github.com/MI-TECHDLIN/enprive/pull/10 (hardened streaming `XmlPullParser` DOCX extraction on Android, fixing Harmony DOM parser failures).
  - **Accessibility & intake fixes**: https://github.com/MI-TECHDLIN/enprive/pull/12 (app picker clear-button semantics and no Retry on permanently blocked URLs), https://github.com/MI-TECHDLIN/enprive/pull/13 (shared focusable `EnpriveTactilePressable` for tactile buttons and hero CTA).
  - **Firebase App Check SDK alignment & enforcement**: https://github.com/MI-TECHDLIN/enprive/pull/14 (Firebase BoM `35.2.0`, build-type-isolated Debug vs Play Integrity providers, process-level `EnpriveApplication` init). App Check enforcement on `firebaseml.googleapis.com` was enabled on 2026-11-22 and re-tested on the emulator on 2026-11-23.
  - **D5.3-D Phase 3c unified intake & draft-loss guard**: https://github.com/MI-TECHDLIN/enprive/pull/15 (migrated Home manual intake, sample fixtures, `ACTION_SEND` URL/text/documents, and `ACTION_PROCESS_TEXT` into `UnifiedPolicyIntakeSheet` + `PolicyIntakeCoordinator`, plus N1 warm-intent `ReviewExitGuardController`).
  - **Deni voice & priority hand poses**: https://github.com/MI-TECHDLIN/enprive/pull/17 (evidence-grounded plain-language summary + consented `gemini-3.8-flash-tts` voice with offline Android TTS fallback), https://github.com/MI-TECHDLIN/enprive/pull/20 (5 priority intent hand poses with one-shot `DeniGesture`).
  - **Android Application ID migration**: https://github.com/MI-TECHDLIN/enprive/pull/18 (migrated `applicationId` to `com.mitechdlin.enprive` while keeping Kotlin `namespace = "com.example.enprive"`, updated Firebase config, and verified signed release APK).
  - **Direction A "Calm Evidence" UI rebuild**: https://github.com/MI-TECHDLIN/enprive/pull/19 (P0-P2 M3 Expressive rebuild from Deni's teal seed, evidence ring hero, segmented findings, Undo receipt delete, connected Settings controls, onboarding Option 1).
  - **Two-way app-policy linking**: https://github.com/MI-TECHDLIN/enprive/pull/21 (D5.3-E strictly on-device Link / Change / Unlink installed apps from policy-first reviews).
  - **Plain-language copy pass**: https://github.com/MI-TECHDLIN/enprive/pull/22 (rewrote developer terms across core screens and moved hashes/technical fields into collapsible `Advanced details`).
  - **Mainline rebrand merges**: https://github.com/MI-TECHDLIN/enprive/pull/11, https://github.com/MI-TECHDLIN/enprive/pull/16, and https://github.com/MI-TECHDLIN/enprive/pull/23 (synced and landed `feature/m3-expressive-rebrand` onto `main`).
  - **Offline illustrated Learn lessons 1-8**: https://github.com/MI-TECHDLIN/enprive/pull/24 (`3 tips` label fix), https://github.com/MI-TECHDLIN/enprive/pull/25 (L3/L4 diagrams), https://github.com/MI-TECHDLIN/enprive/pull/26 (Phase 2 diagrams), https://github.com/MI-TECHDLIN/enprive/pull/27 (full-screen offline Lessons 1-4 + offline TTS), https://github.com/MI-TECHDLIN/enprive/pull/28 (Lessons 5-8 wired + em dash cleanup), https://github.com/MI-TECHDLIN/enprive/pull/29 (collision-free flex layout fix for Lessons 5-8 diagrams).
  - **Translations Stage 1 (`ar`, `es`, `fr`, `hi`)**: https://github.com/MI-TECHDLIN/enprive/pull/30 (12-locale glossary, `tool/l10n_status.py`, Settings AI-draft notice, and 548/548 keys for `ar`, `es`, `fr`, `hi`).
- **What Is Verified and Where (Emulator Only)**:
  - Automated checks on `main` (`bb247b9`): `flutter analyze` **0 issues**, `flutter test` **391 / 391 passing**, Android JVM unit tests **75 / 75 passing**, signed arm64 release APK verified with `apksigner` (Iteration 50).
  - Live runtime checks across PRs #10-#30 were executed on the **Android 16 emulator (`emulator-5554` / `Pixel_9` AVD) only**, not on physical hardware.
  - Enforced App Check debug token minting (`enprive-appcheck-rerun`, 2026-11-23 on `emulator-5554`) obtained limited-use tokens with `0` HTTP 403 / `App attestation failed` errors and `0` crashes/ANRs.
- **What Is Open and Why**:
  - **Gemini Nano 4 proof & all real-device checks**: paused waiting for a Gemini Nano 4 capable phone (real `ONLY_ON_DEVICE` Nano 4 execution, signed release Play Integrity attestation, live TalkBack/Switch Access, audio auditioning, SAF/DOCX/Quick Settings physical walkthroughs).
  - **Live cloud model success unproven on free tier**: on 2026-11-23 (`enprive-appcheck-rerun`), consented `gemini-3.8-flash` calls returned upstream HTTP 503 ("high demand") and `gemini-3.8-flash-tts` calls timed out past the 45s budget on the Spark plan, falling back honestly to the local clause scan and offline device TTS.
  - **Translations Stages 2 & 3 + hardcoded-string cleanup**: Stage 2 (`de`, `it`, `pt`, `ru`), Stage 3 (`ja`, `ko`, `zh`), and hardcoded-string cleanup are held on separate work branches / draft PRs outside `main` (on `main`, those 7 locales remain at 142/548 keys). Native-speaker review of AI-drafted locales is still needed.
  - **Hackathon quota request & billing decision**: pending owner decision / #BuildHybridAI quota support so live cloud summary and expressive voice can succeed reliably during demo recording.
- **Known Issues**:
  - Upstream Spark free-tier capacity limits (`503` high demand on `gemini-3.8-flash`; >45s stream timeouts on `gemini-3.8-flash-tts`).
  - Occasional 10s `APIController: HeaderProvided` App Check token exchange timeout on slow emulator networks (observed on attempt 2 of the 2026-11-23 enforced re-run).
  - Cold debug launch briefly shows the system theme until saved `ThemeMode` finishes loading asynchronously (`_initializeDeviceAndIntent`).
  - 7 secondary locales (`de`, `it`, `pt`, `ru`, `ja`, `ko`, `zh`) still carry 406 untranslated keys on `main`, and Stage 1 AI drafts (`ar`, `es`, `fr`, `hi`) await native-speaker review.
  - No GitHub Actions CI workflow is configured yet; all checks run locally.
- **How to Resume Checklist**:
  1. Connect the Gemini Nano 4 capable Android phone and verify `adb devices -l` plus AICore / Gemini Nano 4 readiness.
  2. Register the phone's App Check debug token in Firebase Console (`Security -> App Check -> Apps -> Manage debug tokens`; never commit tokens to VCS).
  3. Build and install the signed release build (`com.mitechdlin.enprive`) and verify live Play Integrity App Check attestation.
  4. Run full physical-device acceptance checks: on-device Gemini Nano 4 review, consented cloud summary + expressive voice (once quota/billing is confirmed), DOCX/PDF/TXT/URL/share intake, Quick Settings Companion, two-way linking, TalkBack, Switch Access, 200% text scaling, reduced motion, and RTL.
  5. Finish and merge translation Stages 2 and 3 plus hardcoded-string cleanup, and fold in native-speaker edits before the **28 November 2026** feature freeze.
  6. Record the final #BuildHybridAI 2026 demo video on physical hardware and submit before **30 November 2026, 2:00 PM PT**.
- **Verification**:
  - `flutter analyze`: **0 issues** (verified on `fm/enprive-readme-pause`).
  - `README.md` relative file links: all verified present in the repository; zero em dashes in `README.md` and Iteration 58; zero secret-like patterns in diff.
- **Next Immediate Action & Recommended Model**:
  - Hold development paused until the owner confirms the Gemini Nano 4 phone is connected, then execute the **How to Resume** checklist. Recommended Model on resume: **Gemini 4 Argon / Claude Opus 5.5**.

---

## Iteration 59: D5.3-F Hardcoded-English UI Externalization & Paused Handoff (2026-11-23)

- **Branch / Commit State**: `fm/enprive-d53f-l10n-hardcoded` atop `origin/main` (`bb247b9`, after PR #30 Stage 1 merged); pushed as a **DRAFT PR** per captain's pause instruction until the Gemini Nano 4 phone is ready for testing. Model: **Gemini 4 Neon**.
- **Skills Used**: `flutter-setup-localization`, `dart-run-static-analysis`, `flutter-add-widget-test`.
- **What Was Built & Completed**:
  1. **Hardcoded User-Visible English Externalization (+181 ARB keys, 729 total in `lib/l10n/app_en.arb`)**:
     - Externalized hardcoded UI strings and wired `AppLocalizations` across:
       - `lib/main.dart` (Home Quick Settings Companion card)
       - `lib/screens/settings_screen.dart` (Appearance System/Light/Dark, Quick Settings & Usage Access section, dialogs, status badges, snackbars)
       - `lib/screens/companion_screen.dart` (header/AppBar, lock-screen guard, foreground detection prompts, manual app picker prompt, permission list & guided category chips, 6 explanation section headers, persistence card, snackbars, plus UI mapping of known native `ForegroundAppResolver` fallback reasons)
       - `lib/widgets/cloud_consent_sheet.dart` (localized UI mapping of `ReviewCoordinator` `deviceReason` notices without breaking unit-test return strings)
       - `lib/widgets/review/unsaved_review_exit_sheet.dart` (title, draft/modified descriptions, buttons)
       - `lib/screens/review_result_screen.dart` (policy update title, save/delete snackbars, modified draft banner, retry button, sample permissions header, source kind labels, extraction status labels, Advanced details rows)
       - Shared widgets (`lib/widgets/private_readiness_sheet.dart`, `lib/widgets/navigation/enprive_navigation_shell.dart`, `lib/widgets/enprive_provenance_chip.dart`, `lib/widgets/deni_animated_mascot.dart`, `lib/widgets/m3e/enprive_quote_card.dart`, `lib/widgets/m3e/enprive_collapsible_quote_box.dart`).
     - Replaced remaining UI em dashes with colons (`Deni: Enprive Companion`, `companionLookingAtSubtitle`, `companionSaveReceiptFailed`, `reviewModifiedDraftBody`), updated `test/quick_settings_companion_test.dart:721`, and applied the 3 requested English consistency fixes (`recognise` -> `recognize` in `learnDataCollectionIntro1`; `app ID` -> `App ID` in `associationStatusUnverifiedBody` and `associationStatusAmbiguousPeerBody`).
  2. **Stage 1 Locales Updated (`ar`, `es`, `fr`, `hi`)**:
     - Translated all 181 newly externalized keys across `lib/l10n/app_ar.arb`, `app_es.arb`, `app_fr.arb`, and `app_hi.arb` (729/729 keys complete in each; 0 em dashes; exact placeholders).
     - Regenerated `lib/l10n/app_localizations*.dart` (`flutter gen-l10n`) and updated `untranslated_messages.json` (7 remaining locales tracked).
  3. **Tests Extended (`test/l10n_completeness_test.dart`)**:
     - Added assertions verifying externalized Settings Appearance/Quick Settings strings in EN and Arabic RTL at 200% text scale, plus `CloudConsentSheet` localized `deviceReason` rendering in Arabic.
- **Verification Status** (emulator was not modified during this branch; restored to English, light theme, and font scale 1.0 after PR #30):
  - `python3 tool/l10n_status.py --locales ar,es,fr,hi --strict`: **729/729 keys**, 0 missing, 0 extra, 0 placeholder mismatches, 0 plural errors, 0 em dashes.
  - `flutter analyze`: **0 issues**.
  - Full `flutter test`: **392 / 392 passed**.
  - `flutter build apk --debug --target-platform android-arm64`: **succeeded**.
- **What Remains (Paused Until Nano 4 Phone Testing)**:
  1. **Finalize this branch (`fm/enprive-d53f-l10n-hardcoded`)**: Mark draft PR ready for review once resumed (or keep as separate PR before Stage 2). Note: dynamic domain-layer explanation prose inside `CompanionPolicyResolver.buildExplanation` (e.g. `whatAppDeclared`, `policyStatusHeadline`, `unknowns`, `suggestedQuestions`) remains English domain output and can be localized in a follow-up if needed.
  2. **Stage 2 / PR 2 (`de`, `it`, `pt`, `ru`)**:
     - Already drafted and self-reviewed for the original 548 keys on local WIP branch `fm/enprive-d53f-l10n-pr2` (`3a48be3`) and under `/Users/mi-tech/firstmate/data/enprive-d53f-l10n/{de,it,pt,ru}_{core,learn}.json`.
     - Translate the 181 externalized keys (listed in `/Users/mi-tech/firstmate/data/enprive-d53f-l10n/ext_keys_en.json`) into `de`, `it`, `pt`, `ru`, run quality gates (a)-(b), expand `_completedSecondaryLocales` in `test/l10n_completeness_test.dart`, run `flutter gen-l10n` + `tool/l10n_status.py --locales ar,de,es,fr,hi,it,pt,ru --strict --write-untranslated` + `flutter analyze` + `flutter test` + debug APK build, and run Russian (`ru`) emulator visual QA (then restore EN/light/1.0).
  3. **Stage 3 / PR 3 (`ja`, `ko`, `zh`)**:
     - Original 406-key drafts already saved under `/Users/mi-tech/firstmate/data/enprive-d53f-l10n/{ja,ko,zh}_{core,learn}.json`.
     - Merge those + translate the 181 externalized keys into `ja`, `ko`, `zh`, run quality gates (a)-(b), expand `_completedSecondaryLocales` to all 11 secondary locales (`untranslated_messages.json` becomes `{}`), verify `tool/l10n_status.py --strict`, `flutter analyze`, `flutter test`, debug APK build, and run Japanese (`ja`) emulator visual QA (then restore EN/light/1.0).
- **How to Resume**:
  ```bash
  git fetch origin main
  git checkout fm/enprive-d53f-l10n-hardcoded
  git rebase origin/main
  python3 tool/l10n_status.py --locales ar,es,fr,hi --strict
  flutter analyze && flutter test test/l10n_completeness_test.dart
  ```
  Then for Stage 2, branch `fm/enprive-d53f-l10n-pr2` from the updated base, extract the 548-key polished `app_{de,it,pt,ru}.arb` from commit `3a48be3` (`git show 3a48be3:lib/l10n/app_de.arb`, etc.), and add the 181 keys from `/Users/mi-tech/firstmate/data/enprive-d53f-l10n/ext_keys_en.json`.
- **Recommended Model for Resume**: **Gemini 4 Neon / Gemini 4 Argon**.


---

## Iteration 60: D5.3-F Stage 2 (PR 2) - de, it, pt, ru Translations (2026-11-25)

- **Branch / Commit State**: `fm/enprive-d53f-l10n-stage2` atop the head of PR #32 (`fm/enprive-d53f-l10n-hardcoded`, not yet merged); direct PR. Model: **Claude Sonnet 5.5**.
- **Skills Used**: `flutter-setup-localization`, `dart-run-static-analysis`, `flutter-add-widget-test`.
- **What Was Built**:
  1. `app_{de,it,pt,ru}.arb` now hold all 729 keys: the 548 keys drafted before the pause plus the 181 externalized keys, using `docs/l10n_glossary.md` terms (Quick Settings, Usage Access, Receipts, Cloud AI, on-device AI).
  2. `test/l10n_completeness_test.dart` now covers `ar, de, es, fr, hi, it, pt, ru`; `untranslated_messages.json` regenerated.
  3. Russian visual QA on `emulator-5554` (Settings, Home, Learn, lesson): shortened `themeModeSystem` ("Авто"), `depthBalanced` ("Баланс") and `learnPolicyFolderTitle` so no word breaks mid-word.
- **Verification**: `l10n_status.py --strict` clean for 8 locales, `flutter analyze` 0 issues, `flutter test` 392/392, arm64 debug build OK.
- **Not done**: consent sheet and Review result screenshots and 200% text in Russian; de/it/pt not visually checked.


---

## Iteration 61: D5.3-F Stage 3 (PR 3) - ja, ko, zh Translations (2026-11-25)

- **Branch / Commit State**: `fm/enprive-d53f-l10n-stage3` atop `origin/main` `d738f55` (PRs #32 and #33 merged); direct PR into `main`. Model: **Claude Sonnet 5.5**.
- **Skills Used**: `flutter-setup-localization`, `dart-run-static-analysis`, `flutter-add-widget-test`.
- **What Was Built**:
  1. `app_{ja,ko,zh}.arb` now hold all 729 keys: 142 existing, 406 pre-pause drafts and 181 externalized keys, following `docs/l10n_glossary.md`.
  2. `test/l10n_completeness_test.dart` now covers all 11 secondary locales; `untranslated_messages.json` regenerated (no untranslated keys remain).
  3. Japanese visual QA on `emulator-5554` (Settings, Home, Learn): no clipping or mid-word breaks; English, light theme and font scale 1.0 restored.
- **Verification**: `l10n_status.py --strict` clean for 11 locales, `flutter analyze` 0 issues, `flutter test` 392/392, arm64 debug build OK.
- **Not done**: consent sheet, Review result and lesson screenshots, 200% text in Japanese; ko and zh not visually checked.

---

## Iteration 62: Offline checker background-location recall + Arabic Home card check (2026-11-26)

- **Branch / Commit State**: `fm/enprive-fix-recall-l10n` atop `main` `c383a3c`; direct PR into `main`. Model: **Claude Sonnet 5.5**.
- **Source**: physical-device QA report (Realme RMX5303), bugs 1 and 2.
- **Bug 1 root cause**: in `DeterministicClauseScanner`, "even when the app is not in use" failed `_backgroundLocationWord`, and the "not ... in use" phrase tripped `_verbNegationPattern` so the clause was treated as a denial. Fix: widened the background pattern and blank app-state qualifiers before negation checks (explicit denials such as "do not collect your location when the app is not in use" stay silent). Evidence validation untouched. The advertising-ID sentence is already reported on current main (as "Uses or shares advertising identifiers", category Third-Party Sharing); regression test `Case 5b` uses the exact pasted text.
- **Bug 2**: not reproducible on main. `homeQuickSettingsTitle/Subtitle` were externalized and translated (ar, es, fr, hi) in `6b1c239`, which postdates the device build `79fd2e0`. `l10n_status.py --strict` is clean for all 11 locales (729/729), so no other locale has the miss.
- **Verification**: `flutter analyze` 0 issues, `flutter test` 394/394, `l10n_status.py --strict` clean, arm64 debug build (see PR).

## Iteration 63: Illustrated blog visuals for Medium publishing (2026/11/28)

* **Branch**: `fm/enprive-blog-illustrated` atop `main` `eb56794`; direct PR into `main`. Model: **Gemini 4 Neon**.
* **What Was Built**: Added 19 Calm Evidence PNG illustrations and framed sample app showcases (1600x900, each under 330 KB) under `docs/images/blog/` for the five Medium blog posts, using new SVG diagrams plus existing repo screenshots and the unchanged Deni mascot asset.
* **Verification**: Visually inspected all 19 PNG outputs, verified every image is under 400 KB, confirmed all raw GitHub URLs match `docs/images/blog/`, and confirmed zero dashes across the five updated blog drafts.

---

## Iteration 63: Cloud check timeout and server error no longer end silently (2026-11-27)

- **Branch / Commit State**: `fm/enprive-cloud-timeout-ux` atop `main` `eb56794`; direct PR into `main`. Model: **Claude Sonnet 5.5**.
- **Source**: `enprive-cloud-night` report: seven native `TIMED_OUT` outcomes and one `ServerException`; the app returned home each time with no result and no message.
- **Root cause**: native `TIMED_OUT` reaches Dart as `HybridOperationCancelledException(isTimeout: true)`. `ReviewCoordinator.runPolicyReview` let it propagate, and every caller treats that exception as a cancel (reset the UI, at most a snackbar), so no result screen opened. A `ServerException` did produce a fallback receipt, but it was labelled `failedModelInference` with developer wording.
- **Fix**: after consented cloud inference, a timeout (user cancel still rethrows) and any server, overload or high-demand failure now return the deterministic on-device receipt with `cloudUnavailableLocalFallback` and `OFFLINE_DETERMINISTIC` (no cloud badge, one request only, no silent retry). The result screen notice now says "The cloud check could not finish", states that this is the on-device result and that nothing is saved until Save, and has a "Try the cloud check again" button that reopens the consent sheet and produces an unsaved draft. Three ARB keys (`cloudFallbackBannerTitle`, `cloudFallbackBannerBody`, new `cloudFallbackRetryAction`) translated for all 11 secondary locales; the fallback summary text was made plain language.
- **Verification**: new `test/cloud_check_failure_ux_test.dart` (timeout, server exception, cancel, success, retry with and without consent, nothing auto-saved); existing coordinator and widget tests updated for the new timeout behaviour. `flutter analyze` 0 issues, `flutter test` 402/402, `l10n_status.py --strict` clean, Gradle `:app:testDebugUnitTest` OK, arm64 debug build OK.
- **Emulator**: on `emulator-5554` with wifi and data off, a consented cloud check failed natively (`UnknownException`; offline gave no native timeout, which is covered by tests). First run showed the old developer wording and no notice, so `UnknownException` and `UnknownHost` were added to the cloud-could-not-finish matcher. After the fix the result screen showed the on-device result, the "The cloud check could not finish" notice and "Try the cloud check again", which reopened the consent sheet. Closing the screen offered Save or Discard, so nothing was saved. Screenshots in `data/enprive-cloud-timeout-ux/`.

---

## Iteration 64: Soft Paper-White Light Theme & Material 3 Bottom Navigation Bar Polish (2026-11-29)

- **Date**: 2026-11-29
- **Branch / Commits**: `fm/enprive-paper-white` (rebased onto `main` `7176899`)
- **Models Used**: Gemini 4 Neon
- **Skills & References Used**: `material-3`, `android-design`, `flutter-apply-architecture-best-practices`, `flutter-add-widget-test`, `dart-run-static-analysis`
- **What Was Built / Changed**:
  - **Soft Paper-White Light Theme (light mode only; dark mode unchanged)**:
    - Updated standard light-mode surface tokens in `lib/core/theme/enprive_m3e_theme.dart` and `lib/core/theme/enprive_colors.dart` (mirrored via `lib/core/theme/enprive_theme.dart` and `EnpriveSurfaceTokens`):
      - Page/scaffold `surface` (`EnpriveColors.paper`): `#FBFBF8` (soft eye-care paper white with low glare).
      - Card/container surfaces (`surfaceContainerLowest`, `surfaceContainerLow`, `surfaceContainer`, `surfaceBright`): `#FFFFFF`.
      - Deeper container & navigation surface (`surfaceContainerHigh`, `surfaceStrong`, `quoteSurface`): `#F2F1EC`.
      - Neutral highest container (`surfaceContainerHighest`): `#EAE8E1`; `surfaceDim`: `#E4E2DC`.
      - Soft card outline (`outlineVariant`, `lightHairline`): `#E2E0D8`.
    - Added a crisp 1px `outlineVariant` outline on white cards in light mode (dark mode untouched) across `EnpriveTheme.cardTheme`, `EnpriveMaterialCardSurface`, `EnpriveReviewHeroCard`, `EnpriveLinkedAppSection`, `LearnLessonScreen` (header, quick check, nav tiles, and `#F2F1EC` pinned Listen bar), and all 9 Learn diagram outer cards (`lib/widgets/learn/diagrams/*.dart`).
    - Kept all teal brand colours, Deni mascot, hero gradient card, category colours, text inks, and dark-mode surfaces unchanged.
  - **Material 3 Bottom Navigation Bar Polish (`lib/core/theme/enprive_m3e_theme.dart`, `lib/core/theme/enprive_theme.dart`, `lib/widgets/navigation/enprive_navigation_shell.dart`)**:
    - **(a) Filled vs. Outlined Icons**: Selected destinations render filled Material icons (`Icons.shield`, `Icons.receipt_long`, `Icons.auto_stories`) while unselected destinations stay outlined (`Icons.shield_outlined`, `Icons.receipt_long_outlined`, `Icons.auto_stories_outlined`) across both `M3ENavigationBar` and `M3ENavigationRail`.
    - **(b) Distinct Surface Tone**: Light-mode `M3ENavigationBar` uses `surfaceContainerHigh` (`#F2F1EC`), one clear tonal step deeper than `#FBFBF8`, while dark mode retains `surfaceContainer` (`#221F1C`).
    - **(c) Selected Label Accent & Weight**: Introduced `EnpriveM3ENavigationBarTheme` (`activeLabelWeight: FontWeight.w600`, `inactiveLabelWeight: FontWeight.w500`, `activeLabelColor: scheme.primary`) and mirrored it in framework `NavigationBarThemeData`.
  - **Tests & Goldens**:
    - Updated `test/theme_and_deni_lod_test.dart`, `test/m3e_custom_cards_test.dart`, `test/d5_navigation_shell_test.dart`, and the 18 light-mode Deni golden PNGs (`test/goldens/deni_*_light*.png`) for the new light surface tokens, card outlines, and NavigationBar specs.
  - **WCAG 2.1 Contrast Verification (all pairs pass AA; most exceed AAA)**:
    - `onSurface` (`#1E1B18`) on `#FBFBF8`: **16.53:1** | on `#FFFFFF`: **17.14:1** | on `#EAE8E1`: **13.98:1**
    - `onSurfaceVariant` (`#4C463E`) on `#FBFBF8`: **8.99:1** | on `#FFFFFF`: **9.32:1** | on `#F2F1EC` (inactive nav): **8.24:1**
    - `primary` (`#006A60`) on `#FBFBF8`: **6.27:1** | on `#FFFFFF`: **6.50:1** | on `#F2F1EC` (active nav label): **5.75:1**
    - `onSecondaryContainer` (`#364B47`) on `secondaryContainer` (`#D0E7E2`, active nav icon): **7.19:1**
    - `onPrimary` (`#FFFFFF`) on `primary` (`#006A60`): **6.50:1** | `error` (`#BA1A1A`) on `#FFFFFF`: **6.46:1** | `outline` (`#7E766D`) on `#FBFBF8`: **4.31:1**
    - Dark mode active nav label `primary` (`#75D7C8`) on `#221F1C`: **9.61:1** (unchanged dark surfaces: `onSurface` `#E8E1DC` on `#151310` = **14.34:1**).
- **Challenges & Root-Cause Fixes**:
  - *Challenge 1*: First emulator inspection revealed a double concentric border around `EnpriveMaterialCardSurface` cards (Check's Quick Settings Companion card and Settings preference tiles) because both `AnimatedContainer` and its inner `M3ECard` painted a 1px border.
    - *Fix*: Removed `border:` from the inner `M3ECard` so `AnimatedContainer` owns the single crisp 1px `outlineVariant` outline.
  - *Challenge 2*: `Icons.menu_book_outlined` and `Icons.menu_book` looked nearly identical in the bottom bar, and Learn diagram outer cards (`surfaceContainerLow` = `#FFFFFF`) blended into `#FBFBF8` without an outline.
    - *Fix*: Switched Learn's icon pair to `Icons.auto_stories_outlined` / `Icons.auto_stories` (clear hollow-vs-filled distinction) and added light-mode `outlineVariant` borders to the 9 Learn diagram wrappers plus `#F2F1EC` surface tone to the pinned Listen bar.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **393/393 tests passed**.
  - `flutter build apk --debug --target-platform android-arm64`: **Success**.
  - Emulator `emulator-5556` (`Pixel_9_Design`, dedicated port 5556, killed cleanly after capture; `emulator-5554` untouched): Captured and visually inspected all 7 before/after pairs in `/Users/mi-tech/firstmate/data/enprive-paper-white/shots/` (`Check` light & dark, `Receipts`, `Learn` list & Lesson 1, `Settings`, and `Result` screen), with zero visual defects.
- **Next Immediate Action**: Push `fm/enprive-paper-white` and open ready-for-review PR against `main`.
- **Recommended Model for Next Turn**: Gemini 4 Argon

---

## Iteration 66: Optional "Watch this lesson" Video Card on Learn Lessons (2026-11-29)

- **Date**: 2026-11-29
- **Branch / Commits**: `fm/enprive-lesson-video` (based on `main` `238a59f`)
- **Models Used**: Claude Sonnet 5.5, Claude Opus 5.5
- **Skills & References Used**: `material-3`, `flutter-add-widget-test`, `dart-run-static-analysis`
- **What Was Built / Changed**:
  - **Data model (`lib/domain/learn/learn_lesson.dart`)**: new `LearnLessonVideo` (`url`, bundled `previewAsset`, `seconds`) and an optional `LearnLesson.video`. The `learnLessonVideos` map attaches L1 to `privacy_policy`, L2 to `android_permissions`, L3 to `third_parties`, L4 to `evidence` (verified against the lesson topics and `enprive-video-kit/report.md`). L1 uses its published link `https://youtu.be/IRBUYB0n4-w`; L2 to L4 stay `null`, so their cards stay hidden until those links are set.
  - **Video card (`lib/widgets/learn/learn_video_card.dart`)**: bundled 16:9 preview, title "Watch this lesson (N seconds)", the note "Opens YouTube. Nothing is loaded until you tap.", and a tonal "Watch on YouTube" button. It sits right after the lesson intro. Tapping opens the link in the YouTube app or browser through `url_launcher` (`LaunchMode.externalApplication`). If nothing can open it, or the launcher throws, a SnackBar says so.
  - **Accessibility**: the card is one merged semantics button (label is title plus note) so TalkBack announces it once; the inner button is excluded from semantics and focus; the tap target is at least 48dp; text wraps at 200%; layout tested in all 12 locales (including Arabic RTL) in dark mode.
  - **Assets**: four optimized 800px JPEG previews in `assets/images/learn_video/` (about 50 KB each, limit 150 KB), registered in `pubspec.yaml`.
  - **Dependency and Android**: added `url_launcher` (it was not a dependency before) plus the minimum `<queries>` entry (`VIEW` on `https`) so Android 11+ package visibility lets it check for a handler.
  - **Localization**: four new keys (`learnVideoTitle` with a seconds plural, `learnVideoNote`, `learnVideoButton`, `learnVideoOpenFailed`) translated in all 12 ARBs per `docs/l10n_glossary.md`; `tool/l10n_status.py --strict` is clean and there are no em dashes.
- **Key Decision: link out, no embedded player.** An in-app YouTube player (webview or `youtube_player_*`) would load Google and tracker scripts inside a privacy app, fail offline, and add a heavy dependency and permissions surface. A bundled preview plus an explicit tap keeps Learn fully offline and makes the network request the reader's visible choice, handled by their own YouTube app or browser. Cost: leaving the app to watch.
- **Tests**: `test/learn_video_card_test.dart` covers hidden when `null`/empty, shown when set, the real L1 link shipped and opened from the lesson screen, launcher called once with the URL (mock opener, nothing before the tap), failure and exception messages, merged semantics label and 48dp target, 12-locale 200% dark layout, the lesson screen with and without a video, and asset size and mapping guardrails.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **432/432 tests passed** (after merging `origin/main`).
  - `flutter build apk --debug --target-platform android-arm64`: **Success**.
  - Emulator check: not repeated after the worker relaunch because no emulator was running (none was started to limit machine load); layout covered by the 12-locale 200% dark widget tests.
  - Gradle unit tests: not run, no Kotlin or Gradle source changed (manifest `<queries>` only).
- **Next Immediate Action**: Firstmate sends the L2 to L4 YouTube links; set them in `learnLessonVideos`.
- **Recommended Model for Next Turn**: Claude Sonnet 5.5

---

## Iteration 67: "Something changed" permission alerts for saved apps (2026-11-29)

- **Date**: 2026-11-29
- **Branch / Commits**: `fm/enprive-change-alerts` (`20883d6`, `a8841a6`, plus the docs commit on top), merged with `main` `90491cd` (PRs 41 and 42)
- **Models Used**: Gemini 4 Neon (native monitor, detector, UI), Claude Opus 5.5 (verification, README, journal, PR)
- **Skills & References Used**: `flutter-setup-localization`, `dart-add-unit-test`, `flutter-add-widget-test`, `dart-run-static-analysis`, `material-3`, `android-design`; binding design from the features audit (`enprive-features-audit/report.md`)
- **What Was Built / Changed**:
  - **Baseline on save**: saving a receipt for an installed app stores its permission snapshot (requested and granted sensitive permissions, version code and name) in the local sqflite database (schema v2, `lib/services/storage/receipt_repository.dart`).
  - **Native on-device monitor** (`android/.../WatchedAppsMonitor.kt`): a periodic `JobService` (about every 24 hours, no network required), a check when the app resumes, and a runtime `PACKAGE_REPLACED` receiver. It diffs only the 26 sensitive permissions in `AppPackageInspector.SENSITIVE_PERMISSION_SPECS` and posts a plain-words local notification. No WorkManager or other new plugins, no network, no accounts.
  - **Dart side**: `lib/domain/permissions/watched_app_change_detector.dart` (diff logic), `lib/widgets/permissions/what_changed_sheet.dart` (before and now, one line per permission, "Review this app" and "Mark as seen"), `permission_change_banner.dart` on Receipts, a receipt card badge, and a Settings switch "Watch my checked apps for changes" (on only after the first saved receipt).
  - **Notification permission**: Android 13+ permission is asked after the first receipt save through a short opt-in dialog, never on first launch.
  - **Copy**: all new strings in `app_en.arb` with AI-translated drafts in the 11 other locales; l10n regenerated.
  - **README**: new "Something changed? Enprive tells you." entry with `docs/images/enprive-change-alerts.webp`.
- **Challenges & Fixes**:
  - *Challenge*: the gradle `--tests` filter failed on plugin modules (`:sqflite_android` has no matching tests).
    - *Fix*: run the Kotlin diff tests as `:app:testDebugUnitTest --tests '*WatchedAppsDiffEngineTest*'`.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **443/443 tests passed** (after merging `origin/main`) (includes `test/watched_app_change_alerts_test.dart`: added, removed, unchanged, version-only diffs and Mark as seen baseline update).
  - `:app:testDebugUnitTest` (`WatchedAppsDiffEngineTest`): **passed**.
  - `python3 tool/l10n_status.py --strict`: **exit 0**, all 12 locales 745/745.
  - No debug trigger exists in the app code (no `BuildConfig.DEBUG` or `kDebugMode` paths added).
  - Emulator: the earlier session captured save, CalmMath v1 result and the opt-in dialog in `/Users/mi-tech/firstmate/data/enprive-change-alerts/shots/`. The v1 to v2 notification and What changed screen were **not** captured on an emulator in this iteration (no emulator was running at relaunch, and starting one was out of scope for the final pass).
- **Next Immediate Action**: Capture the v1 to v2 test APK notification and What changed screen on an emulator after merge.
- **Recommended Model for Next Turn**: Claude Opus 5.5

---

## Iteration 68: Published L2 to L4 lesson video links (2026-11-29)

- **Date**: 2026-11-29
- **Branch / Commits**: `fm/enprive-video-links` (based on `main` `8b92d2b`)
- **Models Used**: Claude Opus 5.5
- **Skills & References Used**: `flutter-add-widget-test`, `dart-run-static-analysis`
- **What Was Built / Changed**:
  - **Data (`lib/domain/learn/learn_lesson.dart`)**: set `url` in `learnLessonVideos` for L2 `android_permissions` (`https://www.youtube.com/watch?v=M_fX4B4PPks`), L3 `third_parties` (`https://youtu.be/yl2288TkOLE`) and L4 `evidence` (`https://www.youtube.com/watch?v=bisugChbCbM`), matched by lesson topic. The card passes the URL through `Uri.parse`, so both link styles work and the owner's links are kept as sent.
  - **Assets**: the L2 to L4 previews were already bundled in Iteration 66 (49 to 54 KB each, under 150 KB), so no asset change.
  - **Tests (`test/learn_video_card_test.dart`)**: the data test now checks the shipped link for all four lessons, and the lesson screen tap test runs for each lesson and asserts the opened URL.
- **Verification**:
  - `flutter analyze`: **0 issues found**.
  - `flutter test`: **446/446 tests passed**.
  - Emulator: not run (data-only change, covered by widget tests).
- **Next Immediate Action**: None for lesson videos; all four cards now show.
- **Recommended Model for Next Turn**: Claude Sonnet 5.5

---

## Iteration 69: Learn Lessons 9 to 11 (Children's Accounts, Location/Mic/Camera, Asking an App Maker) (2026-11-29)

- **Date**: 2026-11-29
- **Branch / Commits**: `fm/enprive-learn-more` (based on `main` `bed2f83`)
- **Models Used**: Gemini 4 Neon
- **Skills & References Used**: `material-3`, `mobile-app-ui-design`, `flutter-build-responsive-layout`, `flutter-setup-localization`, `flutter-add-widget-test`, `dart-run-static-analysis`, `svg-mascot-animator`
- **What Was Built / Changed**:
  - **Three New Illustrated Offline Lessons (`lib/domain/learn/learn_lesson.dart`)**:
    - **Lesson 9 (`childrens_privacy`, `policies`)**: *Children's Accounts and Privacy Protections* covering four global family questions (age and parent permission, private by default, minimal data and clear deletion, separate child and adult profiles) framed strictly as an informational guide rather than legal advice or compliance certification.
    - **Lesson 10 (`sensors_and_location`, `permissions`)**: *Location, Camera, and Microphone* covering approximate vs. precise location, "Only while using" vs. "All the time", Android's green active-sensor dot, photo location details, Privacy Dashboard review, and the calibrated limit that a granted permission shows capability rather than proof of recording or upload.
    - **Lesson 11 (`asking_app_maker`, `evidence`)**: *Asking an App Maker a Question* covering starting from an exact policy quote or phone permission, asking specific questions, leaving out a child's private details, reviewing and sending the note yourself (never sent automatically by Enprive), and re-checking when policies change.
    - Left `learnLessonVideos` untouched; Lessons 9 to 11 have `video: null` and render no video card.
  - **Three Stack-Free Flutter Vector Diagrams (`lib/widgets/learn/diagrams/`)**:
    - `childrens_privacy_diagram.dart`: Adaptive 2x2 / single-column 4-pillar tonal grid with compact circular badges (`heightFactor: 1`), distinct icons + tints, and a dashed global disclaimer footer beside `DeniAnimatedMascot(pose: DeniPose.raiseHand, holdStill: true)`.
    - `sensors_location_diagram.dart`: Adaptive 3-column / stacked sensor matrix for Location, Microphone, and Camera pairing tighter defaults (`checkCircle2`) with watch-for cues (`eye`), plus a dashed capability-is-not-proof footer beside `DeniAnimatedMascot(pose: DeniPose.pointing, holdStill: true)`.
    - `ask_app_maker_diagram.dart`: Start-aligned vertical 3-step icon rail with auto-stretching arrow connectors (`_VerticalArrowConnectorPainter`, mirrored automatically in Arabic RTL), dashed amber "Leave out private child details" card, and reserved footer beside `DeniAnimatedMascot(pose: DeniPose.carryReceipt, holdStill: true)`.
  - **12-Locale Localization (`lib/l10n/app_*.arb`, regenerated `lib/l10n/app_localizations*.dart`)**:
    - Added 76 plain-language keys across all 12 locales following `docs/l10n_glossary.md` with zero em dashes (`\u2014`), regenerated via `flutter gen-l10n`, and verified with `python3 tool/l10n_status.py --strict` (865/865 across all 11 secondary locales).
  - **Tests (`test/learn_lessons_test.dart`, `test/learn_diagrams_batch3_test.dart`, `test/l10n_completeness_test.dart`)**:
    - Extended `test/learn_lessons_test.dart` to verify all 11 lessons (registry order, spoken text budget, zero em dashes, no videos on L9 to L11, full-screen route push, TalkBack semantics, offline TTS Listen/Stop, quick checks, Check bridge, dark mode + 200% text scale + Arabic RTL, and filter chips across all categories).
    - Added `test/learn_diagrams_batch3_test.dart` verifying zero overflow, bounds containment, pairwise non-overlap of every `Text` and mascot rect, `didExceedMaxLines == false`, compact badge heights, vertical rail alignment, and Arabic RTL mirroring across the 9-condition matrix.
    - Extended `test/l10n_completeness_test.dart` to validate all 11 lessons across every secondary locale.
- **Challenges & Root-Cause Fixes**:
  - None; applying the Stack-free flex + `heightFactor: 1` badge patterns from Iteration 12 kept all 27 new geometric diagram tests and live emulator checks clean on the first run.
- **Verification**:
  - `python3 tool/l10n_status.py --strict`: **865/865 keys across all 11 secondary locales, 0 errors, 0 em dashes**.
  - `flutter analyze --no-pub`: **0 issues found**.
  - `flutter test --no-pub`: **479/479 tests passed**.
  - `flutter build apk --debug --target-platform android-arm64`: **Success**.
  - Emulator `emulator-5554` (`Pixel_9`, API 36, booted cleanly with `-no-snapshot-save` and shut down after verification): Installed `com.mitechdlin.enprive` in-place, captured and visually inspected Learn home + Lessons 9, 10, and 11 in English light mode and Arabic RTL (18 PNGs saved under `/Users/mi-tech/firstmate/data/enprive-learn-more/shots/`); verified zero overflow, clean diagrams, clean RTL rail mirroring, and zero Flutter logcat errors.
- **Next Immediate Action**: Push `fm/enprive-learn-more` and open a ready-for-review PR against `main`.
- **Recommended Model for Next Turn**: Gemini 4 Argon

---

## Upcoming Iterations Queue (From Docs & Architecture Review)

1. **D5.3 Core Flow Streamlining (D5.3-B+) & D5.4 Offline Learn MVP**
   - **Assigned Model**: **Gemini 4 Argon / Claude Opus 5.5**
   - **Scope**: Redesign `InstalledAppPickerSheet`, add `AppPolicyAssociationEvaluator` + Play Store/App Settings native intents, consolidate into `UnifiedPolicyIntakeSheet`, complete two-way App↔Policy links, localize Companion/Settings strings across 12 ARBs, then build the offline Learn MVP (`8–12` micro-lessons + `4–6` interactive scenarios + local progress).
2. **Pre-Release Sign-Off & Phase B Production Signing / Play Integrity**
   - **Assigned Model**: **Gemini 4 Argon / Claude Opus 5.5**
   - **Scope**: Complete physical `RMX5303` walkthrough, standalone `dev.enprive.qa.permissionprobe` runtime dialog E2E, interactive keyguard PIN check, and signed release + Play Integrity App Check verification.
