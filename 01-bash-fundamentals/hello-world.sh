#!/bin/bash
# =============================================================
# Script      : hello-world.sh
# Description : First Bash script. Prints a greeting and basic
#               information about the current user and system.
# Usage       : ./hello-world.sh
# Requires    : bash (pre-installed on Kali Linux)
# Author      : Mithlesh Rana
# =============================================================

# Error handling: make sure the script is running under bash
if [ -z "${BASH_VERSION:-}" ]; then
    echo "Error: please run this script with bash" >&2
    exit 1
fi

echo "Hello, World!"
echo "Welcome to Bash Scripting - Zero to Advanced"
echo "User : $(whoami)"
echo "Date : $(date)"
echo "Bash : ${BASH_VERSION}"
