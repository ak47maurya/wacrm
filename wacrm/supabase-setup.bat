@echo off
title WaCRM - Supabase Setup
color 0B

echo ============================================
echo   WaCRM - Supabase Full Setup
echo ============================================
echo.

cd /d "%~dp0"

echo [1/4] Installing Supabase CLI globally...
call npm install --global supabase
if %ERRORLEVEL% neq 0 (
    echo ERROR: Supabase install failed!
    pause
    exit /b 1
)
echo Done!

echo.
echo [2/4] Supabase Login...
echo Browser will open — login with your Supabase account.
call supabase login
if %ERRORLEVEL% neq 0 (
    echo ERROR: Login failed!
    pause
    exit /b 1
)
echo Logged in!

echo.
echo [3/4] Linking project (ref: xjtemloluaqnnuwqxaby)...
call supabase link --project-ref xjtemloluaqnnuwqxaby
if %ERRORLEVEL% neq 0 (
    echo ERROR: Project link failed!
    pause
    exit /b 1
)
echo Project linked!

echo.
echo [4/4] Pushing database migrations...
call supabase db push
if %ERRORLEVEL% neq 0 (
    echo ERROR: DB push failed!
    pause
    exit /b 1
)

echo.
echo ============================================
echo   Supabase Setup COMPLETE!
echo   Now starting dev server...
echo ============================================
echo.

call npm run dev

pause
