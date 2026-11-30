@echo off
title WaCRM Setup
color 0A

echo ============================================
echo   WaCRM - Full Setup Script
echo ============================================
echo.

cd /d "%~dp0"

echo [1/4] Deleting node_modules...
if exist "node_modules" (
    rmdir /s /q "node_modules"
    echo Done - node_modules deleted.
) else (
    echo Skipped - node_modules not found.
)

echo.
echo [2/4] Deleting .next cache...
if exist ".next" (
    rmdir /s /q ".next"
    echo Done - .next deleted.
) else (
    echo Skipped - .next not found.
)

echo.
echo [3/4] Running npm install (this may take 2-3 minutes)...
call npm install
if %ERRORLEVEL% neq 0 (
    echo ERROR: npm install failed!
    pause
    exit /b 1
)
echo Done - All packages installed!

echo.
echo [4/4] Starting dev server...
echo.
echo ============================================
echo   App will open at: http://localhost:3000
echo ============================================
echo.
call npm run dev

pause
