#!/bin/bash

# CIS 4.4 - Linux Server
# Red Team - Firewall Security Assessment

echo "CIS 4.4 - LINUX SERVER SECURITY CHECK"

FAILED=0

# Check UFW status
UFW_STATUS=$(sudo ufw status)

if echo "$UFW_STATUS" | grep -q "Status: active"; then
    echo "[PASS] UFW is active"
else
    echo "[FAIL] UFW is inactive"
    FAILED=1
fi

# Check default incoming policy
UFW_VERBOSE=$(sudo ufw status verbose)

if echo "$UFW_VERBOSE" | grep -q "Default: deny (incoming)"; then
    echo "[PASS] Default incoming policy is DENY"
else
    echo "[FAIL] Default incoming policy is not DENY"
    FAILED=1
fi

# Check default outgoing policy
if echo "$UFW_VERBOSE" | grep -q "allow (outgoing)"; then
    echo "[PASS] Default outgoing policy is ALLOW"
else
    echo "[FAIL] Default outgoing policy is not ALLOW"
    FAILED=1
fi

# Check SSH access restriction
SSH_RULES=$(echo "$UFW_STATUS" | grep -Ei '(^|[[:space:]])(22/tcp|OpenSSH)([[:space:]]|$)')

if [ -n "$SSH_RULES" ] &&
   echo "$SSH_RULES" | grep -q "10.10.10.0/24" &&
   ! echo "$SSH_RULES" | grep -Eq "Anywhere|0.0.0.0/0|::/0"; then
    echo "[PASS] SSH access is restricted to lab subnet"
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
