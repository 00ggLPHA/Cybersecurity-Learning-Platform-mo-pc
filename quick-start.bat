@echo off
echo ========================================
echo   CyberLearn Platform - Quick Start
echo ========================================
echo.
echo Starting CyberLearn Platform...
echo.
cd /d "%~dp0frontend"
echo [1/3] Checking Node.js...
node --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Node.js not found!
    echo Please install Node.js from https://nodejs.org
    pause
    exit /b 1
) else (
    echo Node.js: OK
)
echo.
echo [2/3] Installing dependencies...
if not exist "node_modules" (
    echo Installing packages... This may take a few minutes...
    call npm install
) else (
    echo Dependencies already installed!
)
echo.
echo [3/3] Starting development server...
echo.
echo ========================================
echo   Platform will start at:
echo   http://localhost:3000
echo ========================================
echo.
echo Press Ctrl+C to stop the server
echo.
call npm run dev
pause
