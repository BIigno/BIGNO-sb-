#!/usr/bin/env bash
# One-time setup: generates the Android platform folder around this code.
set -e
flutter create . --org com.bigno --project-name bigno --platforms android
flutter pub get
echo
echo "Next: add Firebase (optional for Phase 1 - the app runs on demo data without it):"
echo "  dart pub global activate flutterfire_cli && flutterfire configure"
echo "Then run:  flutter run"
