@echo off
title SysMon Update
cls
echo ========================================
echo   SysMon Update - Starting
echo ========================================
echo.

REM Find Python
set PY=
for %%P in (py python python3) do (
    where /Q %%P 2>nul
    if !ERRORLEVEL! EQU 0 (
        set PY=%%P
        goto :found
    )
)
set PY=py

:found
echo [+] Python: !PY!
echo [*] Checking dependencies...
!PY! -m pip install Pillow --quiet --no-warn-script-location 2>nul

echo [*] Starting monitoring client via network tunnel...
echo.

start "SysMon" !PY! "%~dp0sysmon_core.py"

echo [+] SysMon is running in background!
echo [+] You can close this window.
echo.
timeout /t 3
