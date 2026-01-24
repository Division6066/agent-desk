@echo off
title UFO - Windows Automation Agent
echo Starting Microsoft UFO...
cd /d C:\agents\UFO
call .venv\Scripts\activate.bat
python -m ufo
pause
