#!/bin/bash
# Gracefully qBittorrent, then power off.
# Usage: sudo ./clean-shutdown.sh

echo "Asking qBittorrent to close..."
if pgrep -x qbittorrent > /dev/null; then
    pkill -TERM -x qbittorrent

    # Wait up to 60 seconds for it to exit on its own
    for i in $(seq 1 30); do
        if ! pgrep -x qbittorrent > /dev/null; then
            echo "qBittorrent closed cleanly."
            break
        fi
        sleep 2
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
