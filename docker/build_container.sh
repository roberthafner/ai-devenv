#!/bin/bash

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &> /dev/null && pwd)
PROJECT_DIR=$(dirname "$SCRIPT_DIR")

set -e

echo $PROJECT_DIR/.env
set -a
source "$PROJECT_DIR/.env"
set +a

# Exit immediately if a command exits with a non-zero status
set -e

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &> /dev/null && pwd)
NA_DEV_ENV_DIR=$(dirname "$SCRIPT_DIR")
PROJECT_DIR=$(dirname "$NA_DEV_ENV_DIR")

# Define the Dockerfile path
DOCKERFILE_PATH="${SCRIPT_DIR}/Dockerfile"

echo "Starting build process for $DEVENV_IMAGE_NAME..."

# Check if the Dockerfile exists
if [ ! -f "$DOCKERFILE_PATH" ]; then
    echo "Error: Dockerfile not found at $DOCKERFILE_PATH"
    exit 1
fi

# Build the Docker image
echo "Building Docker image: $DEVENV_IMAGE_NAME from $DOCKERFILE_PATH"
docker build -t "$DEVENV_IMAGE_NAME" -f "$DOCKERFILE_PATH" ${SCRIPT_DIR}

if [ $? -eq 0 ]; then
    echo "-------------------------------------------------------"
    echo "Build Successful!"
    echo "You can run your development environment using:"
    echo "./infra/na-dev-env/run_container.sh"
    echo "-------------------------------------------------------"
else
    echo "Build Failed!"
    exit 1
fi
