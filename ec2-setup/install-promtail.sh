#!/bin/bash

# Script to install Promtail on EC2 instance

echo "=== Installing Promtail on EC2 ==="

# 1. Download Promtail
echo "Downloading Promtail..."
cd /tmp
curl -O -L "https://github.com/grafana/loki/releases/download/v2.9.3/promtail-linux-amd64.zip"

# 2. Extract and install
echo "Installing Promtail..."
unzip promtail-linux-amd64.zip
sudo mv promtail-linux-amd64 /usr/local/bin/promtail
sudo chmod +x /usr/local/bin/promtail

# 3. Create config directory
echo "Creating config directory..."
sudo mkdir -p /etc/promtail

# 4. Copy config file (you need to upload config.yml first)
echo "Please upload config.yml to /etc/promtail/"
echo "Then update the Loki server IP in the config file"

# 5. Create systemd service
echo "Creating systemd service..."
sudo tee /etc/systemd/system/promtail.service > /dev/null <<EOF
[Unit]
Description=Promtail service
After=network.target

[Service]
Type=simple
User=root
ExecStart=/usr/local/bin/promtail -config.file=/etc/promtail/config.yml
Restart=on-failure
RestartSec=10

[Install]
WantedBy=multi-user.target
EOF

# 6. Enable and start service
echo "Enabling and starting Promtail service..."
sudo systemctl daemon-reload
sudo systemctl enable promtail
sudo systemctl start promtail

# 7. Check status
echo "Checking Promtail status..."
sudo systemctl status promtail

echo "=== Promtail installation complete ==="
echo "Don't forget to:"
echo "1. Upload config.yml to /etc/promtail/"
echo "2. Update the Loki server IP in the config"
echo "3. Restart Promtail: sudo systemctl restart promtail"
