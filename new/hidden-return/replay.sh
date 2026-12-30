#!/bin/sh
# Usage from this directory in the historical repository. Argument is a fresh absolute scratch path.
set -eu
case "${1-}" in /*) ;; *) echo 'Pass a fresh absolute scratch directory.' >&2; exit 1;; esac
mkdir "$1"
export PYTHONDONTWRITEBYTECODE=1
export LC_ALL=C.UTF-8
lean --version | grep 'version 4.36.0'
rustc --version
cargo --version
python3 --version
sh checks/prepare.sh "$1" >checks/dependencies.log 2>&1
sh checks/run.sh "$1" >checks/run.log
cat checks/run.log
