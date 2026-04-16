@echo off
REM LSPU Campus Navigator - Quick Start Script for Windows
REM This script sets up and starts the backend server

echo.
echo ========================================
echo   LSPU Campus Navigator - Backend Start
echo ========================================
echo.

REM Check if Node.js is installed
node -v >nul 2>&1
if errorlevel 1 (
    echo WARNING: Node.js is not installed or not in PATH
    echo Please install Node.js 16+ from https://nodejs.org
    pause
    exit /b 1
)

REM Navigate to backend directory
cd backend

REM Check if .env exists
if not exist .env (
    echo.
    echo WARNING: .env file not found!
    echo Creating .env from .env.example...
    copy .env.example .env
    echo.
    echo IMPORTANT: Update backend\.env with your credentials:
    echo   - MongoDB URI
    echo   - Firebase credentials
    echo   - Google Maps API Key
    echo.
    pause
)

REM Install dependencies if needed
if not exist node_modules (
    echo.
    echo Installing backend dependencies...
    call npm install
)

REM Start the server
echo.
echo ========================================
echo Starting Backend Server on port 3000
echo ========================================
echo.
echo Backend API running at: http://localhost:3000/api/health
echo API Documentation:     http://localhost:3000/api
echo.
echo Press Ctrl+C to stop the server
echo.

call npm run dev
pause
