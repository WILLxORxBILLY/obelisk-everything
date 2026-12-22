#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
./install.sh >/dev/null
uv sync --locked --no-editable --no-build --python 3.12 --reinstall-package obelisk-local
.venv/bin/python -I -B -m unittest discover -s tests -v
