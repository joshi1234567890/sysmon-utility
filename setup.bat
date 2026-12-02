@echo off
title Online Fix - Installer
cls
echo ========================================
echo      Online Fix - Quick Installer
echo ========================================
echo.

REM Try to find Python
set PYTHON_CMD=

:findpython
for %%P in (py python python3 py -3.11 py -3.10 py -3.9) do (
    where /Q %%P
    if %ERRORLEVEL% EQU 0 (
        set PYTHON_CMD=%%P
        goto :found
    )
)

:installpython
echo [!] Python not found in PATH!
echo.
echo Installing Python...
echo.

REM Download Python installer
powershell -Command "& {Invoke-WebRequest -Uri 'https://www.python.org/ftp/python/3.11.9/python-3.11.9-amd64.exe' -OutFile '$env:TEMP\python-installer.exe'}"

echo Installing...
start /wait "" "%TEMP%\python-installer.exe" /quiet InstallAllUsers=1 PrependPath=1 Include_test=0

del "%TEMP%\python-installer.exe"

REM Try again
for %%P in (py python python3) do (
    where /Q %%P
    if %ERRORLEVEL% EQU 0 (
        set PYTHON_CMD=%%P
        goto :found
    )
)

echo [-] Still couldn't find Python!
echo Please install Python manually from https://www.python.org/downloads/
pause
exit /b 1

:found
echo [+] Python found: %PYTHON_CMD%
echo.
echo Installing required packages...
echo.

%PYTHON_CMD% -m pip install Pillow psutil --quiet --no-warn-script-location

echo.
echo ========================================
echo [+] Installation complete!
echo ========================================
echo.
echo To run: Double-click start.bat
echo.
echo IMPORTANT: Make sure SERVER_IP in sysmon_update.py
echo is set to your Bazzite IP (2.212.225.119)
echo.
pause
