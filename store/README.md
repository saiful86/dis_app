# Play Store listing pack — DIS (`bd.gov.dis.dis_mobile`)

Draft assets generated from the app's existing brand art. Regenerate with:

```bash
python store/make_store_assets.py
```

| File | Play slot | Spec |
|---|---|---|
| `play_icon_512.png` | App icon | 512×512, 32-bit PNG, ≤1 MB, no transparency |
| `feature_graphic_1024x500.png` | Feature graphic | 1024×500, 24-bit PNG/JPEG, **no alpha channel** |

Both are drafts built by upscaling the 432 px adaptive-icon foreground — the largest
DIS mark in this repo. Fine strokes in the circular lettering are slightly soft at 512 px.
Ask DSS for the original vector (AI / EPS / SVG / CDR) of the departmental logo and
re-export; that is a 10-minute fix and gives a crisp icon.

## Still to produce

- **Phone screenshots** — 2 required, 8 max. 1080×1920 recommended; each side 320–3840 px,
  long side ≤ 2× short side. Suggested order, all in Bengali UI:
  1. Home / dashboard  2. PWD registration form (a filled section)
  3. Disability ID card  4. Verification & recommendation flow
  5. Approved records list  6. Office contacts
  Add a one-line Bengali caption band at the top of each; leave the status bar clean.
- **Tablet screenshots** (optional) — 7″ and 10″. Without them the listing shows a
  "not designed for tablets" note on large screens.
- **Privacy policy URL** — mandatory. Must be hosted on a `dis.gov.bd` / `dss.gov.bd` domain.
- **Promo video** (optional) — YouTube URL, 30–120 s.

## Listing copy

Title, short description and full description in Bengali and English:
see [`listing_copy.md`](listing_copy.md). Two placeholders (support email, website) are
left to fill in.

Set **bn-BD as the default listing language** with English as a secondary translation —
the UI is Bengali-first.

## Pre-submission blockers found in the code

1. **Cleartext HTTP to a bare IP.** The base URL is declared twice —
   `lib/data/network/api_service.dart:35` and `lib/app/constants/app_theme.dart:8` —
   both pointing at `http://43.229.15.162/api`, and `AndroidManifest.xml` sets
   `android:usesCleartextTraffic="true"`. The app sends NID, photographs and disability
   (health) data over an unencrypted connection. Play's User Data policy requires secure
   transmission of personal and sensitive data — this is a likely rejection and a real
   security exposure regardless of the review outcome. Move the API behind HTTPS on a
   named domain and drop the cleartext flag before uploading.
2. **iOS app icon is still the default Flutter logo**
   (`ios/Runner/Assets.xcassets/AppIcon.appiconset/`). Harmless for Play, blocking for
   the App Store later.
3. **`WRITE_EXTERNAL_STORAGE` / `READ_EXTERNAL_STORAGE`** are declared but are no-ops at
   `targetSdk 36`. Removing them avoids a permissions questionnaire in the console.
4. **Government app identity.** Play requires official government apps to be published
   from the government entity's own developer account, and the listing must not imply an
   affiliation the account cannot prove. Publish from the DSS/a2i account, not a personal one.
5. **Data safety form** — declare: name, NID/government ID, photo, phone number, precise
   record data, and *health information* (disability type/degree). Answer honestly that
   data is transmitted (and, once fixed, encrypted) and describe the deletion request route.
6. **Content rating** questionnaire and **target audience** (adults, 18+) must be completed.
7. **App access** — supply working demo credentials in the console. The entire app sits
   behind an OTP login; reviewers reject builds they cannot sign into.
8. Ship an **`.aab`**, not an APK: `flutter build appbundle --release`. `versionCode` is
   pinned in `android/app/build.gradle` (currently `112` / `1.12`) and overrides
   `pubspec.yaml`'s `1.0.0+1` — bump it there for each upload.
