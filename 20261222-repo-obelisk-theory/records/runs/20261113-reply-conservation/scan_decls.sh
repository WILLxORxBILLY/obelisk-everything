#!/bin/sh
# tracker #211 (workstream R). Environment scan of Obelisk/ReplyConservation.lean: a scratch copy of the
# module with a command appended that lists every constant the file adds (proof auxiliaries and
# equation lemmas included), then the `#print axioms` lines of check/ReplyConservationAxioms.lean are
# regenerated from that list. Agent-written (alpha-trion, head session b7231f99).
set -u
WT=/Users/will/Developer/obelisk/.claude/worktrees/head-b7231f99
LEAN=$WT/theory/proofs/lean
SCR=${SCR:-/private/tmp/claude-501/-Users-will--claude-spares-spare-61tFC3/b7231f99-3b1b-42bc-9c17-de59801065a9/scratchpad/rc211}
export PATH=$HOME/.elan/bin:$PATH
mkdir -p $SCR
cd $LEAN
cp Obelisk/ReplyConservation.lean $SCR/Scan.lean
cat >> $SCR/Scan.lean <<'LEANEOF'

open Lean in
#eval show CoreM Unit from do
  let env ← getEnv
  let names := (env.constants.map₂.toList.map (·.1)).toArray.qsort (fun a b => a.toString < b.toString)
  IO.println s!"COUNT {names.size}"
  for n in names do
    IO.println s!"DECL {n}"
LEANEOF
lake env lean $SCR/Scan.lean > $SCR/scan.out 2>&1 || { cat $SCR/scan.out; exit 1; }
N=$(grep -c '^DECL' $SCR/scan.out)
OUT=$(grep '^DECL' $SCR/scan.out | grep -vc '^DECL Obelisk\.ReplyConservation\.')
echo "declarations: $N (outside the module's namespace: $OUT)"
CHK=check/ReplyConservationAxioms.lean
HEAD=$(sed -n '1,/^set_option linter.auxLemma false$/p' $CHK | sed "s/auxiliaries and equation lemmas included; [0-9]* declarations)/auxiliaries and equation lemmas included; $N declarations)/")
{ printf '%s\n' "$HEAD"; grep '^DECL' $SCR/scan.out | sed 's/^DECL /#print axioms /'; } > $SCR/chk.new
mv $SCR/chk.new $CHK
echo "wrote $CHK ($(grep -c '^#print axioms' $CHK) report lines)"
