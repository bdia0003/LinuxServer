#!/bin/bash
# Power off or restart the server (services are stopped by systemd).
# Usage: sudo clean-shutdown            (power off)
#        sudo clean-shutdown restart    (reboot)

case "${1:-poweroff}" in
    poweroff|shutdown|off) ACTION="poweroff"; LABEL="Shutting down" ;;
    restart|reboot)        ACTION="reboot";   LABEL="Restarting" ;;
    *) echo "Unknown option '$1'. Use no argument to shut down, or 'restart'."; exit 1 ;;
esac

if [ "$EUID" -ne 0 ]; then
    echo "Please run with sudo."
    exit 1
fi

echo "$LABEL in 10 seconds..."
systemd-run --on-active=10s systemctl "$ACTION"
