#! /bin/bash

prevDir=$(pwd)
branches=($(git branch -l | tr '*' ' '))

cd $CONFIG_DIR
source "$CONFIG_DIR/utils/prompts.sh"

cd $prevDir

for branch in "${branches[@]}"; do
    echo "";
    yn=$(promptYesNo "Do you want to delete the branch '$branch'?")
    if [ "$yn" == "y" ]; then
        git branch -D $branch  >> /dev/null;
    fi
done
echo "";