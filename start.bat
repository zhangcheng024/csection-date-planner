@echo off
chcp 65001 >nul
title Csection Date Site
cd /d "%~dp0"
set PORT=1224

if exist "runtime\node.exe" goto :run_local

where node >nul 2>nul
if errorlevel 1 goto :no_node
node server.js
goto :end

:run_local
"runtime\node.exe" server.js
goto :end

:no_node
echo.
echo Node runtime not found.
echo   Option 1: make sure runtime\node.exe exists in this folder.
echo   Option 2: install Node.js and run this script again.
echo.
pause
exit /b 1

:end
echo.
echo Server stopped.
pause
