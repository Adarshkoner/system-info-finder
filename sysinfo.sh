#!/bin/bash

# System Information Script for Kali Linux

echo "===== System Information ====="

# Hostname
echo "Hostname: $(hostname)"

# IP Address
echo "IP Address: $(hostname -I | awk '{print $1}')"

# MAC Address
echo "MAC Address: $(ip link show | awk '/ether/ {print $2}')"

# DNS Servers
echo "DNS Servers:"
grep "nameserver" /etc/resolv.conf | awk '{print $2}'

# Current Location (via IP geolocation)
echo "Location:"
curl -s https://ipinfo.io | jq '.city, .region, .country, .loc'

# Boot Time
echo "Boot Time: $(who -b | awk '{print $3, $4}')"

# Cold Boot (uptime since last boot)
echo "Uptime: $(uptime -p)"

# Time Zone
echo "Time Zone: $(timedatectl | grep 'Time zone' | awk '{print $3, $4}')"

# Recent Logs
echo "Recent Logs:"
dmesg | tail -n 10
