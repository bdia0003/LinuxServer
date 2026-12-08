# LinuxServer
This repo will contain various scripts and files relating to the linux server

## Clean Shutdown
To prevent broken transfer use this script.

### Installation steps:
```
sudo mv ~/clean-shutdown.sh /usr/local/bin/clean-shutdown
sudo chmod +x /usr/local/bin/clean-shutdown
```
### To make it passwordless:
Run:
```
sudo visudo -f /etc/sudoers.d/clean-shutdown
```
Enter the following in the editor:
```
yourname ALL=(root) NOPASSWD: /usr/local/bin/clean-shutdown
```
Save the file. Press Ctrl+O, then Enter to save.
Press Ctrl+X to exit

### Verify passwordless:
Run
```
sudo -l
sudo -n -l /usr/local/bin/clean-shutdown
sudo cat /etc/sudoers.d/clean-shutdown
```
You should see these lines respectively in the outputs:
```
(root) NOPASSWD: /usr/local/bin/clean-shutdown
/usr/local/bin/clean-shutdown
brent ALL=(root) NOPASSWD: /usr/local/bin/clean-shutdown
```

### Running steps:
This should not require a password if the above was done
```
sudo clean-shutdown
```
## VueTorrent
A WebUI for QBitTorrent.
Place the folder in the following directory:
```
/opt/vuetorrent
```
