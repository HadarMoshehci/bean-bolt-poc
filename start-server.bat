@echo off
rem Starts a small local web server for this folder and opens the app.
rem Uses only Windows PowerShell - nothing to install.
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0serve.ps1"
pause
