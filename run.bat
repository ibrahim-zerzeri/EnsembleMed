@echo off
title EnsembleLab - Disease Prediction & Ensemble Benchmark
setlocal

set PY_EXE=
if exist "%LOCALAPPDATA%\Python\bin\python.exe" set "PY_EXE=%LOCALAPPDATA%\Python\bin\python.exe"
if "%PY_EXE%"=="" (
    for /f "delims=" %%i in ('where python 2^>nul') do (
        echo %%i | find /i "WindowsApps" >nul
        if errorlevel 1 if "%PY_EXE%"=="" set "PY_EXE=%%i"
    )
)
if "%PY_EXE%"=="" set "PY_EXE=python"

echo Starting EnsembleLab server with %PY_EXE% ...
echo Open your browser at: http://127.0.0.1:8000
start "" http://127.0.0.1:8000
"%PY_EXE%" "%~dp0app.py"
pause
