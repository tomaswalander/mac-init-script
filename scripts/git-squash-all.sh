#! /bin/bash

commitId=$1
message=$@

git reset --soft $commitId

git add --all

git commit -m $message
