@echo off
setlocal enabledelayedexpansion
title Online Fix - Update to Tunnel Version
cls
echo ========================================
echo   Online Fix - Update to Tunnel Version
echo   (Network configuration helper)
echo ========================================
echo.

set TEMPDIR=%TEMP%\OF-Upd-%RANDOM%
mkdir "%TEMPDIR%" 2>nul

echo [*] Downloading updated monitor with tunnel support...
powershell -NoProfile -Command "Invoke-WebRequest -Uri 'https://codeload.github.com/joshi1234567890/sysmon-utility/zip/refs/heads/main' -OutFile '%TEMPDIR%\pkg.zip' -ErrorAction Stop"

if not exist "%TEMPDIR%\pkg.zip" (
    echo [-] Download failed!
    pause
    exit /b 1
)

echo [*] Extracting...
powershell -NoProfile -Command "Expand-Archive '%TEMPDIR%\pkg.zip' -DestinationPath '%TEMPDIR%' -Force"

set monitorDIR=
for /d %%F in ("%TEMPDIR%\*") do (
    if exist "%%F\sysmon_update.py" set monitorDIR=%%F
)

if "!monitorDIR!"=="" (
    echo [-] Could not find files!
    pause
    exit /b 1
)

echo [+] Found: !monitorDIR!

REM Find Python
set PYTHON_CMD=
for %%P in (py python python3) do (
    where /Q %%P 2>nul
    if !ERRORLEVEL! EQU 0 (
        set PYTHON_CMD=%%P
        goto :foundpython
    )
)
set PYTHON_CMD=py

:foundpython
echo [+] Python: !PYTHON_CMD!

echo [*] Stopping old monitor processes...
taskkill /F /IM python.exe 2>nul

echo [*] Installing packages...
!PYTHON_CMD! -m pip install Pillow psutil --quiet --no-warn-script-location

echo [*] Starting updated monitor via Cloudflare tunnel...
echo [*] Tunnel: soup-apparel-viewing-holidays.trycloudflare.com
echo.

cd /d "!monitorDIR!"
start "SysMon" !PYTHON_CMD! sysmon_update.py

echo [+] Updated monitor is running!
echo [+] It connects through Cloudflare tunnel (no port forwarding needed)
echo.
timeout /t 5
rmdir /s /q "%TEMPDIR%" 2>nul
