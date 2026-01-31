@echo off
REM تحويل التطبيق إلى تطبيق Electron
REM هذا الملف يقوم بتثبيت المكتبات وتشغيل التطبيق

echo.
echo ============================================
echo تطبيق دليل رمضان اليومي - Electron Setup
echo ============================================
echo.

REM التحقق من Node.js
where npm >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Node.js لم يتم العثور عليه!
    echo.
    echo يرجى تثبيت Node.js من:
    echo https://nodejs.org/
    echo.
    echo بعد التثبيت، أعد تشغيل هذا الملف.
    pause
    exit /b 1
)

echo [OK] Node.js تم العثور عليه
node --version
npm --version

echo.
echo جاري تثبيت المكتبات...
npm install

if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] فشل تثبيت المكتبات
    pause
    exit /b 1
)

echo.
echo [OK] تم تثبيت المكتبات بنجاح
echo.
echo اختر أحد الخيارات:
echo 1. تشغيل في بيئة التطوير (npm run electron-dev)
echo 2. بناء التطبيق النهائي (npm run build-electron)
echo 3. الخروج

set /p choice="اختر رقماً (1/2/3): "

if "%choice%"=="1" (
    echo.
    echo جاري بدء التطبيق في بيئة التطوير...
    call npm run electron-dev
) else if "%choice%"=="2" (
    echo.
    echo جاري بناء التطبيق...
    call npm run build-electron
    echo.
    echo [OK] تم البناء بنجاح
    echo يمكنك تشغيل التطبيق من المجلد dist-electron
) else (
    echo الخروج...
    exit /b 0
)

pause
