@echo off
title SysMon Update
cls
echo.
echo ========================================
echo        SysMon Update - Starting...
echo ========================================
echo.

REM Try multiple Python paths
set PYTHON_PATHS=py python python3 py -3.11 py -3.10 py -3.9

:findpython
for %%P in (%PYTHON_PATHS%) do (
    where /Q %%P
    if %ERRORLEVEL% EQU 0 (
        echo [+] Found Python: %%P
        echo.
        echo Starting monitoring client...
        echo.
        %%P "%~dp0sysmon_update.py"
        goto :eof
    )
)

echo.
echo [-] Python not found in PATH!
echo.
echo Please run setup.bat first, or add Python to PATH.
echo Download: https://www.python.org/downloads/
echo.
timeout /t 5
