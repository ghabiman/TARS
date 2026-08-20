#!/usr/bin/env bash
# Installs uv (https://docs.astral.sh/uv/), the Python package and project
# manager from Astral, if it isn't already available on PATH.
set -euo pipefail

if command -v uv >/dev/null 2>&1; then
    echo "uv is already installed: $(uv --version)"
    exit 0
fi

echo "Installing uv..."
curl -LsSf https://astral.sh/uv/install.sh | sh

echo "uv installed successfully."
