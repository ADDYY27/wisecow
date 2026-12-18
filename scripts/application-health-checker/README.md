# Application Health Checker

## Overview

A Bash-based application monitoring script that checks whether a web application is reachable and responding successfully. It captures the HTTP status code, connection status, and response time, and stores monitoring output in a log file.

## Features

- HTTP status code monitoring
- Application availability detection
- Response time measurement
- Connection failure detection
- Configurable request timeout
- URL input validation
- Automatic logging

## Requirements

- Ubuntu/Linux
- Bash
- curl
- coreutils

## Configuration

Request timeout: 10 seconds.

## Run the Script

Make the script executable:

    chmod +x app-health-check.sh

Run with a target URL:

    ./app-health-check.sh https://example.com

## Log File

Monitoring output is stored in:

    logs/app-health.log

View recent logs:

    tail -20 logs/app-health.log

## Validation

Check Bash syntax:

    bash -n app-health-check.sh

Test with a valid URL:

    ./app-health-check.sh https://example.com

Test with an invalid domain:

    ./app-health-check.sh https://this-domain-does-not-exist-12345.com

Run without a URL to verify input validation:

    ./app-health-check.sh
