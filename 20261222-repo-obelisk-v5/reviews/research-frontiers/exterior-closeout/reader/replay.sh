#!/bin/sh
set -eu
cd "$(dirname "$0")"
compiler=${CXX:-c++}
python=${PYTHON:-python3}
"$compiler" -std=c++17 -O3 -ffp-contract=off wave.cpp -o wave
./wave 384 16 2048 > calibration.csv
"$python" reader.py --fit calibration
./wave 512 20 4096 > mid.csv
./wave 768 24 4096 > fine.csv
./wave 1024 28 4096 > finest.csv
"$python" reader.py mid fine finest
"$python" forward.py
