#!/bin/bash

# 1. Header with Name, Roll Number, and Current Date
echo "============================================================"
echo "                  SYSTEM INFORMATION REPORT                 "
echo "============================================================"
echo "Name        : Mohammed Suhail Khan"
echo "Roll Number : 2601010029"
echo "Date        : $(date)"
echo "------------------------------------------------------------"

# 2. CPU Model and Number of Cores (using lscpu)
CPU_MODEL=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2}')
CPU_CORES=$(lscpu | awk -F: '/^CPU\(s\):/ {gsub(/^[ \t]+/, "", $2); print $2}')
echo "CPU Model   : $CPU_MODEL"
echo "CPU Cores   : $CPU_CORES"
echo "------------------------------------------------------------"

# 3. Total and Used Memory (using free -h and awk)
MEM_TOTAL=$(free -h | awk '/^Mem:/ {print $2}')
MEM_USED=$(free -h | awk '/^Mem:/ {print $3}')
echo "Total RAM   : $MEM_TOTAL"
echo "Used RAM    : $MEM_USED"
echo "------------------------------------------------------------"

# 4. Top 3 Processes by CPU Usage (using ps, sort, head)
echo "Top 3 Processes by CPU Usage:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4
echo "------------------------------------------------------------"

# 5. Footer
echo "Report generated successfully."
echo "============================================================"
