#!/bin/sh
set -eu
prefix=${SIMAVR_PREFIX:-/usr}
cc -O2 -I"$prefix/include/simavr" plant.c -o plant -L"$prefix/lib/$(cc -dumpmachine)" -lsimavr
