@echo off
echo ========================================
echo   CyberLearn Platform - Quick Launch
echo ========================================
echo.
echo Starting platform in 3 seconds...
timeout /t 3 /nobreak >nul
echo.
echo Opening browser...
start http://localhost:3000
echo.
echo If browser doesn't open, go to: http://localhost:3000
echo.
echo Starting server...
node serve.js
echo.
pause
