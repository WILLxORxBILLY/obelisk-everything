#!/bin/sh
set -eu
lean -j1 -DwarningAsError=true proof/Face.lean >proof/Face.log
test "$(grep -c 'axioms' proof/Face.log)" = 4
if grep -En 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/Face.*; then exit 1; fi
echo 'Face 4 checked'
python3 face.py
