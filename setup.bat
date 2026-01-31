@echo off
REM setup.bat - Install dependencies and run the app

setlocal enabledelayedexpansion

echo.
echo ============================================
echo  Ramadan Daily Guide - Electron Setup
echo ============================================
echo.

REM Add Node.js to PATH if not already there
set "NODEJS_PATH=C:\Program Files\nodejs"
if exist "%NODEJS_PATH%\npm.cmd" (
    set "PATH=%NODEJS_PATH%;!PATH!"
    echo [OK] Node.js found at %NODEJS_PATH%
) else (
    echo [ERROR] Node.js not found
    echo Please download and install from: https://nodejs.org/
    pause
    exit /b 1
)

REM Check Node.js version
echo.
"%NODEJS_PATH%\node.exe" --version
"%NODEJS_PATH%\npm.cmd" --version

echo.
echo Installing dependencies...
call "%NODEJS_PATH%\npm.cmd" install

if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Failed to install dependencies
    pause
    exit /b 1
)

echo.
echo [OK] Dependencies installed successfully
echo.

REM Menu
:menu
cls
echo.
echo ============================================
echo         Ramadan Daily Guide - Menu
echo ============================================
echo.
echo 1. Run in development mode (with hot reload)
echo 2. Build for production
echo 3. Create installer (.exe)
echo 4. Exit
echo.

set /p choice="Choose option (1-4): "

if "%choice%"=="1" (
    cls
    echo.
    echo Starting development mode...
    echo.
    call "%NODEJS_PATH%\npm.cmd" run electron-dev
    goto menu
) else if "%choice%"=="2" (
    cls
    echo.
    echo Building application...
    echo.
    call "%NODEJS_PATH%\npm.cmd" run build-electron
    echo.
    echo [OK] Build complete
    echo.
    pause
    goto menu
) else if "%choice%"=="3" (
    cls
    echo.
    echo Creating installer...
    echo.
    call "%NODEJS_PATH%\npm.cmd" run dist
    echo.
    echo [OK] Installer created in dist folder
    echo.
    pause
    goto menu
) else if "%choice%"=="4" (
    echo.
    echo Exiting...
    exit /b 0
) else (
    echo Invalid choice. Please try again.
    timeout /t 2
    goto menu
)

pause
