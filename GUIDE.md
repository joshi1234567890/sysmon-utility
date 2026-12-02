# Online Fix - Windows Setup

## Quick Start (Easiest Method)

1. **Copy all files** from this folder to the Windows target machine
2. **Run `install.bat`** - This will install required Python packages
3. **Edit `sysmon_update.py`** - Change the controller IP to your Linux machine:
   ```python
   SERVER_IP = "192.168.1.100"  # Your Bazzite IP
   ```
4. **Run `start.bat`** to start the monitor

## On Bazzite (Controller)

```bash
./start_dashboard.sh
```
Then open **http://localhost:8080** in your browser and click "Start Server"

## Building as EXE (Optional)

If you want a standalone `sysmon-setup.exe`:

```batch
pip install pyinstaller
pyinstaller --onefile --name "sysmon" --noconsole sysmon_update.py
```

The executable will be in `dist\sysmon-setup.exe`

## Manual Python Installation

1. Download Python from: https://www.python.org/downloads/
2. Check "Add Python to PATH" during installation
3. Install required packages:
   ```
   pip install Pillow psutil
   ```

## Network Setup

Make sure your Linux machine's port 5555 is accessible:
- Same network: Use local IP (e.g., 192.168.1.100)
- Different network: Forward port 5555 on your router

## Testing Connection

From Windows, test connection to your Linux machine:
```
ping YOUR_LINUX_IP
telnet YOUR_LINUX_IP 5555
```

## Running Hidden

The monitor automatically hides its console window. For extra stealth:
- Run from `%APPDATA%\Microsoft\` folder
- Name it something like `system-update.exe`
