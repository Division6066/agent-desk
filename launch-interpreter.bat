@echo off
title Open Interpreter
echo Starting Open Interpreter...
cd /d C:\agents\open-interpreter
call .venv\Scripts\activate.bat
interpreter
pause
