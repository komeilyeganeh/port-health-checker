#!/bin/bash

CONFIG_FILE="ports.conf"
LOG_FILE="port-check.log"

echo "***** port health check *****" | tee -a "$LOG_FILE"

if [ ! -f "$CONFIG_FILE" ]; then
	echo "config file not found" | tee -a "$LOG_FILE"
	exit 1
fi

while IFS= read -r port; do
	[[ -z "$port" || "$port" == \#* ]] && continue
	if ss -tulnp | grep -q ":$port "; then
		echo "port $port is open :)" | tee -a "$LOG_FILE"
	else
		echo "port $port is closed :(" | tee -a "$LOG_FILE"
	fi
done < "$CONFIG_FILE"

echo "***** end check *****" | tee -a "$LOG_FILE"
