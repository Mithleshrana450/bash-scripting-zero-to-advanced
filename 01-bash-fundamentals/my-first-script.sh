#!/bin/bash
# =============================================================
# Script      : my-first-script.sh
# Description : Prints my name, course, username, date and
#               current folder.
# Usage       : chmod +x my-first-script.sh && ./my-first-script.sh
# Author      : Mithlesh Rana
# =============================================================

echo "Name: Mithlesh Rana"
echo "User: $(whoami)"
echo "Course: BCA Cybersecurity"
echo "Current Date: $(date)"
echo "Current Folder: $(pwd)"
