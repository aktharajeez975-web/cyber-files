
#!/bin/bash

echo "===== DISK CLEANER ====="
echo "Searching for files larger than 100 MB..."

mapfile -d '' -t files < <(
    find "$HOME" -type f -size +100M -print0 2>/dev/null
)

if [[ ${#files[@]} -eq 0 ]]; then
    echo "No large files found."
    exit 0
fi

echo "Large files found:"

for file in "${files[@]}"
do
    du -h -- "$file"
done

echo "Total large files: ${#files[@]}"

read -rp "Do you want to clean these files? (y/n): " choice

if [[ "$choice" == "y" ]]; then

    for file in "${files[@]}"
    do
        printf 'Delete %q? (y/n): ' "$file"
        read -r confirm

        if [[ "$confirm" == "y" ]]; then
            if rm -- "$file"; then
                echo "File deleted successfully!"
            else
                echo "Failed to delete file!"
            fi
        else
            echo "File skipped."
        fi
    done

else
    echo "Cleaning cancelled."
fi

echo "Disk cleaning completed."
