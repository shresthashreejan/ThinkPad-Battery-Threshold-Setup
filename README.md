# Set battery charge thresholds on ThinkPads

This setup sets battery charging thresholds to help extend battery lifespan on supported ThinkPads running linux with systemd.
Default settings start charging when the battery drops below **65%** and stop at **75%**. You can customize this in the `battery-threshold.sh` file.

## Setup

### 1. Create the script

```bash
sudo nano /usr/local/bin/battery-threshold.sh
```
Paste in the contents of `battery-threshold.sh` file, then save and exit.

### 2. Make the script executable
```bash
sudo chmod +x /usr/local/bin/battery-threshold.sh
```

### 3. Create a systemd service file

```bash
sudo nano /etc/systemd/system/battery-threshold.service
```
Paste in the contents of `battery-threshold.service` file, then save and exit.

### 4. Enable and start the service
```bash
sudo systemctl daemon-reload
sudo systemctl enable --now battery-threshold.service
```

### 5. Check the service status
```bash
systemctl status battery-threshold.service
```