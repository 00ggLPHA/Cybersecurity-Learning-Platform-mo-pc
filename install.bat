@echo off
echo ========================================
echo   CyberLearn Platform - Installation
echo ========================================
echo.

echo [1/2] Installing Frontend dependencies...
cd frontend
call npm install
cd ..

echo.
echo [2/2] Installing Backend dependencies...
cd backend
call npm install
cd ..

echo.
echo ========================================
echo   Installation Complete!
echo ========================================
echo.
echo To start the platform:
echo   1. Run: run-frontend.bat
echo   2. Open: http://localhost:3000
echo.
pause
