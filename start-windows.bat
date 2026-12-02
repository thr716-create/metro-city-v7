@echo off
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
 echo Node.js 18 or newer is required for multiplayer.
 pause
 exit /b 1
)
start "METRO CITY server" cmd /k node server.js
timeout /t 2 /nobreak >nul
start "" http://localhost:3000
