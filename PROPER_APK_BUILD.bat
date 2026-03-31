@echo off
title PROPER APK BUILD - ANDROID NOTES APP
echo ========================================
echo Building Proper APK for Android Notes App
echo ========================================

echo Step 1: Checking for Android Studio...
set ANDROID_STUDIO_FOUND=0
if exist "C:\Program Files\Android\Android Studio\gradle" (
    set ANDROID_STUDIO_FOUND=1
    set GRADLE_PATH=C:\Program Files\Android\Android Studio\gradle
)
if exist "C:\Program Files\Android\Android Studio\jbr" (
    set ANDROID_STUDIO_FOUND=1
    set JAVA_HOME=C:\Program Files\Android\Android Studio\jbr
)

if %ANDROID_STUDIO_FOUND%==1 (
    echo Android Studio found! Using proper build tools...
    
    echo Step 2: Setting up environment...
    set PATH=%PATH%;%GRADLE_PATH%\bin
    if defined JAVA_HOME set PATH=%PATH%;%JAVA_HOME%\bin
    
    echo Step 3: Building APK with Android Studio tools...
    cd /d "%~dp0"
    
    echo Cleaning project...
    if exist "%GRADLE_PATH%\gradle-8.0\bin\gradle.bat" (
        "%GRADLE_PATH%\gradle-8.0\bin\gradle.bat" clean
    ) else (
        gradle clean
    )
    
    echo Building APK...
    if exist "%GRADLE_PATH%\gradle-8.0\bin\gradle.bat" (
        "%GRADLE_PATH%\gradle-8.0\bin\gradle.bat" assembleDebug
    ) else (
        gradle assembleDebug
    )
    
    if %ERRORLEVEL% EQU 0 (
        echo.
        echo ========================================
        echo REAL APK BUILT SUCCESSFULLY!
        echo ========================================
        echo.
        echo APK Location: app\build\outputs\apk\debug\app-debug.apk
        echo File Size: Should be 10-20MB
        echo.
        echo This is a real, installable APK!
        echo.
        echo Installation options:
        echo 1. Drag to BlueStacks
        echo 2. Use ADB install
        echo 3. Install on Android device
        echo.
        echo Opening APK location...
        explorer "app\build\outputs\apk\debug"
    ) else (
        echo Build failed with Android Studio tools.
    )
) else (
    echo Android Studio not found.
    echo.
    echo RECOMMENDED SOLUTION:
    echo 1. Install Android Studio
    echo 2. Open project in Android Studio
    echo 3. Build -> Build APK(s)
    echo 4. Get real installable APK
    echo.
    echo ALTERNATIVE:
    echo Use Android Studio online version
    echo Or use cloud build services
)

pause
