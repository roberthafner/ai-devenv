#!/bin/bash

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &> /dev/null && pwd)
PROJECT_DIR=$(dirname "$SCRIPT_DIR")

set -a
source "$PROJECT_DIR/.env"
set +a

ollama stop ${OLLAMA_MODEL}
