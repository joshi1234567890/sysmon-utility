@echo off
title Build Bootstrap.exe
echo ========================================
echo   Building Bootstrap.exe
echo   (Self-downloading installer)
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
echo Building bootstrap.exe...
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
    echo IMPORTANT: Edit setup_utility.py and update:
    echo   GITHUB_REPO = "joshi1234567890/sysmon-utility"
    echo   SERVER_IP = "YOUR_IP"
    echo.
    echo Then upload all files to GitHub and test!
    echo.
) else (
    echo [-] Build failed!
    echo.
)

pause
