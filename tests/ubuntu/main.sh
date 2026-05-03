#!/bin/bash

function main {
    local current_file="${BASH_SOURCE[0]}"
    local current_dir=$(dirname "$current_file")
    [ $? -ne 0 ] && exit 1

    # Install
    (source "$current_dir/install.sh" && main) || exit 2

    # User work
    (./envs.sh start ubuntu-user-work-test) || exit 3

    exit 0
}

(main)
exit $?