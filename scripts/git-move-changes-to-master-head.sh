#! /bin/bash

branch_name="wip/$(date +%Y/%m/%d_T_%H%M%S)"

git checkout -b "$branch_name"

git branch -D master

git checkout master

git pull

git checkout "$branch_name"

git rebase master

git checkout master

git merge "$branch_name"

git branch -D "$branch_name"
