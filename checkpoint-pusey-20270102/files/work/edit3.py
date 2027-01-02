O='/tmp/claude-0/s/503938981348/scratchpad/out/'
def load(p): return open(p,encoding='utf8').read()
def save(p,s): open(p,'w',encoding='utf8').write(s)
def rep(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:90]); return s.replace(a,b)
line=lambda s,st:next(l for l in s.split('\n') if l.startswith(st))
# checks and report
s=load(O+'TwiceTurn.lean'); first=s.split('\n')[0]; assert first.startswith('/-! #') and first.endswith('-/')
save('checks/TwiceTurn.lean',s.replace(first,'/-! # What a turn done twice leaves (steps 26a, 26c, 26d): the sign bit and whether a turn fired.\nLean 4.15.0 core, no Mathlib. From the third pass of the Pusey session, Dec 26, 2026; see `related/Pusey-third.md`. -/',1))
save('checks/TwiceTurnScan.py',load(O+'TwiceTurnScan.py'))
r=load(O+'Pusey-third.md')
r=rep(r,"Third pass of the Pusey session. The repository was not changed for this pass.\n","Third pass of the Pusey session, saved as it was sent to Billy.\n\n*Note on saving, Dec 26:* Billy approved the three changes proposed at the end, and they are made in `CHAIN.md` and `FRAMEWORK.md` (steps 26a, 26c and 26d). So the correction in section 5 describes step 26a as it was before. The Lean proofs are in `checks/TwiceTurn.lean`, and the script is `checks/TwiceTurnScan.py`. The earlier reports are `PUSEY.md` and `Pusey-deeper.md`.\n")
save('related/Pusey-third.md',r)
# CHAIN
p='CHAIN.md'; s=load(p)
a=line(s,'    - **26a. The sign is one global bit.**')
s=rep(s,a,a+" If only some actors are admitted, there is one bit for each connected piece of them, where each actor is other to the next. [all sizes: `one_bit_per_piece`, `TwiceTurn.lean`; finite, all 31,232 spanning two-cell menus: `TwiceTurnScan.py`]")
b=line(s,'    - **26b.')
s=rep(s,b,b+"""
    - **26c. A turn done twice leaves the order sign.** On labels, T_a² = I. On words, twice sends x to ω·x, where ω is the trace of order, and four times leaves nothing. So the bit asks whether a turn done twice is the same as nothing. With the bit on, and with a sign reference, the present state tells firings by a known actor apart mod 4; labels tell them apart mod 2. One repeated turn then reads the quarter turn 0, 0, 1, 1. [all sizes: `twice_leaves_the_sign`, `four_times_nothing`, `one_turn_reads_the_quarter_turn`, `TwiceTurn.lean`] The braid law of F19 stays exact on words. The crossing law with turns named by labels alone does not. [all sizes: `exact_names_leave_no_sign`; finite: `TwiceTurnScan.py`]
    - **26d. Who acts on whom flips the sign.** The turn of x by a and the turn of a by x give the same label a ⊕ x, and opposite signed words. If every positive pair fires with no priority (steps 51–52), the two cancel, and the net signed count stays what it was at the start. So in the bare frame the bit cannot show. My reading: it shows only in a formulation that supplies a direction. [all sizes: `roles_differ_by_the_sign`, `TwiceTurn.lean`; finite, three rounds: `TwiceTurnScan.py`]""")
s=rep(s,"- whether order leaves a trace: one global bit (step 26a). B alone does not set it.","- whether order leaves a trace: one global bit, or one per connected piece if only some actors are admitted (step 26a). It is the question whether a turn done twice is the same as nothing (step 26c). B alone does not set it.")
save(p,s)
# FRAMEWORK
p='FRAMEWORK.md'; s=load(p); q=s.count('"')
a=line(s,'    - **26a. The sign is one global bit**')
s=rep(s,a,a+" *Corrected later on Dec 26:* this assumes that every turn is admitted. For a smaller menu of actors, the bit is shared only along a chain of admitted actors, each other to the next. So there is one bit for each connected piece. [Lean, every size, `one_bit_per_piece`, `checks/TwiceTurn.lean`] On all 31,232 spanning two-cell menus the number of possible order-traces is exactly 2 to the number of pieces. [`checks/TwiceTurnScan.py`] Two cells could differ, one with a sign and one without, until an admitted turn crosses between them.")
b=line(s,'    - **26b. The menu rule**')
s=rep(s,b,b+"""
    - **26c. A turn done twice leaves the order sign** (added Dec 26). Let a turn act on words so that it keeps products, leaves its own actor alone, sends a word x other to the actor t to t·x, and leaves the central square x·x alone. Let ω be the trace of order, x·t = ω(t·x). Then the turn done twice sends x to ω·x, and done four times it leaves nothing. [Lean, every size, no axioms: `twice_leaves_the_sign`, `four_times_nothing`, `checks/TwiceTurn.lean`] F18's law T_a² = I is about labels. So the bit of 26a is the question whether a turn done twice is the same as nothing.
        - *Whether it fired.* On labels the state cannot show that a turn fired, because the turn undoes itself. The First Mark study says that a reversible memory which ignores silent comparisons and obeys the exact crossing law cannot remember a return. With the bit on, words can: for a known actor, a known start and a shared sign reference, the present state tells firings apart mod 4, and labels tell them apart mod 2. They escape the First Mark theorem because the crossing law is no longer exact when turns are named by labels alone. If it were exact, the double turn would leave no sign. [Lean: `exact_names_leave_no_sign`; finite: for one cell none of the 8 orientations of the actors makes it exact, `checks/TwiceTurnScan.py`] The braid law stays exact, and so does the crossing law with signed names. I did not show that this is the only reversible way to remember a firing.
        - *The quarter turn.* Any reading that the sign flips obeys s(i+2) = not s(i) along one repeated turn, so it reads 0, 0, 1, 1. [Lean, every size, no axioms: `one_turn_reads_the_quarter_turn`] On labels this reading needs three independent, connected actors and a fourth participant (`checks/firing/Necessity.lean`). Both results stand: the first reads the sign, and the second reads labels.
    - **26d. Who acts on whom flips the sign** (added Dec 26). If a and x are other, the turn of x by a and the turn of a by x give the same label a ⊕ x. On signed words they give opposite words. [Lean, every size, no axioms: `roles_differ_by_the_sign`, `checks/TwiceTurn.lean`] By steps 51 and 52 every positive pair fires with no priority. Each pair then adds a word and its opposite, and the two cancel. In three rounds from two starts the labels grow from 2 items to 144 and from 5 to 4,613, and the net signed count is still only the start. [`checks/TwiceTurnScan.py`] My reading: in the bare frame the bit cannot show, because items are compared through labels and the signs cancel. It can show only in a formulation that supplies a priority or a direction. Whether a turn done twice is the same as nothing is therefore a choice to be made there, and it is Billy's.""")
s=rep(s,"- whether order leaves a trace: one global bit (step 26a). With it off,","- whether order leaves a trace: one global bit, or one per connected piece if only some actors are admitted (step 26a). It is the question whether a turn done twice is the same as nothing (step 26c). With it off,")
assert s.count('"')==q; save(p,s)
# records
p='STATUS.tsv'; s=load(p).rstrip('\n')+'\n'
s+='26a2\tThe order bit is one per connected piece of the admitted actors\tchecks/TwiceTurn.lean (one_bit_per_piece); checks/TwiceTurnScan.py\tall sizes + finite (all spanning two-cell menus)\tn/a\n'
s+='26c\tA turn done twice leaves the order sign; one repeated turn reads 0,0,1,1; label-only names are not exact on signed words\tchecks/TwiceTurn.lean (twice_leaves_the_sign, four_times_nothing, one_turn_reads_the_quarter_turn, exact_names_leave_no_sign); checks/TwiceTurnScan.py\tall sizes, no axioms + finite\tn/a\n'
s+='26d\tWho acts on whom flips the sign; with no priority the signs cancel\tchecks/TwiceTurn.lean (roles_differ_by_the_sign); checks/TwiceTurnScan.py\tall sizes, no axioms + finite (three rounds)\tn/a\n'
save(p,s)
p='tools/run_all.sh'; s=load(p)
s=rep(s,'Lincoln SignBit; do','Lincoln SignBit TwiceTurn; do')
s=rep(s,'out=$(python3 -I "$FW/checks/SignBitScan.py" 2>&1); rc=$?\nreport "checks/SignBitScan.py" $rc "$(echo "$out" | tail -1)"\n','for f in SignBitScan TwiceTurnScan; do\n  out=$(python3 -I "$FW/checks/$f.py" 2>&1); rc=$?\n  report "checks/$f.py" $rc "$(echo "$out" | tail -1)"\ndone\n')
save(p,s)
p='related/PUSEY.md'; s=load(p)
s=rep(s,"Its deeper report is saved as `Pusey-deeper.md` in this folder.","Its deeper report is saved as `Pusey-deeper.md` in this folder. A third pass, on what a turn done twice leaves, is saved as `Pusey-third.md`.")
save(p,s)
