@echo off
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "tool\setup_platforms.ps1"
echo.
echo Setup finished. To start the app run:  flutter run
pause
