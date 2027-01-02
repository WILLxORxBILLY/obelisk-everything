#!/bin/sh
set -eu
cd "$(dirname "$0")"
python3 -B prove.py
python3 -B replay.py
