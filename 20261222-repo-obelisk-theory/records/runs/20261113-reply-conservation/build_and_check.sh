#!/bin/sh
# tracker #211 (workstream R). Compile Obelisk/ReplyConservation.lean and run its axiom report without
# `lake build` (the brief forbids lake build / lake update / lake exe cache get): the module is compiled
# with `lake env lean` against the working copy's existing oleans; for the axiom report the module's
# olean is written to a scratch folder (never into .lake) and the check file is run with that folder
# first on LEAN_PATH; as a second route, a scratch copy of the module with the check file's
# `#print axioms` lines appended is compiled. Agent-written (alpha-trion, head session b7231f99).
set -u
WT=/Users/will/Developer/obelisk/.claude/worktrees/head-b7231f99
LEAN=$WT/theory/proofs/lean
RUN=$WT/records/runs/20261113-reply-conservation
SCR=${SCR:-/private/tmp/claude-501/-Users-will--claude-spares-spare-61tFC3/b7231f99-3b1b-42bc-9c17-de59801065a9/scratchpad/rc211}
export PATH=$HOME/.elan/bin:$PATH
rm -rf $SCR/olean && mkdir -p $SCR/olean/Obelisk
# the scratch olean root mirrors the project's built Obelisk oleans by symbolic links (read-only use),
# so that Lean finds both the new module's scratch olean and the modules it imports under one root
for f in $LEAN/.lake/build/lib/lean/Obelisk/*; do
  case "$(basename $f)" in ReplyConservation.*) ;; *) ln -s "$f" $SCR/olean/Obelisk/ ;; esac
done
cd $LEAN
MOD=$LEAN/Obelisk/ReplyConservation.lean
CHK=$LEAN/check/ReplyConservationAxioms.lean
{
echo "# tracker #211 -- build log for Obelisk/ReplyConservation.lean (agent-written, alpha-trion, head session b7231f99)"
echo "# started: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
echo "# cwd: $LEAN (the head working copy's Lean project; its existing .lake oleans used read-only; lake build NOT run)"
echo "# lean --version: $(lean --version)"
echo "# lake --version: $(lake --version)"
echo "# lean-toolchain: $(cat lean-toolchain)"
echo "# worktree HEAD: $(git -C $WT rev-parse HEAD) (branch $(git -C $WT rev-parse --abbrev-ref HEAD)); the new module and check file are uncommitted"
echo "# module sha256: $(shasum -a 256 $MOD | cut -d' ' -f1)"
echo "# check file sha256: $(shasum -a 256 $CHK | cut -d' ' -f1)"
echo "# forbidden-token scan of the module (sorry, admit, sorryAx, native_decide, axiom declarations):"
grep -nE '\bsorry\b|\badmit\b|sorryAx|native_decide|^[[:space:]]*axiom ' $MOD || echo "#   none"
echo "# command 1: lake env lean $MOD"
T0=$(date +%s)
lake env lean $MOD > $SCR/compile.out 2>&1; S1=$?
T1=$(date +%s)
cat $SCR/compile.out
echo "# exit status: $S1 ($((T1-T0)) s); messages (errors/warnings/infos): $(grep -cE ': (error|warning|info)' $SCR/compile.out)"
echo "# command 2: lake env lean -o $SCR/olean/Obelisk/ReplyConservation.olean -i $SCR/olean/Obelisk/ReplyConservation.ilean $MOD"
lake env lean -o $SCR/olean/Obelisk/ReplyConservation.olean -i $SCR/olean/Obelisk/ReplyConservation.ilean $MOD > $SCR/compile2.out 2>&1; S2=$?
cat $SCR/compile2.out
echo "# exit status: $S2"
echo "# finished: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
} > $RUN/build.log 2>&1
{
echo "# tracker #211 -- axiom report for Obelisk/ReplyConservation.lean (agent-written, alpha-trion, head session b7231f99)"
echo "# started: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
echo "# declarations scanned from the module's environment: $(grep -c '^#print axioms' $CHK)"
echo "# route A: the check file itself, with the scratch olean folder (the new module's olean plus links to the built Obelisk oleans) first on LEAN_PATH"
echo "# command A: lake env sh -c 'LEAN_PATH=$SCR/olean:\$LEAN_PATH lean $CHK'"
lake env sh -c "LEAN_PATH=$SCR/olean:\$LEAN_PATH lean $CHK" > $SCR/axA.out 2>&1; SA=$?
cat $SCR/axA.out
echo "# exit status A: $SA; lines: $(grep -c 'depends on axioms\|does not depend on any axioms' $SCR/axA.out)"
echo "# route B: a scratch copy of the module with the check file's set_option line and #print axioms lines appended"
cp $MOD $SCR/WithAxioms.lean
echo 'set_option linter.auxLemma false' >> $SCR/WithAxioms.lean
grep '^#print axioms' $CHK >> $SCR/WithAxioms.lean
echo "# scratch copy sha256: $(shasum -a 256 $SCR/WithAxioms.lean | cut -d' ' -f1)"
lake env lean $SCR/WithAxioms.lean > $SCR/axB.out 2>&1; SB=$?
echo "# exit status B: $SB; lines: $(grep -c 'depends on axioms\|does not depend on any axioms' $SCR/axB.out); identical to route A: $(cmp -s $SCR/axA.out $SCR/axB.out && echo yes || echo no)"
echo "# summary (route A):"
echo "#   [propext, Classical.choice, Quot.sound]: $(grep -c 'depends on axioms: \[propext, Classical.choice, Quot.sound\]' $SCR/axA.out)"
echo "#   [propext, Quot.sound]: $(grep -c 'depends on axioms: \[propext, Quot.sound\]$' $SCR/axA.out)"
echo "#   [propext]: $(grep -c 'depends on axioms: \[propext\]$' $SCR/axA.out)"
echo "#   no axioms: $(grep -c 'does not depend on any axioms' $SCR/axA.out)"
echo "#   naming any other axiom (sorryAx included): $(grep 'depends on axioms' $SCR/axA.out | grep -vE '\[(propext|Classical.choice|Quot.sound)(, (propext|Classical.choice|Quot.sound))*\]$' | wc -l | tr -d ' ')"
echo "# finished: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
} > $RUN/axioms.log 2>&1
echo "build.log sha256: $(shasum -a 256 $RUN/build.log | cut -d' ' -f1)"
echo "axioms.log sha256: $(shasum -a 256 $RUN/axioms.log | cut -d' ' -f1)"
