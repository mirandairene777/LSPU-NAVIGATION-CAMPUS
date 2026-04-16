@echo off
REM LSPU Campus Navigator - Flutter Quick Start for Windows

echo.
echo ========================================
echo   LSPU Campus Navigator - Flutter Start
echo ========================================
echo.

REM Check if Flutter is installed
flutter --version >nul 2>&1
if errorlevel 1 (
    echo WARNING: Flutter is not installed or not in PATH
    echo Please install Flutter from https://flutter.dev
    pause
    exit /b 1
)

REM Navigate to Flutter project directory
cd campus_navigator_flutter

REM Get dependencies if needed
if not exist pubspec.lock (
    echo.
    echo Installing Flutter dependencies...
    call flutter pub get
)

REM Run on Chrome
echo.
echo ========================================
echo Starting Flutter Web App
echo ========================================
echo.
echo App will open at: http://localhost:5000
echo.
echo For other devices, available options:
echo   - flutter run -d chrome     (Chrome)
echo   - flutter run -d windows    (Windows Desktop)
echo   - flutter run                (Android)
echo.

call flutter run -d chrome --web-renderer html
pause
