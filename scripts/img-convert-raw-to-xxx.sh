#! /bin/bash

format=$1
shift
image=$1
shift
args=$@

echo $image
echo $format
echo "${args[@]}"

