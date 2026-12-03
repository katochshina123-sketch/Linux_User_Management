
LOG_FILE="user_mgmt.log"

log_msg() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$LOG_FILE"
    logger "user_mgmt: $1"
}

while true
do
    echo ""
    echo "LINUX USER MANAGEMENT MENU"
    echo "1. Create user"
    echo "2. Delete user"
    echo "3. Create group"
    echo "4. Set file permissions & check (ls -l)"
    echo "5. Show system & log report"
    echo "6. Search log with grep"
    echo "7. Exit"
    read -p "Enter your choice: " choice

    case "$choice" in
           1)
    read -p "Enter username to create: " username
    if id "$username" >/dev/null 2>&1; then
        echo "Error: User '$username' already exists."
        log_msg "FAILED: User '$username' already exists"
    else
        if useradd -m "$username"; then
            passwd "$username"
            echo "User '$username' created with home directory."
            log_msg "SUCCESS: Created user '$username'"
        else
            echo "Error: Could not create user '$username'."
            log_msg "FAILED: Could not create user '$username'"
        fi
    fi
    ;;
  2)
            read -p "Enter username to delete: " username
            if id "$username" &>/dev/null; then
                userdel -r "$username"
                echo "User '$username' and home directory removed."
                log_msg "SUCCESS: Deleted user '$username'"
            else
                echo "Error: User '$username' does not exist."
                log_msg "FAILED: Tried to delete missing user '$username'"
            fi
            ;;
        3)
            read -p "Enter group name: " groupname
            groupadd "$groupname"
            if [ $? -eq 0 ]; then
                echo "Group '$groupname' created."
                log_msg "SUCCESS: Created group '$groupname'"
            else
                echo "Error: Could not create group '$groupname'."
                log_msg "FAILED: Group creation for '$groupname'"
            fi
            ;;
        4)
            read -p "Enter target file or path: " target
            if [ -e "$target" ]; then
                read -p "Enter permissions (e.g., 755 or 644): " perms
                read -p "Enter new owner username: " owner
                chmod "$perms" "$target"
                chown "$owner" "$target"
                echo "Updated permissions and owner:"
                ls -ld "$target"
                log_msg "UPDATED: '$target' -> perms=$perms, owner=$owner"
            else
                echo "Error: '$target' not found."
                log_msg "FAILED: Target '$target' not found"
            fi
            ;;
        5)
            echo "--- Currently Logged-In Users (who) ---"
            who
            echo "--- Recent Logins (last -n 5) ---"
            last -n 5
            echo "--- Network Interfaces (ip addr show) ---"
            ip addr show | grep "inet "
            if [ -f "$LOG_FILE" ]; then
                echo "--- Total Log Lines (wc -l): $(wc -l < "$LOG_FILE") ---"
                cat "$LOG_FILE"
            else
                echo "No log file found yet."
            fi
            ;;
        6)
            read -p "Enter search keyword for log (grep): " pattern
            if [ -f "$LOG_FILE" ]; then
                grep -i "$pattern" "$LOG_FILE"
            else
                echo "No log file found yet."
            fi
            ;;
        7)
            echo "Exiting script."
            log_msg "INFO: Script exited"
            exit 0
            ;;
        *)
            echo "Invalid option. Please enter 1 to 7."
            ;;
    esac
done
