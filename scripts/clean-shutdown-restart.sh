#!/bin/bash
# Gracefully close qBittorrent, then power off or restart.
# Usage: sudo clean-shutdown            (power off)
#        sudo clean-shutdown restart    (reboot)

ACTION="${1:-poweroff}"

case "$ACTION" in
    poweroff|shutdown|off) ACTION="poweroff"; LABEL="Shutting down" ;;
    restart|reboot)        ACTION="reboot";   LABEL="Restarting" ;;
    *)
        echo "Unknown option '$1'. Use no argument to shut down, or 'restart'."
        exit 1
        ;;
esac

echo "Asking qBittorrent to close..."
if pgrep -x qbittorrent > /dev/null; then
    pkill -TERM -x qbittorrent

    # Wait up to 60 seconds for it to exit on its own
    for i in $(seq 1 30); do
        pgrep -x qbittorrent > /dev/null || break
        sleep 2
    done

    # If it's still running, don't force-kill (risks losing resume data)
    if pgrep -x qbittorrent > /dev/null; then
        echo "qBittorrent is still running after 60s. Aborting."
        exit 1
    fi
    echo "qBittorrent closed cleanly."
else
    echo "qBittorrent wasn't running."
fi

sync
echo "$LABEL in 10 seconds..."
systemd-run --on-active=10s systemctl "$ACTION"
