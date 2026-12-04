#!/bin/bash
set -eo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(realpath "$SCRIPT_DIR/..")"
IMAGE_NAME="${IMAGE_NAME:-graspgenx:latest}"

# checkpoints (~3 GB) and gripper descriptions, where graspgenx/_setup_dependencies.py looks for them
mkdir -p "$REPO_DIR/ext"
[ -d "$REPO_DIR/ext/gripper_descriptions" ] || \
  git clone https://huggingface.co/datasets/adithyamurali/gripper_descriptions "$REPO_DIR/ext/gripper_descriptions"
[ -d "$REPO_DIR/ext/graspgenx_checkpoints" ] || \
  git clone https://huggingface.co/adithyamurali/GraspGenXModel "$REPO_DIR/ext/graspgenx_checkpoints"

docker build --file "$SCRIPT_DIR/serve.dockerfile" --tag "$IMAGE_NAME" "$SCRIPT_DIR"
