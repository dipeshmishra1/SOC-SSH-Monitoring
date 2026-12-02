#!/bin/bash

LOG_FILE="evidence/auth.log"
THRESHOLD=5

echo "================================"
echo "   SSH BRUTE FORCE DETECTOR"
echo "================================"

if [[ ! -r "$LOG_FILE" ]]; then
    echo "[ERROR] Log file not found or unreadable!"
    exit 1
fi

FAILED=$(grep -Ec 'sshd(-session)?\[[0-9]+\]: Failed password' "$LOG_FILE")
SUCCESS=$(grep -Ec 'sshd(-session)?\[[0-9]+\]: Accepted password' "$LOG_FILE")

echo "Failed Logins: $FAILED"
echo "Successful Logins: $SUCCESS"
echo ""
echo "===== SOURCE IP ANALYSIS ====="

grep -E 'sshd(-session)?\[[0-9]+\]: Failed password' "$LOG_FILE" |
awk '{print $(NF-3)}' |
sort |
uniq -c |
while read -r COUNT IP; do
    echo "IP: $IP | Failed Attempts: $COUNT"

    if (( COUNT >= THRESHOLD )); then
        echo "[ALERT] Possible brute force activity from $IP"
    else
        echo "[INFO] Below detection threshold"
    fi
done

echo ""
echo "===== SCAN COMPLETE ====="
