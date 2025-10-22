@echo off
setlocal enabledelayedexpansion

echo ========================================
echo   CyberLearn Platform - Manual Start
echo ========================================
echo.
echo Starting CyberLearn Platform manually...
echo.
echo Step 1: Checking if we're in the right directory...
if exist "frontend" (
    echo ✓ Frontend folder found
) else (
    echo ✗ Frontend folder not found!
    echo Please make sure you're running this from the project root
    pause
    exit /b 1
)
echo.
echo Step 2: Going to frontend directory...
cd frontend
echo Current directory: %cd%
echo.
echo Step 3: Checking Node.js...
node --version >nul 2>&1
if errorlevel 1 (
    echo ✗ Node.js not found!
    echo Please install Node.js from https://nodejs.org
    pause
    exit /b 1
) else (
    echo ✓ Node.js is available
)
echo.
echo Step 4: Installing dependencies...
if not exist "node_modules" (
    echo Installing npm packages... This may take a few minutes...
    npm install
    if errorlevel 1 (
        echo ✗ Failed to install dependencies!
        pause
        exit /b 1
    )
) else (
    echo ✓ Dependencies already installed
)
echo.
echo Step 5: Starting development server...
echo.
echo ========================================
echo   Platform will start at:
echo   http://localhost:3000
echo ========================================
echo.
echo Starting server in new window...
start "CyberLearn Platform" cmd /k "npm run dev"
echo.
echo The server is starting in a new window.
echo.
echo To access the platform:
echo 1. Wait 10-20 seconds for the server to start
echo 2. Open your browser
echo 3. Go to: http://localhost:3000
echo.
echo Press any key to close this window...
pause >nul
