#! /bin/bash

prevDir=$(pwd)
cd $CONFIG_DIR
source "$CONFIG_DIR/utils/prompts.sh"

echo ""
echo "Looking for soft deleted key vaults..."
echo ""

deletedKeyvaults=$(az keyvault list-deleted | jq '.[].name')

for keyvault in ${deletedKeyvaults[@]}; do
  keyvaultName=$(echo $keyvault | drop-quotes)
  yn=$(promptYesNo "Do you want to purge the keyvault: '$keyvaultName'?")
  if [ "$yn" == "y" ]; then
    echo "Purging keyvault: '$keyvaultName'"
    az keyvault purge -n $keyvaultName
    echo "Purged keyvault: '$keyvaultName'"
  fi
  echo ""
done

echo "Done."
echo ""

cd $prevDir