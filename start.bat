@echo off
rem Double-click to start the backend (:8000) and frontend (:3000) and open the app in the browser.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\start.ps1"
pause
