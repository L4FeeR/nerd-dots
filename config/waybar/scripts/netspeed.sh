#!/usr/bin/env bash

IFACE=$(ip route | awk '/default/ {print $5}')
RX1=$(cat /sys/class/net/$IFACE/statistics/rx_bytes)
TX1=$(cat /sys/class/net/$IFACE/statistics/tx_bytes)

sleep 1

RX2=$(cat /sys/class/net/$IFACE/statistics/rx_bytes)
TX2=$(cat /sys/class/net/$IFACE/statistics/tx_bytes)

RX=$((RX2 - RX1))
TX=$((TX2 - TX1))

rx_kb=$(echo "$RX / 1024" | bc)
tx_kb=$(echo "$TX / 1024" | bc)

format_speed() {
  if [ "$1" -ge 1024 ]; then
    echo "$(echo "scale=2; $1 / 1024" | bc) MB/s"
  else
    echo "$1 KB/s"
  fi
}

printf "󰇚 %s 󰕒 %s\n" "$(format_speed "$rx_kb")" "$(format_speed "$tx_kb")"

