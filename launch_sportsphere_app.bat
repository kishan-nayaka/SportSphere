@echo off
title SPORTSPHERE AI Desktop App
cd /d "%~dp0"

REM Start backend server minimized in background if port 8000 is not already listening
netstat -ano | findstr ":8000 " | findstr "LISTENING" >nul
if errorlevel 1 (
    start "SPORTSPHERE AI Server" /min "C:\Python314\python.exe" -m uvicorn backend.main:app --host 0.0.0.0 --port 8000
    timeout /t 3 /nobreak >nul
)

REM Launch SPORTSPHERE AI in its own standalone app window (no browser tabs/address bar)
where msedge >nul 2>nul
if not errorlevel 1 (
    start "" msedge --app=http://127.0.0.1:8000/
    exit /b 0
)
where chrome >nul 2>nul
if not errorlevel 1 (
    start "" chrome --app=http://127.0.0.1:8000/
    exit /b 0
)
start "" "C:\Program Files\Google\Chrome\Application\chrome.exe" --app=http://127.0.0.1:8000/ 2>nul
if errorlevel 1 start "" "http://127.0.0.1:8000/"
