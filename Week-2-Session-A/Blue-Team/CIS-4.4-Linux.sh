#!/bin/bash

# CIS 4.4 - Linux Firewall Hardening
# Purpose: Configure UFW firewall policies.

set -e

echo "CIS 4.4 - LINUX FIREWALL HARDENING"

if [ "$EUID" -ne 0 ]; then
    echo "ERROR: Run this script with sudo."
    exit 1
fi

if ! command -v ufw >/dev/null 2>&1; then
    echo "ERROR: UFW is not installed."
    exit 1
fi

ufw default deny incoming
ufw default allow outgoing

ufw allow from 10.10.10.0/24 to any port 22 proto tcp

ufw --force enable

echo ""
echo "Firewall configuration applied."

ufw status verbose

echo ""
echo "Verify that SSH access is restricted to 10.10.10.0/24."
echo "Review existing rules manually for broader SSH access."
echo "HARDENING ACTION COMPLETED"
