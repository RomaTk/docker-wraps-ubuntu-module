### ubuntu-get-some-version

This wrap will allow to get specified version of ubuntu image. It also will save this image as a tar in the `modules/docker-wraps-ubuntu-module/dockers/ubuntu/get-some-version/versions`. So there are no need to download it again.

Version is specified in `build.run.before` `./env-scripts/ubuntu/get-some-version/load.sh && main "<VERSION>" "dockers/ubuntu"` if not specified it will get latest version.