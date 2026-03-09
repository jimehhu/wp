@echo off
title STROM BOT REQUIREMENTS INSTALLER
color 0b

echo ===========================================
echo     INSTALLING STROM BOT REQUIREMENTS
echo ===========================================
echo.

:: -----------------------------------
:: CHECK NODE
:: -----------------------------------
node -v >nul 2>&1
IF %ERRORLEVEL% NEQ 0 (
    echo ❌ Node.js is NOT installed!
    echo 👉 Install Node.js LTS first:
    echo https://nodejs.org/en/download/
    pause
    exit
)
echo ✔ Node.js detected.

echo.
echo Installing required NPM modules...
echo.

:: -----------------------------------
:: MAIN BOT DEPENDENCIES
:: -----------------------------------

npm install @whiskeysockets/baileys
npm install @hapi/boom
npm install pino
npm install node-gtts
npm install spottydl-better
npm install @google/genai


:: -----------------------------------
:: SYSTEM UTILITIES USED IN YOUR BOT
:: -----------------------------------

npm install os
npm install fs
npm install path
npm install https
npm install child_process

:: -----------------------------------
:: OPTIONAL (SAFE) – used by some features
:: -----------------------------------

npm install express
npm install cors
npm install ws

echo.
echo ✅ All required packages installed successfully!
echo.

echo ⚠ NOTE:
echo - yt-dlp.exe should already be in folder (you provided)
echo - fonts folder should already exist (you provided)
echo.

echo 🎉 STROM bot setup complete!
echo Run bot using:
echo    node keng.js
echo.
pause
exit
