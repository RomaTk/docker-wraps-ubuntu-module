#!/bin/bash

./envs.sh start ubuntu-wget-install-test || exit 1
./envs.sh start ubuntu-expect-install-test || exit 2
./envs.sh start ubuntu-jq-install-test || exit 3
./envs.sh start ubuntu-gnupg-install-test || exit 4
./envs.sh start ubuntu-iproute2-install-test || exit 5
./envs.sh start ubuntu-iptables-install-test || exit 6
./envs.sh start ubuntu-ca-certificates-install-test || exit 7
./envs.sh start ubuntu-curl-install-test || exit 8
./envs.sh start ubuntu-locales-install-test || exit 9
./envs.sh start ubuntu-locales-gen-test || exit 10