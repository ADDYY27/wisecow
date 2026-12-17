# System Health Monitoring Script

## Overview
A Bash-based system monitoring script that checks CPU, memory, and disk usage, identifies the top 5 CPU-consuming processes, and saves monitoring output to a log file.

## Features
- CPU usage monitoring
- Memory usage monitoring
- Root disk usage monitoring
- Warning and critical thresholds
- Top 5 CPU-consuming processes
- Automatic logging

## Requirements
- Ubuntu/Linux
- Bash
- procps
- sysstat
- coreutils

## Thresholds

| Resource | Warning | Critical |
|----------|---------|----------|
| CPU | 70% | 90% |
| Memory | 70% | 90% |
| Disk | 70% | 90% |

## Run the Script

    chmod +x system-health.sh
    ./system-health.sh

## Log File

Monitoring output is stored in:

    logs/system-health.log

View recent logs:

    tail -20 logs/system-health.log

## Validation

Check Bash syntax:

    bash -n system-health.sh

Warning and critical threshold conditions were tested using simulated CPU usage values.
