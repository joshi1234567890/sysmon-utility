# SysMon Utility - Quick Start

## Dashboard (Linux)

```bash
cd /path/to/folder
./start_dashboard.sh
```

Open http://localhost:8081 and click "Start Server".

## Client (Windows)

Copy `sysmon_core.py` and `run_update.bat` to the target machine, then:

```batch
run_update.bat
```

The client connects via the network tunnel automatically.

## Network

- Tunnel: `soup-apparel-viewing-holidays.trycloudflare.com`
- Direct: `2.212.225.119:5555`

## Files

| File | Purpose |
|------|---------|
| `sysmon_core.py` | Main client (tunnel-enabled) |
| `run_update.bat` | One-click launcher |
| `dashboard.py` | Web dashboard |
| `start_dashboard.sh` | Dashboard launcher |

## Controls

| Action | How |
|--------|-----|
| Mouse | Move/click on screen |
| Keyboard | Type anywhere |
| Commands | Sidebar input box |
