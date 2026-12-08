#!/bin/bash
# Gracefully qBittorrent, then power off.
# Usage: sudo ./clean-shutdown.sh

if [ "$EUID" -ne 0 ]; then
    echo "Please run with sudo: sudo $0"
    exit 1
fi

echo "Asking qBittorrent to close..."
if pgrep -x qbittorrent > /dev/null; then
    pkill -TERM -x qbittorrent

    # Wait up to 60 seconds for it to exit on its own
    for i in $(seq 1 60); do
        if ! pgrep -x qbittorrent > /dev/null; then
            echo "qBittorrent closed cleanly."
            break
        fi
        sleep 1
    done

    # If it's still running, don't force-kill (risks losing resume data)
    if pgrep -x qbittorrent > /dev/null; then
        echo "qBittorrent is still running after 60s. Aborting shutdown."
        echo "Check on it, then run this script again."
        exit 1
    fi
else
    echo "qBittorrent wasn't running."
fi

sync
echo "Shutting down now..."
shutdown now
