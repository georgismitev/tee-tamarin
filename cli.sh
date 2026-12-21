#!/usr/bin/env bash
docker run --rm -it --platform linux/amd64 -e LANG=C.UTF-8 -v "$PWD:/work" tamarin "$@"