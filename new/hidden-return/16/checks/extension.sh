#!/bin/sh
set -eu
export PYTHONPATH=.
python3 order.py
sh checks/order.sh "$1"
python3 checks/invert.py "$1"
python3 checks/orders.py "$1"
