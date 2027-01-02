set -eu
source env.sh
mkdir -p controls tmp/pdfs output/pdf banks
(cd ../obelisk-core/bin && shasum -a 256 -c obelisk-core.sha256)
../obelisk-core/obelisk schema > core.json
../obelisk-local/obelisk list > tools.json
../obelisk-local/obelisk schema core_compile > schema.json
for f in force group-curvature;do ../obelisk-core/obelisk run < "../obelisk-core/examples/$f.json" > "controls/$f.out";done
for f in ../obelisk-core/replay/self-v1/requests/0[123]*;do
 ../obelisk-core/obelisk run < "$f" >"controls/${f##*/}"
 cmp "controls/${f##*/}" "../obelisk-core/replay/self-v1/results/${f##*/}"
done
for f in ../participation-trace/selector/*checked.json; do
 n=$(basename "$f" .json)
 ../obelisk-core/obelisk run <"$f" >"controls/${n%.checked}.out"
done
python3 -B verify.py > verify.log
bash leancheck.sh
cmp Reconstruction.lean ../participation-trace/reconstruction/Reconstruction.lean
lean -j1 -DwarningAsError=true -o Reconstruction.olean Reconstruction.lean > Reconstruction.log 2>&1
lean -j1 -DwarningAsError=true Baseline.lean > check.log 2>&1
bash seven.sh
python3 -B provenance.py
