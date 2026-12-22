#!/bin/bash
# Devops capstone - Application Log Analyzer

LOG_FILE="logs/application.log"

if [ ! -f "$LOG_FILE" ]; then
   echo "ERROR: Log file not found!"
   exit 1
fi

echo "==================================="
echo "     APPLICATION LOG REPORT" 
echo "==================================="

echo ""
echo "Total log entries:"
wc -l < "$LOG_FILE"

echo ""
echo "INFO count:"
grep -c "INFO" "$LOG_FILE"

echo ""
echo "ERROR count:"
grep -c "ERROR" "$LOG_FILE"

echo ""
echo "WARNING count:"
grep -c "WARNING" "$LOG_FILE"

echo ""
echo "Error details:"
grep "ERROR" "$LOG_FILE"


echo ""
echo "=================================="
echo "       REPORT COMPLETED"
echo "=================================="
