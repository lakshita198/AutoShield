#!/bin/bash
# AutoShield - User & Group Management

USER_FILE="/root/user_list.csv"   # CSV format: action,username,password,group

# -------- Colors --------
GREEN="\e[32m"
YELLOW="\e[33m"
RED="\e[31m"
RESET="\e[0m"

while IFS=',' read -r action username password group; do
    case $action in
        add)
            if id "$username" &>/dev/null; then
                echo -e "[${YELLOW}INFO${RESET}] User $username already exists"
            else
                useradd -m -G "$group" "$username"
                echo "$username:$password" | chpasswd
                echo -e "[${GREEN}OK${RESET}] User $username created with group $group"
            fi
            ;;
        del)
            if id "$username" &>/dev/null; then
                userdel -r "$username"
                echo -e "[${GREEN}OK${RESET}] User $username removed"
            else
                echo -e "[${RED}WARN${RESET}] User $username does not exist"
            fi
            ;;
    esac
done < "$USER_FILE"

