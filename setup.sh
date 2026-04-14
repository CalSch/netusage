#!/bin/bash
cp -v netusage.service /etc/systemd/system/
cp -v netusage.sh /usr/local/sbin/
echo "date,rx,tx" > /var/lib/netusagehist.csv
systemctl enable --now netusage
systemctl status netusage
