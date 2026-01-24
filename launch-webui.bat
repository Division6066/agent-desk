@echo off
title browser-use Web UI
echo Starting browser-use Web UI...
echo.
echo Open http://127.0.0.1:7788 in your browser
echo.
cd /d C:\agents\web-ui
call .venv\Scripts\activate.bat
python webui.py --ip 127.0.0.1 --port 7788
pause
