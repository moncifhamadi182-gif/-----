@echo off
REM Install Node.js using winget

echo Installing Node.js from winget...
winget install --id OpenJS.NodeJS --exact --accept-package-agreements

if %ERRORLEVEL% == 0 (
    echo.
    echo Node.js installation successful!
    echo Please restart your terminal/computer for PATH to be updated.
    echo.
    pause
) else (
    echo.
    echo Installation failed. Please download from https://nodejs.org/
    pause
)
