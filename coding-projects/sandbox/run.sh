#!/bin/bash

IMAGE_NAME="my-dev-sandbox"
CLAUDE_VOLUME="claude-config"

build() {
    docker build -t $IMAGE_NAME .
}

run() {
   PROJECT_PATH=$(realpath "$1")

   if [ -z "$PROJECT_PATH" ]; then
    echo "Usage: ./run.sh run <project-path>"
    exit 1
   fi 

   # Create volume if it doesn't exist
   docker volume inspect $CLAUDE_VOLUME >/dev/null 2>&1 || \
   docker volume create $CLAUDE_VOLUME

   docker run -it \
    --rm \
    --name sandbox-dev \
    -v "$PROJECT_PATH":/workspace \
    -v ~/.config/claude:/home/dev/.config/claude:ro \
    -p 3000:3000 \
    --memory=4g \
    --cpus=2 \
    $IMAGE_NAME
}

shell() {
    docker exec -it sandbox-dev bash
}

case "$1" in
  build)
    build
    ;;
  run)
    run "$2"
    ;;
  shell)
    shell
    ;;
  *)
    echo "Usage:"
    echo "  ./run.sh build"
    echo "  ./run.sh run <project-path>"
    echo "  ./run.sh shell"
    ;;
esac



