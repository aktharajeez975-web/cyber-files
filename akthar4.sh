#!/bin/bash

echo "===== WEBSITE CHECKER ====="

read -rp "Enter website URL: " website

if [[ -z "$website" ]]; then
    echo "Please enter a website!"
    exit 1
fi

if [[ "$website" != http://* && "$website" != https://* ]]; then
    website="https://$website"
fi

result=$(curl -s -L \
    --proto '=http,https' \
    --proto-redir '=http,https' \
    --connect-timeout 5 \
    --max-time 15 \
    -o /dev/null \
    -w "%{http_code} %{time_total}" \
    -- "$website")

status=$?

if [[ "$status" -eq 0 ]]; then

    read -r code time <<< "$result"

    echo "Website: $website"
    echo "Status: ONLINE"
    echo "HTTP Status Code: $code"
    echo "Response Time: $time seconds"

else
    echo "Website: $website"
    echo "Status: OFFLINE OR UNREACHABLE"
    echo "Connection failed!"
fi
