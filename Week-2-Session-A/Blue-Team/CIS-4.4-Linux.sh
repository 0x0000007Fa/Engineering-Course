#!/bin/bash

# CIS 4.4 - Linux Server
# Blue Team - Firewall Configuration

echo "CIS 4.4 - LINUX SERVER BLUE TEAM"

FAILED=0

# Set default firewall policies
if ! sudo ufw default deny incoming; then
    echo "[FAIL] Could not set incoming policy"
    exit 1
fi

if ! sudo ufw default allow outgoing; then
    echo "[FAIL] Could not set outgoing policy"
    exit 1
fi

# Add restricted SSH access before removing unrestricted rules
if ! sudo ufw allow from 10.10.10.0/24 to any port 22 proto tcp; then
    echo "[FAIL] Could not add restricted SSH rule"
    exit 1
fi

# Remove unrestricted SSH access rules
while true; do
    RULE_NUMBER=$(sudo ufw status numbered | \
        grep -Ei '22/tcp|OpenSSH' | \
        grep -Ei 'Anywhere' | \
        head -n 1 | \
        sed -E 's/^[[:space:]]*\[[[:space:]]*([0-9]+)\].*/\1/')

    if [ -z "$RULE_NUMBER" ]; then
        break
    fi

    if ! sudo ufw --force delete "$RULE_NUMBER"; then
        echo "[FAIL] Could not remove unrestricted SSH rule"
        exit 1
    fi
done

# Enable firewall
if ! sudo ufw --force enable; then
    echo "[FAIL] Could not enable UFW"
    exit 1
fi

# Verify configuration
UFW_STATUS=$(sudo ufw status)
UFW_VERBOSE=$(sudo ufw status verbose)

# Check UFW status
if echo "$UFW_STATUS" | grep -q "Status: active"; then
    echo "[PASS] UFW is active"
else
    echo "[FAIL] UFW is inactive"
    FAILED=1
fi

# Check incoming policy
if echo "$UFW_VERBOSE" | grep -q "Default: deny (incoming)"; then
    echo "[PASS] Incoming policy is DENY"
else
    echo "[FAIL] Incoming policy is incorrect"
    FAILED=1
fi

# Check outgoing policy
if echo "$UFW_VERBOSE" | grep -q "allow (outgoing)"; then
    echo "[PASS] Outgoing policy is ALLOW"
else
    echo "[FAIL] Outgoing policy is incorrect"
    FAILED=1
fi

# Check restricted SSH rule
SSH_RULES=$(echo "$UFW_STATUS" | grep -Ei '22/tcp|OpenSSH')

if echo "$SSH_RULES" | grep -q "10.10.10.0/24" &&
   ! echo "$SSH_RULES" | grep -Ei 'Anywhere|0.0.0.0/0|::/0' | grep -q .; then
    echo "[PASS] SSH access is restricted to lab subnet"
else
    echo "[FAIL] SSH access is not properly restricted"
    FAILED=1
fi

# Final result
if [ "$FAILED" -eq 0 ]; then
    echo "FINAL RESULT: PASS"
    exit 0
else
    echo "FINAL RESULT: FAIL"
    exit 1
fi
