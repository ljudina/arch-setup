#!/bin/zsh

trash_count=$(trash-list | wc -l)

echo -n '{"text": "'$trash_count'", "tooltip": "'
IFS=$'\n'
for l in $(trash-list)
do
    [[ -n "$l" ]] && print -n "\\\n$l"
done
echo -n '"}'
