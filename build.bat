@echo off
title Build Online-Fix.exe
echo ========================================
echo   Building sysmon-setup.exe
echo ========================================
echo.

REM Check for Python
python --version >nul 2>&1
if errorlevel 1 (
    echo [!] Python not found!
    echo     Please install Python 3.x first:
    echo     https://www.python.org/downloads/
    pause
    exit /b 1
)

echo [+] Python found!
echo.
echo Installing/Updating packages...
echo.

pip install pyinstaller Pillow psutil --quiet

echo.
echo Building EXE...
echo.

python -m PyInstaller --onefile --name "sysmon" --noconsole --clean setup_utility.py

echo.
if exist "dist\sysmon-setup.exe" (
    echo ========================================
    echo [+] Build successful!
    echo ========================================
    echo.
    echo EXE location: dist\sysmon-setup.exe
    echo.
    echo Ready to deploy!
    echo.
) else (
    echo [-] Build failed!
    echo.
)

pause
