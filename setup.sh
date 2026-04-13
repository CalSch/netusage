#!/bin/bash
cp -v netusage.service /etc/systemd/system/
cp -v netusage.sh /usr/local/sbin/
echo "date,rx,tx" | sudo tee /var/lib/netusagehist.csv
sudo systemctl enable --now netusage
systemctl status netusage
