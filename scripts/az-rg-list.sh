#! /bin/bash

show_all_flag=$1

default_groups=(
  "DefaultResourceGroup-WEU"
  "NetworkWatcherRG"
)

found_groups=$(az group list | jq '.[].name' | xargs -n1)

groups=()
for group in $found_groups; do
  if [[ ! "${default_groups[*]}" =~ "${group}" ]] || [[ "${show_all_flag}" == "--all" ]]  || [[ "${show_all_flag}" == "-a" ]]; then
    echo $group
  fi
done