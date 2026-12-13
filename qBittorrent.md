# qBittorrent Installation
Get the official PPA repo added
```
sudo add-apt-repository ppa:qbittorrent-team/qbittorrent-stable
```
Update package list
```
sudo apt update
```
Install qBittorrent-nox
```
sudo apt install qbittorrent-nox
```
Verify Installation
```
qbittorrent-nox --version
```
Start qBittorrent
```
qBittorrent
```
Controlling the service
- Start the service: ```sudo systemctl start qbittorrent```
- Check service status: ```systemctl status qbittorrent```
- Stop the service: ```sudo systemctl stop qbittorrent```
- Enable it to start up on boot: ```sudo systemctl enable qbittorrent```
- To disable: ```sudo systemctl disable qbittorrent```. It simply disables automatic startup of the qBittorrent service.

# Web UI
Open web UI on the server
```
http://localhost:8080
```
# Official qBittorrent-nox Documentation
```
https://github.com/qbittorrent/qBittorrent/wiki/Running-qBittorrent-without-X-server-(WebUI-only,-systemd-service-set-up,-Ubuntu-15.04-or-newer)
```
# Plugins
These are required to have searchable torrents within qBittorrent.
Download the contents of this repo
```
https://github.com/qbittorrent/search-plugins
```
We are interested in the contents within ```nova3/engines```. Jackett is not required.
Copy those contents to this directory
```
~/.local/share/qBittorrent/nova3/engines/
```
Restart qBittorrent for added plugins to take effect.

# VueTorrent
A WebUI for QBitTorrent.
Download release
```
https://github.com/VueTorrent/VueTorrent
```
Place the folder in the following directory:
```
/opt/vuetorrent
```
