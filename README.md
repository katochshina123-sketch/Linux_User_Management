Automated User Management Script

A robust shell script designed to automate user and group administration, permission management, logging, and activity reporting in a Linux environment.

📋 Project Overview

Managing users, groups, and access controls manually on Linux systems can be repetitive and prone to human error. This project provides an interactive, menu-driven Bash script to streamline administrative tasks, enforce password policies, maintain audit logs, and generate user activity reports.

✨ Key Features

User & Group Management: Automate the creation, modification, and deletion of Linux users and groups (useradd, groupadd, userdel, groupdel).
Password Policies & Security: Enforce password assignments and security standards (passwd, chage).
Access Control: Easily configure file and directory ownership and permissions (chmod, chown).
Audit Logging: Automatically record all administrative actions to system logs using logger.
Activity Reporting: Generate on-demand reports detailing active sessions and login history (who, last).
Interactive Interface: User-friendly menu-based CLI with built-in error handling and optional email notifications.

🛠️ Prerequisites
Operating System: Any standard Linux distribution (e.g., Ubuntu, Debian, CentOS, RHEL) — can be run locally or on a VirtualBox VM.
Privileges: root or sudo administrative access is required to execute user and permission management commands.
Shell: Bash (/bin/bash)
Optional: Mail utility (mailutils or postfix) configured if using email notifications.


📖 Usage
Once launched, the script presents an interactive menu allowing you to select from the following operations:
Create a New User — Prompts for username, assigns default/custom group, and sets an initial password.
Delete a User — Safely removes a user account and optionally cleans up their home directory.
Create / Manage Groups — Creates new groups or adds existing users to specified groups.
Set Password Policies — Updates user passwords and enforces expiration rules.
Manage File Permissions — Modifies ownership (chown) and read/write/execute permissions (chmod) for target files or directories.
Generate Activity Report — Outputs current logged-in users (who) and recent login history (last) to a timestamped report file.
Exit — Closes the utility.

📊 Logging & Reporting
System Logs: All actions performed through the script are logged via the logger utility and can be viewed in /var/log/syslog or /var/log/messages (or via journalctl).
Activity Reports: Generated reports provide a snapshot of user login history and active sessions for auditing purposes.

🗺️ Project Roadmap & Implementation Phases
Phase 1: Environment Setup — Configure Linux environment (VirtualBox) with sudo privileges.
Phase 2: Core Scripting — Implement user/group creation, password management, and permission controls.
Phase 3: Logging & Reporting — Integrate logger for audit trails and who/last for reporting.
Phase 4: Enhancements — Add menu-driven UI, input validation/error handling, and email alerts.


Contributors
Shina Katoch
Shwet Diwedi
Soumya Ranjan

💿Acknowledgment
L&T EduTech provided the needed coursework for this group project.
