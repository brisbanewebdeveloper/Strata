#!/bin/bash

set -e

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

# Validate before stopping the running service. Compose reads .env in this directory.
# docker compose -f compose.yaml -f compose.huihui.yaml config --quiet
# No need to do according to GPT
# ocker compose -f compose.inkling.yaml config --quiet

docker compose -f compose.yaml -f compose.huihui.yaml stop
docker compose -f compose.inkling.yaml stop
