@echo off
title Mouse Mover
cd /d "%~dp0"
echo Mouse Mover is running. Press any key to stop.
"%USERPROFILE%\.local\bin\uv.exe" run --with pynput script.py
if errorlevel 1 pause
