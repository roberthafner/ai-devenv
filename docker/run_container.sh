#!/bin/bash

# Exit immediately if a command exits with a non-zero status
set -e

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &> /dev/null && pwd)
PROJECT_DIR=$(dirname "$SCRIPT_DIR")

set -a
source "$PROJECT_DIR/.env"
set +a

# Generate a unique name for this instance using a timestamp and a random number.
# This allows multiple instances of the container to run simultaneously without name collisions.
INSTANCE_ID=$(date +%s)-${RANDOM}
CONTAINER_NAME="na-dev-$INSTANCE_ID"

# Get the current working directory (the project root)
# We assume the script is run from the project root, or the user wants to mount the current directory.
HOST_MOUNT_DIR=$(pwd)

echo "------------------------------------------------------------"
echo "Starting new development environment instance: $CONTAINER_NAME"
echo "Mounting: $HOST_MOUNT_DIR -> /mnt/hostdir"
echo "------------------------------------------------------------"

# Check if the Docker image exists locally
if [[ "$(docker images -q $DEVENV_IMAGE_NAME 2> /dev/null)" == "" ]]; then
    echo "Error: Docker image '$DEVENV_IMAGE_NAME' not found."
    echo "Please run the build script first: ./infra/na-dev-env/build_container.sh"
    exit 1
fi

# Run the container
# -it: Interactive and TTY mode
# --rm: Automatically remove the container when the session ends
# --name: Assign the unique generated name
# -v: Mount the current project directory to the container's /mnt/hostdir
docker run -it --rm \
    --name "$CONTAINER_NAME" \
    --env-file ${PROJECT_DIR}/.env \
    -v "$HOST_MOUNT_DIR:/mnt/hostdir" \
    "$DEVENV_IMAGE_NAME"

echo "------------------------------------------------------------"
echo "Session for $CONTAINER_NAME has ended."
echo "------------------------------------------------------------"
