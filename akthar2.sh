#!/bin/bash

echo "===== USER MANAGER ====="
echo "1. Create New User"
echo "2. Delete User"
echo "3. List All Users"
echo "4. Exit"

read -rp "Enter your choice: " choice

case "$choice" in

    1)
        read -rp "Enter new username: " username

        if [[ ! "$username" =~ ^[a-z_][a-z0-9_-]*$ ]]; then
            echo "Invalid username!"
        elif id "$username" &>/dev/null; then
            echo "User already exists!"
        elif sudo useradd -m "$username"; then
            echo "User created successfully!"
            sudo passwd "$username"
        else
            echo "Failed to create user!"
        fi
        ;;

    2)
        read -rp "Enter username to delete: " username

        if [[ ! "$username" =~ ^[a-z_][a-z0-9_-]*$ ]]; then
            echo "Invalid username!"
        elif ! id "$username" &>/dev/null; then
            echo "User does not exist!"
        elif [[ $(id -u "$username") -lt 1000 || "$username" == "$(id -un)" ]]; then
            echo "Protected user cannot be deleted!"
        else
            read -rp "Confirm deletion (y/n): " confirm

            if [[ "$confirm" == "y" ]]; then
                if sudo userdel "$username"; then
                    echo "User deleted successfully!"
                else
                    echo "Failed to delete user!"
                fi
            fi
        fi
        ;;

    3)
        echo "Available Users:"
        cut -d: -f1 /etc/passwd
        ;;

    4)
        echo "Exiting User Manager..."
        ;;

    *)
        echo "Invalid choice!"
        ;;
esac
