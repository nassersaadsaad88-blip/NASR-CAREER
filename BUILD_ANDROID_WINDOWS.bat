@echo off
setlocal
echo NASR CAREER - Android APK builder
where node >nul 2>nul || (echo Node.js LTS is required.& pause& exit /b 1)
where npm >nul 2>nul || (echo npm is required.& pause& exit /b 1)
if not exist package.json (echo Run this file from the project folder.& pause& exit /b 1)
call npm install || goto :error
if not exist android\gradlew.bat call npx cap add android || goto :error
call npx cap sync android || goto :error
cd android
call gradlew.bat assembleDebug || goto :error
echo.
echo APK created at android\app\build\outputs\apk\debug\app-debug.apk
pause
exit /b 0
:error
echo Build failed. Check Android Studio, Android SDK, JDK 17 and internet access.
pause
exit /b 1
