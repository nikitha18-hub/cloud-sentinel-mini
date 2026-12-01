@echo off
setlocal

cd /d "%~dp0"

where py >nul 2>nul
if %errorlevel%==0 (
    set "PYTHON=py"
) else (
    set "PYTHON=python"
)

echo Installing/updating dependencies...
%PYTHON% -m pip install -r requirements.txt
if errorlevel 1 (
    echo.
    echo Dependency installation failed.
    pause
    exit /b 1
)

echo.
echo Starting CloudSentinel Mini...
start "" "http://127.0.0.1:5000"
%PYTHON% app.py

if errorlevel 1 (
    echo.
    echo The app stopped unexpectedly.
    pause
)
