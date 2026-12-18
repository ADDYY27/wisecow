#!/bin/bash

# Application Health Checker

# Log directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_DIR="$SCRIPT_DIR/logs"
LOG_FILE="$LOG_DIR/app-health.log"

# Request timeout
TIMEOUT=10

# Create log directory
mkdir -p "$LOG_DIR"

# Display output and save logs
exec > >(tee -a "$LOG_FILE") 2>&1

echo "======================================"
echo "      APPLICATION HEALTH CHECKER"
echo "======================================"

echo "Check started at: $(date)"

# Validate URL input
URL="$1"

if [ -z "$URL" ]; then
    echo "ERROR: Please provide a URL."
    echo "Usage: ./app-health-check.sh https://example.com"
    exit 1
fi

echo "Target URL: $URL"

# Application Health Check Function
check_application() {
    echo ""
    echo "----- APPLICATION HEALTH -----"

    CURL_OUTPUT=$(curl -L -s -o /dev/null \
        -w "%{http_code} %{time_total}" \
        --connect-timeout "$TIMEOUT" \
        --max-time "$TIMEOUT" \
        "$URL")

    CURL_EXIT_CODE=$?

    HTTP_STATUS=$(echo "$CURL_OUTPUT" | awk '{print $1}')
    RESPONSE_TIME=$(echo "$CURL_OUTPUT" | awk '{print $2}')

    echo "HTTP Status Code: ${HTTP_STATUS:-000}"

    if [ "$CURL_EXIT_CODE" -eq 0 ]; then
        if [[ "$HTTP_STATUS" =~ ^2[0-9][0-9]$ ]]; then
            echo "Application Status: UP"
        else
            echo "Application Status: DOWN"
        fi

        echo "Connection: Successful"
        echo "Response Time: ${RESPONSE_TIME} seconds"

    else
        echo "Application Status: DOWN"
        echo "Connection: Failed"
        echo "Curl Exit Code: $CURL_EXIT_CODE"
        echo "Response Time: Unable to measure"
    fi
}

# Execute application health check
check_application
