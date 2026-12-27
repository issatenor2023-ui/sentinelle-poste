@echo off
setlocal
cd /d "%~dp0"
title Sentinelle Poste - serveur local
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Sentinelle_PC.ps1"
if errorlevel 1 pause
