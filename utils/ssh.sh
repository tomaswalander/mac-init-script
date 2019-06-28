#!/bin/bash
source "$(pwd)/utils/print.sh"
source "$(pwd)/utils/prompts.sh"

getFileName() {
  local fileName="/Users/$(id -un)/.ssh/${@:-""}_id_rsa"
  echo $fileName
}

generateSSH() {
  local prefix=$1
  local email=$2
  local domain=${email#*@}
  local domainName=${domain%.*}
  local defaultKeyName=${prefix:-${domainName//./_}}
  local keyName=$(promptWithDefault "Enter key name" $defaultKeyName)
  local fileName=$(getFileName $keyName)
  ssh-keygen -f ${fileName} -t rsa -b 4096 -C "${email}"
}
