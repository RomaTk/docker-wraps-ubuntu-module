# docker-wraps-ubuntu-module
Implements module ubuntu for docker wraps environment.

## Usage
Add `docker-wraps-ubuntu-module` to as submodule to your project:
```bash
git submodule add https://github.com/RomaTk/docker-wraps-ubuntu-module.git modules/<name-you-like>
```

## Wraps:
- [File - general.json](./env-jsons/ubuntu/general.json)
    - `ubuntu-get-some-version` -> [ubuntu-get-some-version](./dockers/ubuntu/get-some-version/README.md)
    - `ubuntu-with-latest-packages` -> This wrap will allow to update packages in the ubuntu image.
- [File - user-work.json](./env-jsons/ubuntu/user-work.json)
    - `ubuntu-user-work` -> [ubuntu-user-work](./dockers/ubuntu/user-work/README.md)
    - `ubuntu-user-work-test` -> only for testing porposes
- [File - install.json](./env-jsons/ubuntu/install.json)
    - `ubuntu-wget-install`
    - `ubuntu-expect-install`
    - `ubuntu-jq-install`
    - `ubuntu-gnupg-install`
    - `ubuntu-iproute2-install`
    - `ubuntu-iptables-install`
    - `ubuntu-ca-certificates-install`
    - `ubuntu-curl-install`
    - `ubuntu-locales-install`
    - `ubuntu-locales-gen`
    - `ubuntu-wget-install-test` - only for testing porposes
    - `ubuntu-expect-install-test` - only for testing porposes
    - `ubuntu-jq-install-test` - only for testing porposes
    - `ubuntu-gnupg-install-test` - only for testing porposes
    - `ubuntu-iproute2-install-test` - only for testing porposes
    - `ubuntu-iptables-install-test` - only for testing porposes
    - `ubuntu-ca-certificates-install-test` - only for testing porposes
    - `ubuntu-curl-install-test` - only for testing porposes
    - `ubuntu-locales-install-test` - only for testing porposes
    - `ubuntu-locales-gen-test` - only for testing porposes

## Requirements

To use you need to have https://github.com/RomaTk/docker-wraps-backups-module.git module. This module will allow to avoid rebuilding images if they are already built.