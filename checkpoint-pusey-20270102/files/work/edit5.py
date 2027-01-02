import re
O='/tmp/claude-0/s/503938981348/scratchpad/out/'
load=lambda p:open(p,encoding='utf8').read()
def save(p,s): open(p,'w',encoding='utf8').write(s)
def rep(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:90]); return s.replace(a,b)
line=lambda s,st:next(l for l in s.split('\n') if l.startswith(st))
# files
s=load(O+'OrderIsTheSign.lean'); s=rep(s,"/-! # The order of firing is the sign, and it is step 47's bit. Lean 4.15.0 core, no Mathlib.\n","/-! # The order of firing is the sign, and it is step 47's bit (step 26f). Lean 4.15.0 core, no Mathlib.\nSee `related/Order-is-the-sign.md`.\n"); save('checks/OrderIsTheSign.lean',s)
save('checks/OrderScan.py',load(O+'OrderScan.py'))
save('checks/obl/09_order_is_direction.obl',load(O+'09_order_is_direction.obl'))
r=load(O+'Order-is-the-sign.md')
r=rep(r,"This is the answer.\n","This is the answer.\n\n*Note on saving, Dec 26:* Billy approved the five changes at the end, and they are made in `CHAIN.md` and `FRAMEWORK.md`; the supplied list in `README.md` follows them. So \"Two corrections\" describes step 47 as it was. Since this was sent, `CHAIN.md` step 59 has taken up the other session's section 15b. The checks are saved as `checks/OrderIsTheSign.lean`, `checks/OrderScan.py` and `checks/obl/09_order_is_direction.obl`.\n")
save('related/Order-is-the-sign.md',r)
p='checks/obl/README.md'; s=load(p); l=line(s,'| `07_direction'); save(p,rep(s,l,l+"\n| `09_order_is_direction.obl` | Step 26f (added Dec 26): on one pair, one turn (done once or twice) directs no crossing; two different turns direct all three; the other order gives the opposite direction. Uses `compare` and `turn` | 48 |"))
p='related/PUSEY.md'; s=load(p); save(p,rep(s,"The algorithm's answer to its closing question is `Forced-twice.md`.","The algorithm's answer to its closing question is `Forced-twice.md`. `Order-is-the-sign.md` then joins the sign, step 47 and the order of firing."))
# CHAIN
p='CHAIN.md'; s=load(p)
a="        - *It also fixes one actor of step 47's pair.*"; l=line(s,a)
s=rep(s,l,l+"""
    - **26f. The order sign is the order of firing.** A trace of turns leaves a net move. The net move gives a direction at every crossing exactly when it leaves no item where it was. Then it splits the comparison into two halves, s(u, v) ⊕ s(v, u) = B(u, v). [all sizes: `half_of_B`, `gives_step47_bit`, `fixed_item_loses_direction`, `OrderIsTheSign.lean`; finite, all 726 moves on one and two cells: `OrderScan.py`]
        - *The half reads "other, and fired earlier".* Let each independent actor fire once. Then s(b, a) = 1 exactly when b is other to a and a fired earlier. Words multiplied with a running count of s obey the sign law. [all sizes: `reads_other_and_earlier`, `half_makes_signed_words`]
        - *One turn is never enough; on one pair, two different turns are.* It takes as many turns as there are independent items. [all sizes: `one_turn_fixes_its_actor`, `silent_to_all_stays`; finite: `OrderScan.py`; one pair in `.obl`: `checks/obl/09_order_is_direction.obl`] On one pair this record costs one bit, the least possible, and it settles all three crossings.
        - *The bare frame is unchanged.* With no priority, nothing says who fires first, so step 26e stands.""")
l=line(s,'47. ')
s=rep(s,l,"47. **A record of profiles narrows the choice to a pair {a, T_x a}, never to one.** The pair is itself an other pair, with sum x, so the bit that is left is a direction between two others. [all sizes: `turn_add_silent`, `AllSizes.lean`; `step47_pair_is_an_other_pair`, `OrderIsTheSign.lean`; finite: `Firing.lean`] A marked item tells the two apart at every target other to it, and so does the order of firing at every target (step 26f). What always remains is a rule that says which of the two to use: every rule has a partner. [all sizes: `mark_tells_pair_apart`, `silent_mark_does_not`, `partner_rule`, `OrderIsTheSign.lean`]")
l=line(s,'- whether order leaves a trace:')
s=rep(s,l,rep(l,"- whether order leaves a trace: one global bit,","- a record of which actor fired first (step 26f). It is one item, and it was listed as two: the order sign, and one orientation bit per crossing (step 47). On one pair it is one bit. As the sign, it is whether order leaves a trace: one global bit,"))
l=line(s,'- one orientation bit per crossing, which'); s=rep(s,l+"\n","")
s=rep(s,"- the criterion that selects among allowed actions (step 11).","- the criterion that selects among allowed actions (step 11), which includes whether the earlier or the later actor is used (step 47).")
s=rep(s,"- **C12 (direction bit):** needed for profile records; replaced by a criterion when ports are named (step 47).","- **C12 (direction bit):** needed when no order is kept. Not needed as a separate item once two different turns have fired in a known order, because the move they leave holds it (step 26f). When ports are named, a criterion replaces it (step 47).")
a="Its step 26d adds that \"a acts on x\" and \"x acts on a\" give opposite signs, which cancel when every positive pair fires."
s=rep(s,a,a+" Step 26f then shows that this open question and the order sign are one item: the net move left by a set of independent actors, each fired once, is the same information as who fired first in each other pair. [finite, every set of four on two cells: `OrderScan.py`]")
save(p,s)
# FRAMEWORK
p='FRAMEWORK.md'; s=load(p)
l=line(s,'        - *Link to step 47.*')
s=rep(s,l,l+"""
    - **26f. The order sign is the order of firing** (added Dec 26, after Billy asked to follow the math on step 47). The full run is in `related/Order-is-the-sign.md`. A trace of turns leaves a net move g.
        - *The exact condition.* The net move gives a direction at every crossing exactly when it leaves no item where it was. If no item stays, let M v be the item whose displacement is v, and let s(u, v) = B(u, M v). Then s(u, v) ⊕ s(v, u) = B(u, v), so the two halves differ at every crossing. If an item y stays, the turn by y respects g and swaps an other pair, so nothing read from g directs that pair. [Lean, every size, no axioms: `half_of_B`, `gives_step47_bit`, `half_respects_symmetry`, `fixed_item_loses_direction`, `checks/OrderIsTheSign.lean`; all 6 moves on one cell and all 720 on two: `checks/OrderScan.py`]
        - *What the half says.* Let each independent actor fire once. Then s(b, a) = 1 exactly when b is other to a and a fired earlier. Words multiplied with a running count of s obey the sign law. [Lean, every size: `reads_other_and_earlier`, `half_makes_signed_words`; all 20,160 ordered frames on two cells: `checks/OrderScan.py`] So the sign needs no new primitive once the order is kept. That physical words are these words remains a reading.
        - *How many turns.* One turn leaves its own actor in place, so it is never enough. An item silent to every actor that fired also stays. So it takes as many turns as there are independent items: two for one pair. [Lean, every size: `one_turn_fixes_its_actor`, `silent_to_all_stays`; that this many suffice: `checks/OrderScan.py`] On one pair the record is one bit, the least possible, and it settles all three crossings. [`checks/obl/09_order_is_direction.obl`, 48 judgments]
        - *What the record had.* For one pair, the Dec 21 conversation reads the order of two turns from the move they leave (`main.md:3411`), and `3-studies/exchange-and-witnesses/frame-query-01a290db/Result.md` gives the condition for one pair. New here: every size, the sign, step 47 and firing order as one item. The mathematics is close to the known Wall form (arXiv:1607.02590, read as a search summary only).""")
s=rep(s,"One bit is always left, which of a and T_x(a) fires, that is, the orientation of the crossing.","The two left are themselves other to each other, and their sum is x. So the bit is a direction between two others. *Corrected later on Dec 26 (step 26f):* this step first said that no record of profiles can supply that bit. A marked item m does tell a from a ⊕ x, by plain comparison, at every target other to m, and not at a target silent to m. The order of firing tells them apart at every target. What always remains is a rule that says which of the two to use, because every rule has a partner. [Lean, every size, no axioms: `step47_pair_is_an_other_pair`, `mark_tells_pair_apart`, `silent_mark_does_not`, `partner_rule`, `checks/OrderIsTheSign.lean`]")
s=rep(s,"- one orientation bit per crossing pair, which no record of profiles can supply.","- a direction at each crossing, which the order of firing supplies (step 26f).")
s=rep(s,"- whether order leaves a trace: one global bit, or","- a record of which actor fired first (step 26f). It was listed as two items: the order sign, and one orientation bit per crossing pair (step 47). As the sign, it is whether order leaves a trace: one global bit, or")
s=rep(s,"- one orientation bit per crossing pair, which no record of profiles supplies (step 47);\n","")
l=line(s,'- **C12. Direction.**'); i=l.index("**Settled by the math (chain step 47):**")
s=rep(s,l,l[:i]+"**Settled by the math (chain steps 26f and 47):** both statements hold, each in its own setting. When no order is kept, a direction at each crossing has to be supplied, as the Dec 20 statement says. Once two different turns have fired in a known order, the move they leave holds the direction, as the Dec 21 withdrawal says (its own argument, `main.md:3411`, is this one for one pair). Where the record names its ports outright (as on the seven-port receiver), the symmetry is already broken. In every case a rule must still say which of the two actors to use, and that is the selection criterion (C17).")
save(p,s)
p='README.md'; s=load(p)
s=rep(s,"whether order leaves a trace (one bit, step 26a); a symmetry-breaking record; one orientation bit per crossing; the selection criterion;","a record of which actor fired first (step 26f; it is both the order sign of step 26a and the orientation bit of step 47); a symmetry-breaking record; the selection criterion;"); save(p,s)
p='STATUS.tsv'; s=load(p).rstrip('\n')+'\n'
s+='26f\tThe order sign, step 47\'s bit and the order of firing are one item: a net move directs every crossing exactly when it leaves no item in place, and its half of B reads "other, and fired earlier"\tchecks/OrderIsTheSign.lean; checks/OrderScan.py; checks/obl/09_order_is_direction.obl\tall sizes, at most propext + finite (all moves on one and two cells) + 48 .obl judgments\tyes (one pair)\n'; save(p,s)
p='tools/run_all.sh'; s=load(p); s=rep(s,"SignBit TwiceTurn; do","SignBit TwiceTurn OrderIsTheSign; do"); s=rep(s,"TwiceTurnScan NoDirectionScan; do","TwiceTurnScan NoDirectionScan OrderScan; do"); save(p,s)
