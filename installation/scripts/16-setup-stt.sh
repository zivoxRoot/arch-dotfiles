#!/usr/bin/env bash

# Download the STT model

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
. "$REPO/installation/common.sh"

set -euo pipefail

MODEL_PATH="https://huggingface.co/ggerganov/whisper.cpp/resolve/main"
MODEL_NAME="ggml-small-q5_1.bin"
TARGET_DIR="$HOME/.local/state/dotfiles/stt-models"

mkdir -p "$TARGET_DIR"

if [[ -f "$TARGET_DIR/$MODEL_NAME" ]]; then
  info "Model $MODEL_NAME already installed"
else
  info "Model $MODEL_NAME not installed yet, downloading it"
  if wget "$MODEL_PATH/$MODEL_NAME" >/dev/null >/dev/null 2>&q; then
    mv "$MODEL_NAME" "$TARGET_DIR/$MODEL_NAME"
    ok "Model $MODEL_NAME downloaded and installed"
  else
    die "Model $MODEL_NAME could not get download"
  fi
fi
