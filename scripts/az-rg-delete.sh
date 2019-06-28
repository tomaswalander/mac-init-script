#! /bin/bash

prevDir=$(pwd)
cd $CONFIG_DIR
source "$CONFIG_DIR/utils/prompts.sh"

input=$1

groupNames=()
if [ "$input" == "--prompt" ]; then
  existingGroups=($(az-rg-list))
  for g in "${existingGroups[@]}"; do
    yn=$(promptYesNo "Do you want to delete the resource group: '$g'?")
    if [ "$yn" == "y" ]; then
      groupNames+=($g)
    fi
  done
else
  groupNames+=($input)
fi

for value in "${groupNames[@]}"; do
  echo "Deleting resource group $value and everything therein."
  if [ "$input" == "--prompt" ]; then
    az group delete -y --no-wait --resource-group $value
  else
    az group delete --resource-group $value
  fi
done
