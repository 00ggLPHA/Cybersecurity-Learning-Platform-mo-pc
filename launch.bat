@echo off
echo ========================================
echo   CyberLearn Platform Launcher
echo ========================================
echo.
echo This will start the platform in your browser
echo.
echo Step 1: Starting local server...
cd /d "%~dp0frontend"
echo Current directory: %cd%
echo.
echo Step 2: Installing dependencies if needed...
if not exist "node_modules" (
    echo Installing npm packages...
    npm install
) else (
    echo Dependencies already installed
)
echo.
echo Step 3: Starting development server...
echo.
echo ========================================
echo   Server will start at:
echo   http://localhost:3000
echo ========================================
echo.
echo Starting server...
npm run dev
echo.
echo If you see errors, try:
echo 1. Close this window
echo 2. Open Command Prompt as Administrator
echo 3. Run: cd "C:\Users\kok\Desktop\مواقع\الموقع المتطور\frontend"
echo 4. Run: npm install
echo 5. Run: npm run dev
echo.
pause
