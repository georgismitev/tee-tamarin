#!/usr/bin/env bash
docker run --rm -it --platform linux/amd64 -p 3001:3001 -v "$PWD:/work" tamarin "$@"