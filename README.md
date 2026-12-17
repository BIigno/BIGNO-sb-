# BIGNO - Phase 1 (Theme, Splash, Home)

## Run it
```
./setup.sh          # one-time: creates the android/ folder, runs pub get
flutter run         # runs on demo data, no Firebase needed yet
```
Firebase is optional in Phase 1. With `google-services.json` in `android/app/`
(or after `flutterfire configure`) the home screen reads live data from Firestore
(`banners`, `products`, `settings/home`) and falls back to demo data per section.

## Rebrand
Edit only `lib/core/config/brand_config.dart` (name, tagline, colors, categories,
social links, WhatsApp, currency, countries) and replace `assets/images/logo.png`.

## Structure
```
lib/
  core/        config (brand), theme, di, utils, shared widgets
  features/
    splash/    animated logo loader
    shell/     6-tab bottom navigation
    home/      domain (entities, repo interface) / data (Firestore + demo) / presentation
```
