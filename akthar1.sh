#!/bin/bash

echo "===== PASSWORD GENERATOR ====="

read -rp "Enter password length (12-1024): " length

if [[ ! "$length" =~ ^[0-9]{1,4}$ ]]; then
    echo "Invalid password length!"
    exit 1
fi

length=$((10#$length))

if (( length < 12 || length > 1024 )); then
    echo "Enter a length between 12 and 1024."
    exit 1
fi

while true
do
    password=$(LC_ALL=C tr -dc 'A-Za-z0-9!@#$%^&*()_+=?' < /dev/urandom | head -c "$length")

    if [[ "$password" =~ [A-Z] && "$password" =~ [a-z] && "$password" =~ [0-9] && "$password" =~ [^a-zA-Z0-9] ]]; then
        break
    fi
done

echo "Generated Password: $password"
echo "Password generated successfully!"
