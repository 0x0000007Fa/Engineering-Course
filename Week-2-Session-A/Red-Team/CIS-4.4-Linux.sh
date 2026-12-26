#!/bin/bash

# CIS 4.4 - Linux Server
# Red Team - Firewall Security Assessment

echo "CIS 4.4 - LINUX SERVER SECURITY CHECK"

FAILED=0

# Check UFW status
if sudo ufw status | grep -q "Status: active"; then
    echo "[PASS] UFW is active"
else
    echo "[FAIL] UFW is inactive"
    FAILED=1
fi

# Check default incoming policy
if sudo ufw status verbose | grep -q "Default: deny (incoming)"; then
    echo "[PASS] Default incoming policy is DENY"
else
    echo "[FAIL] Default incoming policy is not DENY"
    FAILED=1
fi

# Check default outgoing policy
if sudo ufw status verbose | grep -q "allow (outgoing)"; then
    echo "[PASS] Default outgoing policy is ALLOW"
else
    echo "[FAIL] Default outgoing policy is not ALLOW"
    FAILED=1
fi

# Check SSH access restricted to lab subnet
SSH_RULES=$(sudo ufw status | grep -E '22/tcp|OpenSSH')

if echo "$SSH_RULES" | grep -q "10.10.10.0/24" &&
   ! echo "$SSH_RULES" | grep -q "Anywhere"; then
    echo "[PASS] SSH access is restricted to 10.10.10.0/24"
else
    echo "[FAIL] SSH access is not properly restricted"
    FAILED=1
fi

# Final result
if [ "$FAILED" -eq 0 ]; then
    echo "FINAL RESULT: PASS"
else
    echo "FINAL RESULT: FAIL"
fi

exit "$FAILED"
