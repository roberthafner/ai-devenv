#!/bin/bash

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &> /dev/null && pwd)
PROJECT_DIR=$(dirname "$SCRIPT_DIR")

set -e

set -a
source "$PROJECT_DIR/.env"
set +a

ollama run ${OLLAMA_MODEL} ""
