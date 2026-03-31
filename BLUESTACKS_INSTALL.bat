@echo off
title BLUESTACKS APK INSTALLER
echo ========================================
echo Android Notes App - BlueStacks Installer
echo ========================================

echo Step 1: Finding BlueStacks ADB...
set BLUESTACKS_ADB=
for /f "tokens=*" %%i in ('dir "C:\Program Files\BlueStacks_nxt\HD-Adb.exe" /s /b 2^>nul') do set BLUESTACKS_ADB=%%i
for /f "tokens=*" %%i in ('dir "C:\Program Files\BlueStacks\HD-Adb.exe" /s /b 2^>nul') do set BLUESTACKS_ADB=%%i

if "%BLUESTACKS_ADB%"=="" (
    echo BlueStacks not found in default locations.
    echo Please ensure BlueStacks is installed.
    echo.
    echo Manual installation steps:
    echo 1. Enable ADB in BlueStacks Settings
    echo 2. Use BlueStacks built-in installer
    echo 3. Drag APK to BlueStacks window
    pause
    exit /b 1
)

echo Found BlueStacks ADB at: %BLUESTACKS_ADB%

echo Step 2: Connecting to BlueStacks...
"%BLUESTACKS_ADB%" connect 127.0.0.1:5555

echo Step 3: Installing APK...
"%BLUESTACKS_ADB%" install app\build\outputs\apk\debug\app-debug.apk

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo INSTALLATION SUCCESSFUL!
    echo ========================================
    echo.
    echo Your Android Notes App is now installed on BlueStacks!
    echo.
    echo You can find it in the BlueStacks app drawer.
    echo.
    echo Features to test:
    echo - Create/edit/delete notes
    echo - Voice recording
    echo - Image attachments
    echo - Dark mode
    echo - PDF export
) else (
    echo.
    echo ========================================
    echo INSTALLATION FAILED!
    echo ========================================
    echo.
    echo Alternative installation methods:
    echo 1. Drag APK file to BlueStacks window
    echo 2. Use BlueStacks built-in installer
    echo 3. Right-click APK -> Open with BlueStacks
)

pause
