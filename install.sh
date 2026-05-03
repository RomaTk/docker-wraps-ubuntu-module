#!/bin/bash

function main() {
    local current_file="${BASH_SOURCE[0]}"
    local current_dir
    local mktemp_file
    
    current_dir="$(dirname "$current_file")"
    [ $? -ne 0 ] && exit 1

    cd "$current_dir" || exit 1
    [ $? -ne 0 ] && exit 1

    ln -sf "../$current_dir/dockers/ubuntu" "../../dockers/ubuntu"
    [ $? -ne 0 ] && exit 1

    ln -sf "../$current_dir/env-scripts/ubuntu" "../../env-scripts/ubuntu"
    [ $? -ne 0 ] && exit 1

    ln -sf "../$current_dir/env-jsons/ubuntu" "../../env-jsons/ubuntu"
    [ $? -ne 0 ] && exit 1

    ln -sf "../$current_dir/tests/ubuntu" "../../tests/ubuntu"
    [ $? -ne 0 ] && exit 1

    mktemp_file=$(mktemp)
    [ $? -ne 0 ] && exit 1

    for file in ../../env-jsons/ubuntu/*.json; do
        jq -s '.[0] * .[1]' "$file" "../../envs.json" > "$mktemp_file"
        [ $? -ne 0 ] && exit 1

        mv "$mktemp_file" "../../envs.json"
        [ $? -ne 0 ] && exit 1
    done
    
    rm -f "$mktemp_file"
    [ $? -ne 0 ] && exit 1

    exit 0
}