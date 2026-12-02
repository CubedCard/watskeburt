#!/usr/bin/env bash

branches=$(git branch --format='%(refname:short)')
user=$(git config user.name)

while IFS= read -r line; do
    echo "...$line..."
done <<<"$branches"

while IFS= read -r line; do
    git cherry -v main $line
done <<<"$branches"

while IFS= read -r line; do
    git log --author="$user"
done <<<"$branches"
