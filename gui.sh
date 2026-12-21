#!/bin/sh
echo "Open http://localhost:3001 once the server is ready. Press Ctrl-C to stop."
exec docker run --rm -it --platform linux/amd64 -p 127.0.0.1:3001:3001 -e LANG=C.UTF-8 -v "$PWD:/work" tamarin interactive --interface='*4' ./src