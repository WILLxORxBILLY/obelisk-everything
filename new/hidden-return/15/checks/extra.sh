#!/bin/sh
set -eu
export PYTHONPATH=. PYTHONDONTWRITEBYTECODE=1
lean -j1 -DwarningAsError=true source/Acquisition.lean >proof/Acquisition.log
test "$(grep -c 'axioms' proof/Acquisition.log)" = 6
echo "Pinned acquisition proof, 6 checked"
python3 checks/details.py
python3 cutoff.py
