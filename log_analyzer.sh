#!/bin/bash

LOG_FILE="syslog"
REPORT_FILE="log_report.txt"

echo "Log Analysis Report - $(date)" > $REPORT_FILE
echo "------------------------------" >> $REPORT_FILE

# Find ERROR messages
echo "ERROR Messages:" >> $REPORT_FILE
grep -i "error" $LOG_FILE >> $REPORT_FILE

# Find WARNING messages
echo "" >> $REPORT_FILE
echo "WARNING Messages:" >> $REPORT_FILE
grep -i "warning" $LOG_FILE >> $REPORT_FILE

# Count errors and warnings using awk
echo "" >> $REPORT_FILE
echo "Summary:" >> $REPORT_FILE
echo "Total Errors:" >> $REPORT_FILE
grep -i "error" $LOG_FILE | awk 'END {print NR}' >> $REPORT_FILE

echo "Total Warnings:" >> $REPORT_FILE
grep -i "warning" $LOG_FILE | awk 'END {print NR}' >> $REPORT_FILE

echo "Report saved to $REPORT_FILE"
