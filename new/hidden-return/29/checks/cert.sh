#!/bin/sh
set -eu
export LEAN_PATH="$1/lean"
engine="$1/work/fund/rust/target/debug/obelisk-lang"
for m in Port Phase Tape; do
  "$engine" run native/$m.obl >native/$m.json
  "$engine" check native/$m.obl >native/$m.cost.json
  r=native/${m}Raw.lean
  a=native/${m}Checked.lean
  status=0
  "$engine" certify native/$m.obl "$r" > native/$m.raw.log 2>&1 || status=$?
  sed -i "s|$1/lean|SCRATCH/lean|g" native/$m.raw.log
  echo "certify exit $status" >> native/$m.raw.log
  test "$status" = 2
  grep -q StandardComplexity native/$m.raw.log
  test "$(grep -c '^import StandardComplexity$' "$r")" = 1
  sed '/^import StandardComplexity$/d' "$r" > "$a"
  lean -j1 -DmaxRecDepth=20000 -DmaxHeartbeats=12000000 -DwarningAsError=true "$a" > native/$m.checked.log
  test "$(grep -c '^theorem ' "$a")" = "$(grep -c 'axioms' native/$m.checked.log)"
  echo "$m  $(grep -c '^theorem ' "$a") checked"
done
