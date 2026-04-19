#!/bin/bash

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &> /dev/null && pwd)
PROJECT_DIR=$(dirname "$SCRIPT_DIR")

set -e

echo PROJECT_DIR=$PROJECT_DIR
set -a
source "$PROJECT_DIR/.env"
set +a

# Override ANTHROPIC_BASE_URL to use localhost
export ANTHROPIC_BASE_URL=http://${OLLAMA_HOST}:${OLLAMA_PORT}

claude --model ${OLLAMA_MODEL} -- --verbose
