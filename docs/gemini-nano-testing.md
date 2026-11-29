# Testing Enprive on a Gemini Nano Phone

**Current hardware status:** Gemini Nano 4 has **not yet been demonstrated on physical hardware by this project**. All automated tests and emulator runs so far have been completed without AICore hardware. This runbook explains how to run the first real-phone verification and confirm either that on-device inference works or exactly why it did not.

---

## 1. Which phones qualify

Enprive uses Firebase AI Logic (`firebase-ai:18.2.0` + `firebase-ai-ondevice:16.0.0-beta08`) on top of Android AICore and the ML Kit GenAI Prompt API. Enprive checks `OnDeviceModelOption.PREVIEW` (Gemini Nano 4 preview) first and falls back to `OnDeviceModelOption.STABLE` (Gemini Nano 4/3/2 stable) automatically.

- **Gemini Nano 4 phones (preferred):**
  - Google: Pixel 10, Pixel 10 Pro, Pixel 10 Pro XL, Pixel 10 Pro Fold, Pixel 11 family
  - Samsung: Galaxy S25, S25+, S25 Edge, S25 Ultra, Galaxy S26 family, Galaxy Z Flip7/8, Galaxy Z Fold7/8
  - OnePlus: OnePlus 13, 13s, 15, 15R
  - OPPO: Find X8, Find X8 Pro, Find X9/X10 families, Find N5, Find N6
  - Honor: Magic 7, Magic 7 Pro, Magic 8 Pro, Magic V5, Magic V6
  - iQOO: iQOO 13, iQOO 15
  - realme: realme GT 7 Pro, realme GT 8 Pro
  - Other listed Nano 4 devices: Motorola Edge 70 Pro / Razr 60 Ultra, vivo X200 / X300 / X500, Xiaomi 15T Pro / 17T Pro
- **Gemini Nano 3 phones (supported via `STABLE` channel):**
  - Google Pixel 9, Pixel 9 Pro, Pixel 9 Pro XL, Pixel 9 Pro Fold, OPPO Reno 14/15/16 Pro, realme GT 7T
- **Not supported (no AICore on-device model):**
  - Samsung Galaxy S21 to S24, Realme RMX5303, most older Android phones, and Android emulators (such as `emulator-5554`). On these devices Enprive stays offline using the deterministic clause scanner, or asks for per-check cloud consent.

See the live [ML Kit GenAI device list](https://developers.google.com/ml-kit/genai#prompt-device) for updates.

---

## 2. Prepare the phone

1. **Lock the bootloader.** Many AICore builds refuse to run on devices with an unlocked bootloader (error `606-FEATURE_NOT_FOUND`).
2. **Update system services.** Open Google Play Store and update both **Android AICore** (Google AICore) and **Google Play services**.
3. **Check language, region, and storage.**
   - Google has validated **English** and **Korean** for on-device prompt inference. Availability can also vary by country/region, RAM, and OS build.
   - Leave at least **3 to 5 GB of free storage** so AICore can store the shared base model.
4. **Connect to Wi-Fi and let AICore sync.**
   - On a freshly reset or newly updated phone, AICore can take a few minutes to a few hours to download its latest server configuration. Restarting the phone once after updating AICore often speeds this up.
5. **Keep Enprive in the foreground during checks.** AICore blocks background inference (`BACKGROUND_USE_BLOCKED`).

---

## 3. Build, install, and watch Logcat

From the repository root:

```bash
# 1. Build the arm64 debug APK
flutter build apk --debug --target-platform android-arm64

# 2. Confirm your phone is connected
adb devices

# 3. Install the debug APK on the phone
adb -s <DEVICE_SERIAL> install -r build/app/outputs/flutter-apk/app-debug.apk

# 4. Clear old logs and stream Enprive's sanitized hybrid AI and App Check tags
adb -s <DEVICE_SERIAL> logcat -c
adb -s <DEVICE_SERIAL> logcat -v time 'EnpriveNano:I' 'EnpriveHybridAi:I' 'DebugAppCheckProvider:D' '*:S'
```

None of these tags ever log privacy policy text or user content.

### What to look for in Logcat (`EnpriveNano`)

- **Model ready:**
  `capability state=AVAILABLE option=PREVIEW model=nano-v4-full api=...` (or `option=STABLE model=nano-v3`)
- **Model downloading:**
  `download started option=... bytes=...`
  `download progress option=... percent=40% bytes=...`
  `download completed option=... model=...`
- **On-device check succeeded:**
  `analyseText start mode=ONLY_ON_DEVICE task=summarise_concerns option=...`
  `analyseText complete task=summarise_concerns inferenceSource=ON_DEVICE option=... durationMs=...`
- **Common setup errors:**
  - `601-BINDING_FAILURE`: Update Android AICore in Play Store, then reinstall Enprive.
  - `606-FEATURE_NOT_FOUND`: Bootloader is unlocked, or AICore has not finished syncing its configuration yet (wait on Wi-Fi and reboot once).
  - `MODEL_DOWNLOADABLE` / `MODEL_DOWNLOADING`: Open **Settings** and tap **Check readiness** on Wi-Fi, then wait for 100%.
  - `AICORE_BUSY` / `AICORE_QUOTA_EXCEEDED`: Wait briefly and retry once; AICore enforces per-app rate and battery quotas.

---

## 4. What the Settings "On-device AI" row should show

Open **Settings** (gear icon in the top bar) and look at the **On-device AI** row inside the top card:

| Phone state | Expected Settings row text |
| --- | --- |
| While probing | `Checking...` |
| Supported, not downloaded yet | `Ready to download on Wi-Fi, using the offline scanner for now` |
| Downloading (tap **Check readiness**) | `Downloading the on-device model, 40%` (with progress bar) |
| Model ready | `Ready on this phone` |
| Unsupported phone or emulator | `Not supported on this phone, using the offline scanner` |
| AICore check threw an error | `Could not check right now, using the offline scanner` |

---

## 5. Register the debug App Check token (only needed for optional cloud checks)

On-device Gemini Nano checks do **not** call the cloud and do **not** require App Check. If you also want to test consented cloud fallback on the debug build:

1. Launch the debug app once and read the generated token from Logcat:
   ```bash
   adb -s <DEVICE_SERIAL> logcat -d -s DebugAppCheckProvider
   ```
   Look for:
   `Enter this debug secret into the allow list in the Firebase Console for your project: <UUID>`
2. Open the Firebase Console -> **Security > App Check > Apps** -> find `com.mitechdlin.enprive` -> click the menu -> **Manage debug tokens** -> add the UUID.
3. Never commit debug tokens to the repository.

---

## 6. Pass / fail checklist

Use a short policy (under 220 words / 1400 characters), such as the example policy in `README.md`, via **Paste terms or URL**:

- [ ] **On-device result produced:** With Wi-Fi/data on or off, tapping check completes without opening the Cloud Consent sheet and shows verified verbatim quotes.
- [ ] **Honest UI label:** The provenance chip at the top of the result screen says **On this phone**, and `EnpriveNano` logs `inferenceSource=ON_DEVICE`.
- [ ] **Zero network requests during that check:** Enable **Airplane Mode** after the model reaches `Ready on this phone`, run the same concise policy check again, and confirm it still completes with **On this phone** and zero network errors.
- [ ] **Honest fallback when model is unavailable or removed:** Clear Android AICore storage (or test on an unsupported phone/emulator). Confirm Settings updates honestly (not `Ready on this phone`), no cloud call is made without consent, and choosing **Review on this phone** produces a deterministic offline scan labeled **Offline scan**.
