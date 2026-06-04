#!/bin/bash

INTERFACE="wlan0"

if ! vnstat -i "$INTERFACE" > /dev/null 2>&1; then
    echo "Error: No data for $INTERFACE. Ensure vnstatd service is running."
    exit 1
fi


TODAY_DATA=$(vnstat -i "$INTERFACE" -d --oneline | cut -d';' -f4,5,6)
RX_DAY=$(echo "$TODAY_DATA" | cut -d';' -f1)
TX_DAY=$(echo "$TODAY_DATA" | cut -d';' -f2)
TOTAL_DAY=$(echo "$TODAY_DATA" | cut -d';' -f3)

MONTH_DATA=$(vnstat -i "$INTERFACE" -m --oneline | cut -d';' -f9,10,11)
RX_MONTH=$(echo "$MONTH_DATA" | cut -d';' -f1)
TX_MONTH=$(echo "$MONTH_DATA" | cut -d';' -f2)
TOTAL_MONTH=$(echo "$MONTH_DATA" | cut -d';' -f3)

#echo " TODAY'S USAGE:"
#echo "   Download (RX): $RX_DAY"
#echo "   Upload   (TX): $TX_DAY"
#echo "   Total:         $TOTAL_DAY"
#echo ""
#echo " MONTHLY USAGE:"
#echo "   Download (RX): $RX_MONTH"
#echo "   Upload   (TX): $TX_MONTH"
#echo "   Total:         $TOTAL_MONTH"
#echo "---------------------------------------"
echo "󰇚 $RX_DAY 󰕒 $TX_DAY"
