@echo off
title ANDROID NOTES APP - QUICK BUILD
echo ========================================
echo Building Android Notes App APK...
echo ========================================

echo Checking for Android Studio installation...
set ANDROID_STUDIO_PATH="C:\Program Files\Android\Android Studio\gradle"
set GRADLE_HOME="C:\Program Files\Android\Android Studio\gradle\gradle-8.0"

if exist %GRADLE_HOME%\bin\gradle.bat (
    echo Using Android Studio Gradle...
    cd /d "%~dp0"
    %GRADLE_HOME%\bin\gradle.bat clean
    %GRADLE_HOME%\bin\gradle.bat assembleDebug
    
    if %ERRORLEVEL% EQU 0 (
        echo.
        echo ========================================
        echo BUILD SUCCESSFUL!
        echo APK Location: app\build\outputs\apk\debug\app-debug.apk
        echo ========================================
        echo Opening APK location...
        explorer "app\build\outputs\apk\debug"
    ) else (
        echo Build failed! Please check Android Studio installation.
    )
) else (
    echo Android Studio not found or Gradle not available.
    echo Please install Android Studio or use BUILD_APK.bat
    echo.
    echo Alternative: Open in Android Studio and use Build -> Build APK(s)
)

pause
