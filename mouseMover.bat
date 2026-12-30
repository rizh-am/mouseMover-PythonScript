@echo off
title Mouse Mover
cd /d "%~dp0"
powershell -NoProfile -Command "$p=$PWD.Path; $d=[Environment]::GetFolderPath('Desktop'); $s=(New-Object -ComObject WScript.Shell).CreateShortcut($d+'\Mouse Mover.lnk'); $s.TargetPath=$p+'\mouseMover.bat'; $s.IconLocation=$p+'\mouseMoverLogo.ico'; $s.Save()"
echo Mouse Mover is running. Press any key to stop.
"%USERPROFILE%\.local\bin\uv.exe" run --with pynput script.py
if errorlevel 1 pause