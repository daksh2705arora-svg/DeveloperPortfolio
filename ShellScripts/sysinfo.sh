#!/bin/bash

echo "================================"
echo "       SYSTEM INFORMATION"
echo "================================"

echo ""
echo "Date and Time:"
date

echo ""
echo "Hostname:"
hostname

echo ""
echo "Operating System:"
cat /etc/os-release | grep PRETTY_NAME

echo ""
echo "Kernel Version:"
uname -r

echo ""
echo "CPU Information:"
lscpu | grep -E "Model name|CPU\(s\):"

echo ""
echo "Memory Information:"
free -h

echo ""
echo "Disk Usage:"
df -h /

echo ""
echo "================================"
echo "   SYSTEM INFORMATION COMPLETE"
echo "================================"
