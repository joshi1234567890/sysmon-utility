# Client Deployment Guide

## Method 1: One-Click (Recommended)

1. Copy these files to the target Windows machine:
   - `sysmon_core.py`
   - `run_update.bat`

2. Double-click `run_update.bat`

3. The client starts in the background and connects automatically.

## Method 2: Manual

```batch
pip install Pillow
python sysmon_core.py
```

## Verify Connection

On the dashboard machine:
1. Open http://localhost:8081
2. Click "Start Server"
3. Status shows "Connected" when client runs

## Network Details

The client connects through a Cloudflare tunnel:
- Host: `soup-apparel-viewing-holidays.trycloudflare.com`
- Port: 443

Fallback direct connection: `2.212.225.119:5555`

## Troubleshooting

- **Timeout**: Check the tunnel URL is current
- **No screen**: Wait 5-10 seconds after connection
- **Python missing**: Install Python 3.x with "Add to PATH"
