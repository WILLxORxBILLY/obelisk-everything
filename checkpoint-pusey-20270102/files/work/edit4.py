O='/tmp/claude-0/s/503938981348/scratchpad/out/'
def load(p): return open(p,encoding='utf8').read()
def save(p,s): open(p,'w',encoding='utf8').write(s)
def rep(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:90]); return s.replace(a,b)
line=lambda s,st:next(l for l in s.split('\n') if l.startswith(st))
# checks
s=load(O+'NoDirection.lean')
s=rep(s,"/-! # The order sign, forced through the Obelisk algorithm. Lean 4.15.0 core, no Mathlib.\n","/-! # The order sign, forced through the Obelisk algorithm (step 26e). Lean 4.15.0 core, no Mathlib.\nImports `firing/PairLaw.lean`; `tools/run_all.sh` builds it first. See `related/Forced-twice.md`.\n")
save('checks/NoDirection.lean',s)
s=load(O+'NoDirectionScan.py')
save('checks/NoDirectionScan.py','"""Finite checks for step 26e, one to three cells. Items are bit masks (X part low, Z part high).\nSee related/Forced-twice.md. Plain Python; any failure stops the run."""\n'+s.rstrip('\n')+"\nprint('ALL PASS')\n")
s=load(O+'26_direction.obl'); s=rep(s,"# Steps 26a to 26e, as the algorithm's six steps.","# Step 26e: the order sign, put through the algorithm's steps 1 to 5."); save('checks/obl/07_direction.obl',s)
s=load(O+'26_runs.obl'); s=rep(s,"# Step 26c as a recovery judgment, one model per file.","# Step 26e: does the state show that a turn fired?"); s=rep(s,"(forced.py, 3)","(../NoDirectionScan.py, check 3)"); save('checks/obl/08_twice.obl',s)
p='checks/obl/README.md'; s=load(p); l=line(s,'| `06_critical'); s=rep(s,l,l+"\n| `07_direction.obl`, `08_twice.obl` | Step 26e (added Dec 26): the order sign is free given the comparison; one `change` on an ordered frame builds it; the present state cannot show that a turn fired until one bit is kept | 16 |"); save(p,s)
# reports
r=load(O+'Forced-twice.md')
r=rep(r,"This is the run.\n","This is the run.\n\n*Note on saving, Dec 26:* Billy approved adding step 26e and correcting step 26d, and both are done in `CHAIN.md` and `FRAMEWORK.md`. So \"What I got wrong before\" describes step 26d as it was. Change 3 below, on step 47, is not made. In this folder's names, the checks are `checks/NoDirection.lean`, `checks/NoDirectionScan.py`, `checks/obl/07_direction.obl` and `checks/obl/08_twice.obl`.\n")
save('related/Forced-twice.md',r)
p='related/Pusey-third.md'; s=load(p)
s=rep(s,"The earlier reports are `PUSEY.md` and `Pusey-deeper.md`.\n","The earlier reports are `PUSEY.md` and `Pusey-deeper.md`. *Corrected later on Dec 26:* section 4 says that \"a priority or a direction\" can show the sign. A priority alone cannot. The closing question is also answered for the bare frame: see `Forced-twice.md`.\n"); save(p,s)
p='related/PUSEY.md'; s=load(p)
s=rep(s,"is saved as `Pusey-third.md`.","is saved as `Pusey-third.md`. The algorithm's answer to its closing question is `Forced-twice.md`."); save(p,s)
# CHAIN
p='CHAIN.md'; s=load(p); d=line(s,'    - **26d.')
d2=rep(d,"My reading: it shows only in a formulation that supplies a direction.","It shows only in a formulation that supplies a direction; a priority alone is not enough (step 26e).")
d2+="""
    - **26e. In the bare frame, a turn done twice is the same as nothing. This is forced.** Every later comparison reads the same after "a, a" as after no turn, so by F21 and F22 they are one state. [all sizes: `twice_is_the_same_state`, `NoDirection.lean`] It rests on decisions 2 and 4; decisions 1 and 3 are not needed.
        - *The least repair is one kept bit, of two kinds.* Either it is a mark that merges two states, or it can be undone and must pick a side, x or x + a. No rule that looks the same after the turn picks a side. [all sizes: `no_side_means_a_mark`, `reversible_bit_picks_a_side`, `no_invariant_side`]
        - *A sign is a direction.* With one word for each item, "u then v" and "v then u" need different signs, and no direction between u and v survives if both may act. [all sizes: `sign_is_a_direction`, `both_act_no_direction`] Given B, the sign is free. [`.obl`: `checks/obl/07_direction.obl`] When every word squares to one, a supplied direction must run in a cycle, never a ranking. [all sizes: `direction_is_a_cycle`] On two cells 2^10 of the 2^60 ways to direct the other pairs survive, and they differ only by the signs given to the words. [finite: `NoDirectionScan.py`]
        - *It also fixes one actor of step 47's pair.* The direction holds for exactly one of a and a + x at each target x. [never both, all sizes: `direction_picks_one_actor`; exactly one, two cells: `NoDirectionScan.py`]"""
save(p,rep(s,d,d2))
# FRAMEWORK
p='FRAMEWORK.md'; s=load(p); q=s.count('"'); d=line(s,'    - **26d.')
d2=rep(d,"My reading: in the bare frame the bit cannot show, because items are compared through labels and the signs cancel. It can show only in a formulation that supplies a priority or a direction. Whether a turn done twice is the same as nothing is therefore a choice to be made there, and it is Billy's.",
"In the bare frame the bit cannot show, because items are compared through labels and the signs cancel. It can show only in a formulation that supplies a direction. *Corrected later on Dec 26:* this step first said that a priority would also do, and that the question of the double turn is Billy's choice. A priority alone is not enough, and in the bare frame the answer is forced (step 26e).")
d2+="""
    - **26e. In the bare frame, a turn done twice is the same as nothing; this is forced** (added Dec 26, after Billy asked to force it with the Obelisk algorithm). The full run is in `related/Forced-twice.md`. Every comparison after the trace a, a reads the same as after no turn. So by F21 and F22 the two traces are one state. [Lean, every size, `twice_is_the_same_state`, `checks/NoDirection.lean`] I removed each premise in turn. The answer rests on decision 2 (compare through profiles) and decision 4 (present state only). It does not need decision 1 or decision 3. It does not make the sign contradictory. It says that the bare record cannot read it.
        - *The least repair.* To make the two traces differ, one bit must be kept, and there are exactly two kinds. A bit that treats x and x + a alike either forgets the double turn or merges two states; the merging one is a mark, where "it fired" stays 1. A bit that can be undone must treat x and x + a differently. So it picks a side, and no rule that looks the same after the turn by a can do that. [Lean, every size: `same_on_both_sides_forgets`, `no_side_means_a_mark`, `reversible_bit_picks_a_side`, `no_invariant_side`] This holds for one bit. A count mod 4 needs two bits and picks no side. [Lean: `count_mod_four_tells`]
        - *A sign is a direction.* Give each item one word. If order leaves a trace, "u then v" and "v then u" need different signs. [Lean, every size, no axioms: `sign_is_a_direction`] The trace u, v, u swaps u and v, so no direction between them survives if both may act. [Lean, every size, no axioms: `own_turns_swap`, `both_act_no_direction`] Given B, the sign is free. On F5's frame one `change` builds it and none does not. Read both ways round and joined, it gives back B. [`.obl`: `checks/obl/07_direction.obl`]
        - *Only a cycle survives.* Let every word square to one, which the i of step 28 allows. If a leads to b, then b leads to a + b, and a + b leads to a. [Lean, every size, no axioms: `direction_is_a_cycle`] On two cells there are 60 other pairs and 2^60 ways to direct them. Only 2^10 survive, and each is a sign renaming of any other. [`checks/NoDirectionScan.py`]
        - *Link to step 47.* At each target x the direction holds for exactly one of the pair a, a + x. [Lean, never both, every size: `direction_picks_one_actor`; exactly one, two cells: `checks/NoDirectionScan.py`] So a formulation that supplies the sign also has step 47's bit. The reverse does not hold."""
s=rep(s,d,d2); save(p,s)
# records
p='STATUS.tsv'; s=load(p).rstrip('\n')+'\n'
s+='26e\tIn the bare frame a turn done twice is the same as nothing (forced); the least repair is one bit, a mark or a picked side; a sign is a direction, and only a cycle survives\tchecks/NoDirection.lean; checks/NoDirectionScan.py; checks/obl/07_direction.obl; checks/obl/08_twice.obl\tall sizes, at most propext + finite (one to three cells) + 16 .obl judgments\tyes\n'
save(p,s)
p='tools/run_all.sh'; s=load(p)
s=rep(s,"for f in SignBitScan TwiceTurnScan; do","for f in SignBitScan TwiceTurnScan NoDirectionScan; do")
a='report "checks/PolicyCert.lean (imports WiringCert)" $rc "see output"\n'
s=rep(s,a,a+'''# NoDirection imports the firing rule's PairLaw as a module (the no-priority laws are defined there)
out=$(cd "$FW/checks/firing" && lean -R . -o "$WORK/olean/PairLaw.olean" PairLaw.lean 2>&1 && cd "$FW/checks" && \\
      LEAN_PATH="$WORK/olean" timeout 1200 lean NoDirection.lean 2>&1); rc=$?
echo "$out" | grep -q "error\\|sorry" && rc=1
report "checks/NoDirection.lean (imports firing/PairLaw)" $rc "see output"
''')
save(p,s)
