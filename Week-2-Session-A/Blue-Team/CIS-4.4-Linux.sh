#!/bin/bash

# CIS 4.4 - Linux Server
# Blue Team - Firewall Configuration

echo "CIS 4.4 - LINUX SERVER BLUE TEAM"

# Set default firewall policies
sudo ufw default deny incoming
sudo ufw default allow outgoing

# Remove unrestricted SSH access rules
sudo ufw --force delete allow 22/tcp 2>/dev/null || true
sudo ufw --force delete allow 22 2>/dev/null || true
sudo ufw --force delete allow OpenSSH 2>/dev/null || true

# Allow SSH only from the lab subnet
sudo ufw allow from 10.10.10.0/24 to any port 22 proto tcp

# Enable firewall
sudo ufw --force enable

# Verify configuration
FAILED=0

if sudo ufw status | grep -q "Status: active"; then
    echo "[PASS] UFW is active"
else
    echo "[FAIL] UFW is inactive"
    FAILED=1
fi

if sudo ufw status verbose | grep -q "Default: deny (incoming)"; then
    echo "[PASS] Incoming policy is DENY"
else
    echo "[FAIL] Incoming policy is incorrect"
    FAILED=1
fi

if sudo ufw status | grep -q "10.10.10.0/24"; then
    echo "[PASS] SSH lab subnet rule exists"
else
    echo "[FAIL] SSH lab subnet rule missing"
    FAILED=1
fi

if [ "$FAILED" -eq 0 ]; then
    echo "FINAL RESULT: PASS"
else
    echo "FINAL RESULT: FAIL"
fi

exit "$FAILED"
