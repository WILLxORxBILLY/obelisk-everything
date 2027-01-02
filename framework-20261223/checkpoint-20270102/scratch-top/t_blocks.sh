FW=/home/user/obelisk-everything/framework-20261223; OBL=/tmp/claude-0/s/264500764425/scratchpad/work/oblbuild/rust/target/release/obelisk-lang; report(){ echo "REPORT rc=$2 :: $1"; }
F="$FW/checks/turok/obl/Common_22_Runs.obl"; T22=$(mktemp -d); "$OBL" run "$F" > "$T22/o.json" 2>&1; rc=0; grep -q '"all_satisfied": *true' "$T22/o.json" || rc=1
n=$(grep -c '^\(prove\|refute\) ' "$F"); b=0
for k in $(seq 1 "$n"); do awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' "$F" > "$T22/flip.obl"
  "$OBL" run "$T22/flip.obl" > "$T22/f.json" 2>&1; [ "$(grep -o '"satisfied": *false' "$T22/f.json" | wc -l)" = 1 ] || b=$((b+1)); done
[ "$b" = 0 ] || rc=1; rm -rf "$T22"
report "checks/turok/obl/Common_22_Runs.obl (step 176's run half, only the order of parts is fixed over all 145,152 full runs, native, $n judgments, flips)" $rc "not satisfied or a flip not refused"
F="$FW/checks/turok/obl/Common_23_Bill.obl"; T23=$(mktemp -d); "$OBL" run "$F" > "$T23/o.json" 2>&1; rc=0; grep -q '"all_satisfied": *true' "$T23/o.json" || rc=1
n=$(grep -c '^\(prove\|refute\) ' "$F"); b=0
for k in $(seq 1 "$n"); do awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' "$F" > "$T23/flip.obl"
  "$OBL" run "$T23/flip.obl" > "$T23/f.json" 2>&1; [ "$(grep -o '"satisfied": *false' "$T23/f.json" | wc -l)" = 1 ] || b=$((b+1)); done
[ "$b" = 0 ] || rc=1; rm -rf "$T23"
report "checks/turok/obl/Common_23_Bill.obl (the two comparings step 276 left open, within the factor 1, native, $n judgments, flips)" $rc "not satisfied or a flip not refused"
