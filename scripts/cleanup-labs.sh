#!/usr/bin/env bash
# Deletes every resource group tagged purpose=lab
set -euo pipefail
groups=$(az group list --tag purpose=lab --query "[].name" -o tsv)
if [ -z "$groups" ]; then echo "Nothing to delete"; exit 0; fi
for g in $groups; do
  echo "Deleting $g"
  az group delete --name "$g" --yes --no-wait
done