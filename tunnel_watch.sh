#!/bin/bash
# SysMon tunnel keeper - auto-restarts cloudflared and publishes URL to GitHub.
# Start this on the controller:  nohup ./tunnel_watch.sh >/dev/null 2>&1 &
DIR="$(cd "$(dirname "$0")" && pwd)"
LOG="$DIR/tunnel.log"
URLFILE="$DIR/url.txt"
CF="/tmp/cloudflared"
# Uses git credential store for authentication (no secrets in this file)

publish_url() {
    URL=$(grep -o 'https://[^ ]*trycloudflare.com' "$LOG" | head -1 | sed 's#https://##')
    [ -z "$URL" ] && return 1
    echo "$URL" > "$URLFILE"
    # Push to GitHub so all clients fetch the current URL
    cd "$DIR" || return 1
    git add url.txt 2>/dev/null
    git commit -q -m "tunnel url" 2>/dev/null
    git push -q 2>/dev/null
    echo "[$(date)] URL published: $URL" >> "$LOG"
    return 0
}

start_tunnel() {
    echo "[$(date)] Starting tunnel..." >> "$LOG"
    nohup "$CF" tunnel --url tcp://127.0.0.1:5555 > "$LOG" 2>&1 &
    for i in $(seq 1 20); do
        sleep 1
        if grep -q 'trycloudflare.com' "$LOG"; then
            publish_url
            return 0
        fi
    done
    return 1
}

while true; do
    if ! pgrep -f 'cloudflared tunnel --url' >/dev/null; then
        start_tunnel
    else
        # Re-publish URL every 5 min in case log rotated
        publish_url
    fi
    sleep 60
done
