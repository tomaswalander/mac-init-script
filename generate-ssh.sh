#!/bin/bash
is_subscript=${1:-false}

if [ $is_subscript == false ]; then
  SCRIPT_START=$(date +%s)
fi

source utils/print.sh
source utils/prompts.sh
source utils/ssh.sh

if [ $is_subscript == false ]; then
  title "ADD NEW SSH KEYS"
  error "This script comes with absolutely no warranties."
  error "Any further usage is at own risk. ¯\_(ツ)_/¯"
  breakline 1
  promptContinue
fi

step_start "SSH"

while true; do
  ssh_additionalEmail="$(promptQuestion "Email/username to generate SSH key for, or [ENTER] to exit.")"
  case $ssh_additionalEmail in
    "" ) break;;
  esac
  generateSSH "" $ssh_additionalEmail
done

step_end
