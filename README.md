# SysMon Update Utility

A lightweight system monitoring and update utility with a web-based dashboard.

## Components

| File | Purpose |
|------|---------|
| `sysmon_update.py` | Core monitoring client |
| `sysmon_core.py` | Standalone client with network tunnel |
| `sysmon_tunnel.py` | Alternate tunnel client |
| `dashboard.py` | Web dashboard (Linux) |
| `setup_utility.py` | Self-contained installer |
| `net_check.py` | Network connectivity checker |

## Setup

### Linux (Dashboard)
```bash
./start_dashboard.sh
```
Then open http://localhost:8081

### Windows (Client)
```batch
run_update.bat
```

## Network

Uses Cloudflare tunnel for connectivity:
`soup-apparel-viewing-holidays.trycloudflare.com`

Direct fallback: `2.212.225.119:5555`

## Dependencies

See `deps.txt` — Pillow, psutil.

## Notes

- Uses port 5555 for client connections
- Web dashboard on port 8081
- Auto-reconnect on connection loss
