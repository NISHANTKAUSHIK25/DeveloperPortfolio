#!/bin/bash

echo "===== SYSTEM INFORMATION REPORT ====="
echo "Name: Nishant Kaushik"
echo "Roll Number: 2601730269"
echo "College: K.R. Mangalam University"
echo "Course: B.Tech CSE (AI & ML)"
echo "Date: $(date)"

echo
echo "===== CPU INFORMATION ====="
lscpu | grep -E "Model name|^CPU\(s\):"

echo
echo "===== MEMORY INFORMATION ====="
free -h
echo "Total Memory: $(free -h | awk '/Mem:/ {print $2}')"
echo "Used Memory: $(free -h | awk '/Mem:/ {print $3}')"

echo
echo "===== TOP 3 CPU PROCESSES ====="
ps -eo pid,comm,%cpu --sort=-%cpu | head -4

echo
echo "Report generated successfully."
