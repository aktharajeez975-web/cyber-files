#!/bin/bash

VPN="wg0"

echo "===== AUTO VPN STARTER ====="
echo "1. Connect VPN"
echo "2. Disconnect VPN"
echo "3. Show My IP"
echo "4. Exit"

read -rp "Enter your choice: " choice

case "$choice" in

    1)
        echo "Connecting to VPN..."

        if sudo wg-quick up "$VPN"; then
            echo "VPN connected successfully!"
        else
            echo "VPN connection failed!"
        fi
        ;;

    2)
        echo "Disconnecting VPN..."

        if sudo wg-quick down "$VPN"; then
            echo "VPN disconnected successfully!"
        else
            echo "VPN disconnection failed!"
        fi
        ;;

    3)
        echo "Checking public IP address..."

        if ip_address=$(curl -fsS --max-time 10 https://api.ipify.org); then
            echo "Your Public IP: $ip_address"
        else
            echo "Unable to retrieve IP address!"
        fi
        ;;

    4)
        echo "Exiting VPN Manager..."
        ;;

    *)
        echo "Invalid choice!"
        ;;
esac

