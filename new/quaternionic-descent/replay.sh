#!/bin/sh
# Run from this directory. Only the scratch directory is used for generated output.
set -eu
export PYTHONDONTWRITEBYTECODE=1
work=${1:?give a new absolute scratch directory}
case "$work" in /*) ;; *) echo 'Use an absolute scratch directory.' >&2; exit 2;; esac
mkdir "$work"
python3 --version
node --version
lean --version
g++ --version | head -1
for f in ../joint-acquisition-frontier/quaternionic-global-anomaly-check.js \
         ../joint-acquisition-frontier/quaternionic-native-census.js \
         ../joint-acquisition-frontier/quaternionic-native-tomography-check.js
do node "$f"; done > "$work/pinned.log"
cmp pinned.log "$work/pinned.log"
echo 'Pinned JavaScript replays match.'
python3 - <<'PY'
from bank import *
receipt = json.loads((here/'bank.json').read_text())
expected = dict(rows=rows,layers=layers,parents=parents,tests=len(seen),actors=actors,settings=settings)
assert receipt == json.loads(json.dumps(expected))
assert __debug__
PY
for file in SignedDescent.lean CycleGauge.lean PairPivot.lean FlatWalsh.lean FlatArithmetic.lean higher.lean enact.lean Continuity.lean Circuit.lean Junction.lean Balanced.lean Bracket.lean Contact.lean Locator.lean Coherent.lean Excursion.lean Locality.lean Twice.lean MemoryCut.lean Handles.lean Loop.lean Lift.lean WordsAnchor.lean Token.lean Causal.lean Erase.lean CenterAnchor.lean Emergent.lean Reset.lean Reachable.lean Tracial.lean GroundCausal.lean Packed.lean ProgramPrice.lean FiniteCut.lean Outside.lean Threshold.lean ClosureCut.lean CausalFront.lean SequenceCut.lean; do lean "$file"; done
for file in subgroup.py anomaly.py memory.py descent.py calibration.py archive.py archive_relative.py flat.py; do
    python3 "$file"
done
g++ -O3 -std=c++17 verify_frames.cpp -o "$work/verify_frames"
python3 -u frames.py "$work/verify_frames"
exe=${OBELISK_LANG:-}
if [ -z "$exe" ]; then
    rustc --version
    exe=$(sh native-build.sh "$work/build")
fi
python3 native.py "$exe" --out "$work/generated" > "$work/native.json"
cmp native-replay.json "$work/native.json"
python3 cycle.py "$exe"
cmp acquisition.json "$work/generated/receipts.json"
python3 robust.py "$exe"
python3 bypass.py "$exe"
python3 higher.py "$exe"
python3 enact.py "$exe" > "$work/enact.log"
cmp enact.log "$work/enact.log"
cat "$work/enact.log"
g++ -O3 -std=c++17 erasure.cpp -o "$work/erasure"
python3 erasure.py > "$work/lines"
"$work/erasure" < "$work/lines" > "$work/erasure.log"
cmp erasure.log "$work/erasure.log"
cat "$work/erasure.log"
g++ -O3 -std=c++17 chart_price.cpp -o "$work/chart_price"
"$work/chart_price" > "$work/chart_price.log"
cmp chart_price.log "$work/chart_price.log"
cat "$work/chart_price.log"
g++ -O3 -std=c++17 panel.cpp -o "$work/panel"
python3 matching.py "$exe" "$work/panel" > "$work/matching.log"
cmp matching.log "$work/matching.log"
cat "$work/matching.log"
for program in occurrence junction balanced bracket fields contacts midpoint coherent excursion locality twice memory_cut handles mixer loop lift words_anchor anchor_token causal erase center_anchor emergent reset reachable nine tracial ground_causal packed buttons outside closure_cut causal_front sequence_cut; do
    python3 "$program.py" "$exe"
done
for program in continuity circuit balanced_circuit locator; do
    python3 "$program.py" "$exe" > "$work/$program.log"
    cmp "$program.log" "$work/$program.log"
    cat "$work/$program.log"
done
python3 ground_trial.py
python3 program_price.py
python3 leakage.py
python3 finite_cut.py
python3 finite_rigidity.py
python3 threshold.py
python3 test_trial.py
g++ -O3 -std=c++17 context_cover.cpp -o "$work/context_cover"
python3 cover.py > "$work/contexts"
"$work/context_cover" < "$work/contexts"
python3 twice_circuit.py
python3 locator_circuit.py
python3 mixer_circuit.py
python3 erase_circuit.py
python3 circuit_score.py
python3 route.py > "$work/route.log"
cmp route.log "$work/route.log"
cat "$work/route.log"
echo 'PASS · pinned reports, 40 Lean files, native programs, controller, erasures, physical test simulations'
