# Mizan on Windows

1. Install Flutter 3.27+ and run `flutter doctor`.
   - For Android: Android Studio (SDK + emulator) or a phone with USB debugging.
   - For the Windows desktop app: Visual Studio 2022 with the "Desktop development with C++" workload.
2. Double-click `RUN_ME_FIRST.bat` (or run `powershell -ExecutionPolicy Bypass -File tool\setup_platforms.ps1`).
   It generates `android/`, `ios/`, `windows/`, restores the Mizan sources and runs pub get, icons, analyze and tests.
3. Run:
   - `flutter run -d windows`   (desktop)
   - `flutter run`              (phone / emulator)

## Notes
- Windows/Linux use SQLite through FFI (`sqflite_common_ffi` + bundled `sqlite3_flutter_libs`);
  the database is stored in your user "application support" folder, so it survives `flutter clean`.
- iOS builds need a Mac.
- Google Play release: create a keystore and configure signing in `android/app/build.gradle`.
