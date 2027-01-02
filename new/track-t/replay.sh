#!/bin/sh
# From new/track-t or inside the unpacked track-t directory
set -eu
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1 SOURCE_DATE_EPOCH=1798848000
if [ -f SHA256SUMS ]; then sha256sum -c SHA256SUMS; fi
python3 certify.py
python3 independent.py
python3 rational.py "$@"
python3 arena.py "$@"
python3 noise.py "$@"
python3 plots.py
python3 test_atlas.py
lean Components.lean
if [ -d snapshot/everything ]; then repo=.; else repo=../..; fi
python3 exchange/two.py "$@"
python3 exchange/persistence.py "$@"
python3 exchange/decode.py "$@"
python3 exchange/window.py "$@"
python3 exchange/cycles.py "$@"
python3 exchange/native.py "$@"
python3 exchange/plate.py "$@"
python3 exchange/test_atlas.py
lean exchange/Exchange.lean
python3 passive/test_unit.py "$@"
python3 passive/test_wall.py "$@"
python3 passive/prefix.py "$@"
python3 passive/tower.py
python3 passive/transfer.py "$@"
python3 passive/layers.py
python3 passive/triple.py
python3 passive/pair.py
python3 passive/impulse.py
python3 passive/residual.py
python3 passive/check_residual.py
python3 passive/boundary.py
python3 passive/check_boundary.py
python3 passive/boundary_fixture.py
python3 passive/tail.py
python3 passive/pulse.py
python3 passive/dyadic.py
python3 passive/carry.py "$@"
python3 passive/lastbits.py "$@"
python3 passive/residue.py "$@"
python3 passive/recovery.py "$@"
python3 passive/period.py "$@"
python3 passive/repair.py "$@"
python3 passive/slowbasis.py "$@"
python3 passive/mirror.py "$@"
python3 passive/precision.py "$@"
python3 passive/check_sharp.py "$@"
python3 passive/reveal.py "$@"
python3 passive/quotient.py "$@"
python3 passive/digits.py "$@"
python3 passive/wedge.py "$@"
python3 passive/lift.py "$@"
python3 passive/line.py "$@"
python3 passive/prime.py "$@"
lean passive/Passive.lean
lean passive/Loop.lean
lean passive/Prime.lean
lean passive/Composite.lean
lean passive/Residual.lean
lean passive/Boundary.lean
python3 passive/plate.py
python3 passive/test_atlas.py
sh native.sh "$repo" "$(mktemp -d "$PWD/.runtime.XXXXXXXX")"
