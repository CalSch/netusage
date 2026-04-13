#!/bin/sh
SAVE_FILE=/var/lib/netusage
HIST_FILE=/var/lib/netusagehist.csv
IFACE=wlan0
INTERVAL=300  # save every 5 minutes

get_bytes() {
    grep "$IFACE:" /proc/net/dev | awk '{print $2, $10}'  # rx, tx
}

saved=$(cat "$SAVE_FILE" 2>/dev/null || echo "0 0")
saved_rx=$(echo $saved | cut -d' ' -f1)
saved_tx=$(echo $saved | cut -d' ' -f2)

date
echo saved_rx=$saved_rx
echo saved_tx=$saved_tx

while true; do
    read cur_rx cur_tx <<EOF
$(get_bytes)
EOF
    echo cur: $cur_rx $cur_tx
    total_rx=$((saved_rx + cur_rx))
    total_tx=$((saved_tx + cur_tx))
    echo $(date) "|" new totals: $total_rx $total_tx
    echo "$total_rx $total_tx" > "$SAVE_FILE"
    echo "$(date +%FT%H:%M:%S),$total_rx,$total_tx" >> "$HIST_FILE"
    sleep $INTERVAL
done
