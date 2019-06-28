#!/bin/bash
source "$(pwd)/utils/print.sh"

brewInstall() {
  local program=$1
  if brew list --versions $program > /dev/null; then
    info "$program already installed"
  else
    info "Installing ${program}"
    brew install $program >> /dev/null
    success "Installed $program"
  fi
}

brewCaskInstall() {
  local program=$1
  if brew list --cask --versions $program > /dev/null; then
    info "$program already installed"
  else
    brew install --cask $program >> /dev/null
    success "Installed $program"
  fi
}

getAppsFromFile() {
  local apps=()
  local count=0
  while read LINE; do
    app=$(echo $LINE | cut -d'#' -f 1 | xargs)
    apps[$count]=$app
    count=$(($count+1))
  done < "${PWD}/$1"
  echo "${apps[*]}"
}