#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
test -x "$B"
lean --version
python3 --version
python3 -B sources.py
if grep -nE '\b(sorry|admit|axiom|native_decide)\b' proof/*.lean; then exit 1; fi
for file in proof/*.lean peer/origin/*.lean peer/scan/*.lean; do
    echo "$file"
    lean -j2 -DwarningAsError=true "$file"
done
for dir in origin entropy; do
    (cd "peer/$dir"; python3 -B ../../../boundary/native.py *.obl)
done
bash cert/verify.sh
bash physical/verify.sh
bash lib/verify.sh
(cd kit
python3 -B pulse.py
python3 -B groups.py
python3 -B register.py
python3 -B capacity.py
python3 -B compile.py
python3 -B peak.py
python3 -B deploy.py
python3 -B recheck.py
python3 -B ../../boundary/native.py *.obl)
python3 -B render.py
echo 'Closure, certificates and native controls passed.'
