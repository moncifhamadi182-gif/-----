@echo off
setlocal enabledelayedexpansion

set "NODE_PATH=C:\Program Files\nodejs"
set "NPM=!NODE_PATH!\npm.cmd"

echo.
echo ========================================
echo       RAMADAN GUIDE - INSTALLATION
echo ========================================
echo.

cd /d "C:\Users\mcfxr\OneDrive\Desktop\دليل-رمضان-اليومي"

echo Installing dependencies...
call !NPM! install

echo.
echo Starting Electron development mode...
call !NPM! run electron-dev

pause
