#!/bin/bash

function main {
    local current_file="${BASH_SOURCE[0]}"
    local current_dir=$(dirname "$current_file")
    [ $? -ne 0 ] && exit 1

    # Load latest ubuntu version
    (./envs.sh start ubuntu-with-latest-package) || exit 2

    # Install
    (source "$current_dir/install.sh" && main) || exit 3

    # User work
    (./envs.sh start ubuntu-user-work-test) || exit 4

    exit 0
}

(main)
exit $?