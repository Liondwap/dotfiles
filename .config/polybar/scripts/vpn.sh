#!/bin/bash
if [ -d "/sys/class/net/wg0" ]
then
	COUNTRY=$(curl -s --max-time 5 http://ip-api.com/line/?fields=countryCode)
	echo "󰇧 $COUNTRY"
else
	echo "VPN OFF"
fi
