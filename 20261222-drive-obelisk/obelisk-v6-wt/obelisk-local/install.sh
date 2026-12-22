#!/bin/sh
set -eu
umask 077
cd "$(dirname "$0")"
root="$(pwd -P)"
if [ -L .runtime ]; then echo 'Refusing a symlink for the runtime.' >&2; exit 1; fi
# No package installation or code downloads at Claude startup.
UV_PROJECT_ENVIRONMENT="$root/.runtime" uv sync --locked --no-dev --no-editable --no-build --managed-python --python 3.12 --reinstall-package obelisk-local
.runtime/bin/python -I -B scripts/prepare_lean.py
.runtime/bin/python -I -B scripts/configure.py
./obelisk run < examples/recovery.json
