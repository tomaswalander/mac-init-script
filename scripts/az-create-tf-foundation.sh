#!/bin/bash
groupName=$1
shift
tags=${@/"--tags"/""}

name=${groupName/"rg-"/""}
derivedStorageAccountName=${name//"-"/""}

storageAccountName="st${derivedStorageAccountName}tf"
containerName="tfstate"
location="westeurope"

az group create -n $groupName --location $location --tags $tags
az storage account create --location $location --name ${storageAccountName} --resource-group $groupName --sku Standard_LRS --tags $tags
az storage container create --account-name $storageAccountName --name $containerName
