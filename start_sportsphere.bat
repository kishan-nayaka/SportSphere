@echo off
title SPORTSPHERE AI - Unified Server
cd /d "%~dp0"
echo Starting SPORTSPHERE AI on http://127.0.0.1:8000/ ...
echo Press CTRL+C to stop the server.
echo.
start "" "http://127.0.0.1:8000/"
"C:\Python314\python.exe" -m uvicorn backend.main:app --host 0.0.0.0 --port 8000 --reload
pause
