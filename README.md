# Traya Hair Test — Flutter Mobile App (First UI Complete)

The first complete frontend UI for the **Traya Hair Test** mobile application has been built in Flutter and is ready for review and backend integration.

## Status
- **First UI Complete**: All 16 mobile screens, interactive controls, custom illustrations, and end-to-end navigation are implemented.
- **Verified**: `flutter analyze` passes with 0 errors, `flutter test` passes, and a release Android APK (`Traya`) builds cleanly.

## Implemented Screens & Flow
1. **Traya Home** (`lib/screens/screen_01_home.dart`) — Hero banner, stats (`20L+`, `93%`, `4.5`), success stories, root causes, research-backed section, Male/Female results timeline, and `TAKE THE HAIR TEST™` CTA.
2. **Phone Number** (`lib/screens/screen_02_phone.dart`) — `4%` progress, `+91` with India flag, validation before advancing.
3. **Age** (`lib/screens/screen_03_age.dart`) — `8%` progress, numeric age input.
4. **Gender** (`lib/screens/screen_04_gender.dart`) — `18%` progress, Male / Female selection.
5. **Hair Fall Stage** (`lib/screens/screen_05_stage.dart`) — `24%` progress, custom-painted front/top scalp illustrations for Stages 1–6, Coin Size Patch, and Heavy Hair Fall.
6. **Good News Encouragement** (`lib/screens/screen_06_good_news.dart`) — `28%` progress, age-based encouragement screen.
7. **Current Hair Goal** (`lib/screens/screen_07_hair_goal.dart`) — `28%` progress, goal options with info callout.
8. **Extent of Hairfall** (`lib/screens/screen_08_extent.dart`) — `28%` progress, Mild / Moderate / Severe cards.
9. **Duration** (`lib/screens/screen_09_duration.dart`) — `28%` progress, hair fall duration options.
10. **Dandruff** (`lib/screens/screen_10_dandruff.dart`) — `44%` progress, dandruff severity options.
11. **Stress** (`lib/screens/screen_11_stress.dart`) — `56%` progress, stress level options.
12. **Digestion / Constipation** (`lib/screens/screen_12_digestion.dart`) — `69%` progress.
13. **Gas, Acidity or Bloating** (`lib/screens/screen_13_acidity.dart`) — `75%` progress.
14. **Energy Levels** (`lib/screens/screen_14_energy.dart`) — `81%` progress.
15. **Upload Scalp Picture** (`lib/screens/screen_15_scalp_photo.dart`) — `94%` progress, sample scalp photo & expert verification badge.
16. **Assessment Report** (`lib/screens/screen_16_assessment_report.dart`) — Hero diagnosis card, clinical study modal, interactive root causes, profile match comparison, 1-month kit & free add-ons, pincode delivery check, hair coach opt-in switch, 5-kit timeline, and money-back guarantee.

## Running Locally
```bash
flutter pub get
flutter run
```

## Building Android APK
```bash
flutter build apk --release
```
