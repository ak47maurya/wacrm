@echo off
title WaCRM - Database Migration Push
color 0A

cd /d "%~dp0"

echo ============================================
echo   WaCRM - Supabase DB Push
echo ============================================
echo.
echo Project: xjtemloluaqnnuwqxaby
echo.

echo [Step 1] Linking Supabase project...
echo If asked for DB password, go to:
echo   Supabase Dashboard ^> Project Settings ^> Database ^> Database password
echo.
supabase link --project-ref xjtemloluaqnnuwqxaby

echo.
echo [Step 2] Pushing all migrations to database...
supabase db push

echo.
if %ERRORLEVEL% equ 0 (
    color 0A
    echo ============================================
    echo   SUCCESS! Database migrations applied.
    echo   Now run: npm run dev
    echo ============================================
) else (
    color 0C
    echo ============================================
    echo   ERROR! Check output above.
    echo ============================================
)

pause
