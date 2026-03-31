@echo off
title ANDROID NOTES APP - BUILD APK
echo ========================================
echo Building Android Notes App...
echo ========================================

echo Step 1: Cleaning project...
call gradlew.bat clean
if %ERRORLEVEL% NEQ 0 (
    echo Clean failed!
    pause
    exit /b 1
)

echo.
echo Step 2: Building debug APK...
call gradlew.bat assembleDebug
if %ERRORLEVEL% NEQ 0 (
    echo Build failed!
    pause
    exit /b 1
)

echo.
echo ========================================
echo BUILD COMPLETED!
echo APK Location: app\build\outputs\apk\debug\app-debug.apk
echo ========================================
echo.
echo Opening APK location...
explorer "app\build\outputs\apk\debug"
pause
