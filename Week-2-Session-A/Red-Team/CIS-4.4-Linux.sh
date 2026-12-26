#!/bin/bash

echo "CIS 4.4 - LINUX FIREWALL ASSESSMENT"

FAILED=0

if sudo ufw status | grep -q "Status: active"; then
    echo "UFW Firewall: PASS"
else
    echo "UFW Firewall: FAIL"
    FAILED=1
fi

if sudo ufw status verbose | grep -q "Default: deny (incoming)"; then
    echo "Default Incoming Policy: PASS"
else
    echo "Default Incoming Policy: FAIL"
    FAILED=1
fi

if sudo ufw status verbose | grep -q "allow (outgoing)"; then
    echo "Default Outgoing Policy: PASS"
else
    echo "Default Outgoing Policy: FAIL"
    FAILED=1
fi

if sudo ufw status | grep -q "10.10.10.0/24.*22/tcp.*ALLOW"; then
    echo "SSH Restricted to Lab Network: PASS"
else
    echo "SSH Restricted to Lab Network: FAIL"
    FAILED=1
fi

if [ "$FAILED" -eq 0 ]; then
    echo "FINAL RESULT: PASS"
else
    echo "FINAL RESULT: FAIL"
fi
