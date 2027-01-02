O='/tmp/claude-0/s/503938981348/scratchpad/ready/'
load=lambda p:open(p,encoding='utf8').read()
def save(p,s): open(p,'w',encoding='utf8').write(s)
def rep(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:90]); return s.replace(a,b)
line=lambda s,st:next(l for l in s.split('\n') if l.startswith(st))
# files
s=load(O+'WhatFiringMakes.lean'); save('checks/WhatFiringMakes.lean',rep(s,"/-! # What the firing rule can ever make. Lean 4.15.0 core, no Mathlib.\n","/-! # What the firing rule can ever make (steps 61 and 58). Lean 4.15.0 core, no Mathlib.\nSee `related/What-firing-makes.md`.\n"))
s=load(O+'OneWitness.lean'); s=rep(s,"/-! # What grows from one witness. Lean 4.15.0 core, no Mathlib.\n","/-! # What grows from one witness (step 62). Lean 4.15.0 core, no Mathlib. See `related/From-one-witness.md`.\n"); save('checks/OneWitness.lean',rep(s,"(step on what firing makes)","(step 61)"))
save('checks/MadeScan.py',load(O+'MadeScan.py')); s=load(O+'GrowScan.py'); save('checks/GrowScan.py',rep(s,"Plain Python.\n","Plain Python.\nStep 62; see related/From-one-witness.md.\n"))
for a in('10a_firing_keeps_charge_one_pair','10b_firing_keeps_charge_two_pairs','10c_charge_one_pair','10d_charge_two_pairs','11_one_witness'): save(f'checks/obl/{a}.obl',load(O+a+'.obl'))
p='checks/obl/README.md'; s=load(p); l=line(s,'| `09_order')
save(p,rep(s,l,l+"\n| `10a` to `10d` (`firing_keeps_charge`, `charge`) | Step 61 (added Dec 26): a charged pair that fires makes a charged meaning, forced; a charged silent pair would not; the charge costs one paid change for each pair | 15 |\n| `11_one_witness.obl` | Step 62 (added Dec 26): with one made item J kept, exactly one of m and m + J acts, for every m silent to J and every choice of J | 33 |"))
r=load(O+'What-firing-makes.md')
r=rep(r,"let it repeat for ever.\n","let it repeat for ever.\n\n*Note on saving, Dec 26:* Billy said to push this result. It is step 61 of `CHAIN.md`, and steps 23, 28 and 58 are updated. The checks are `checks/WhatFiringMakes.lean`, `checks/MadeScan.py` and `checks/obl/10a` to `10d`. *Corrected by step 62* (`From-one-witness.md`): section 4 speaks about two pairs. On three pairs, with one made item kept, both an i and a full silent set do appear.\n")
save('related/What-firing-makes.md',r)
r=load(O+'From-one-witness.md')
r=rep(r,"It follows `What-firing-makes.md`.\n","It follows `What-firing-makes.md`.\n\n*Note on saving, Dec 26:* Billy said to push this result. It is step 62 of `CHAIN.md`, and steps 27, 28 and 59, the supplied lists and `NEXT.md` item 8a are updated. The checks are `checks/OneWitness.lean`, `checks/GrowScan.py` and `checks/obl/11_one_witness.obl`.\n")
save('related/From-one-witness.md',r)
p='related/PUSEY.md'; s=load(p); save(p,rep(s,"`Order-is-the-sign.md` then joins the sign, step 47 and the order of firing.","`Order-is-the-sign.md` then joins the sign, step 47 and the order of firing. `What-firing-makes.md` and `From-one-witness.md` follow the firing rule on: what it can ever make, and where the complex numbers come from."))
# CHAIN
p='CHAIN.md'; s=load(p)
s=rep(s,"plus steps 51–60 (Dec 26)","plus steps 51–62 (Dec 26)")
l=line(s,'23. **Charge is conserved'); s=rep(s,l,l+" The firing rule keeps charge by itself, whoever may fire (step 61).")
l=line(s,'27. **The light cone.**'); s=rep(s,l,l+" The complex scalar that adds y need not be put in: with one disclosure it is a kept item (step 62).")
l=line(s,'    - **From two cells on, i is forced.**'); s=rep(s,l,l+" The condition that every turn acts does not hold in the worlds the chain has reached (step 61). It does hold among the items silent to a kept item, and there the i is that item (step 62).")
l=line(s,'- **58. The start fixes the weights too.**'); s=rep(s,l,l+" The flip is proved for every round: x + y leads after every odd round and trails after every even one, so the present counts show whether the number of rounds is even or odd. [all rounds: `two_beat`, `WhatFiringMakes.lean`]")
i=s.index('- **60. The witness of a step is a record'); j=s.index('\n\n**How this fits steps 46–48.**',i)
s=s[:j]+"""
- **61. Firing keeps charge, so some meanings are never made.** On signed words the firing rule is the bracket: two others give twice their product, and a silent pair gives nothing. [`firing_is_the_bracket`] If the start words square to −1, every word ever made squares to −1, which is what step 26c needs of a word that acts. If every start item is charged (step 23), every meaning ever made is charged. [all sizes, any depth: `every_made_word_squares_to_the_sign`, `every_made_meaning_is_charged`, `WhatFiringMakes.lean`; `.obl`: `checks/obl/10a` to `10d`]
  - *Never made:* "neither", and the sum of two silent charged items. In step 59's world, firing makes 10 of the 15 meanings. The other five include u + v + t, the difference between the trace and its meaning. [all sizes: `neither_is_never_made`, `silent_pair_fuses_uncharged`; finite: `MadeScan.py`]
  - *An i silent to everything is never made by firing.* On two pairs, the words of a connected start contain one exactly when all 15 meanings are made, and exactly when three mutually silent words a, b, a + b are made. [all sizes: `made_by_firing_is_not_central`; finite, 15,338 starts of up to seven items: `MadeScan.py`]
  - The mathematics is known (Cuypers, arXiv:2603.08373). That Obelisk's rule is this bracket is my reading. Report: `related/What-firing-makes.md`.
- **62. A world grown from one witness is quaternionic, and a kept item is the i.** This is about formulations that disclose traces (step 59), not about the bare frame (step 60).
  - *Only the number of disclosures matters.* Which trace is disclosed, and how its reader reads it, drop out. After k disclosures, with n = 2^k, firing makes 2n² + n meanings (3, 10, 36, 136), and 2n² − n are not made, counting "neither". [all sizes, for the charged count: `disclosure_counts`, `count_formula`, `OneWitness.lean`; that all charged meanings are made: finite, every choice for one and two disclosures, samples for three and four, `GrowScan.py`]
  - *Always quaternionic.* The made meanings lead by 2n for every k, and the sign of that lead decides the number system. A second pair put in the start turns the sign, and the world becomes real. [all sizes: `charged_always_lead`, `fresh_pair_counts`]
  - *What acts is never what is read.* A word that acts squares to −1; a word that can be read as ±1 squares to 1. [`acting_is_not_reading`]
  - *Keep one made item J.* Among the items silent to J, exactly one of m and m + J acts, and the other can be read. J is a central i for them. [all sizes: `kept_item_pairs_acting_with_reading`, `kept_item_makes_readable`; `.obl`: `checks/obl/11_one_witness.obl`] Apart from J, every meaning of the remaining pairs is made. [finite: `GrowScan.py`]
  - *The light cone.* With one disclosure and any kept J, exactly three readable words stay silent to J, and they give step 27's t² − x² − y² − z², with J as the complex scalar. [finite, all 10 choices of J: `GrowScan.py`]
  - Known on the physics side (Baez, arXiv:2006.14741 and 1101.5690). Report: `related/From-one-witness.md`."""+s[j:]
i=s.index('- **59. A second pair comes from disclosing'); a="It is whether any admitted interaction discloses a trace."; assert s.count(a)==1
s=s.replace(a,a+" If one does, the only thing about the disclosures that matters is their number (step 62).")
l=line(s,'- a record that breaks the symmetry'); s=rep(s,l,l[:-1]+". A kept item is such a record, and it also gives the complex scalar (step 62);")
s=rep(s,"A complex scalar is supplied only for the light cone (step 27) and for continuous phases.","A complex scalar is not a separate item: with one disclosure it is a kept item, and with the real weights of step 9 it gives the light cone (step 27) and continuous phases (step 62).")
save(p,s)
# FRAMEWORK
p='FRAMEWORK.md'; s=load(p); q=len([x for x in s.split('"')])
s=rep(s,"*Reduction:* charge conservation is not an added law. It is which actors may fire.","*Reduction:* charge conservation is not an added law. It is which actors may fire. *Added later on Dec 26:* it does not even depend on that. When a charged pair fires, the meaning it makes is charged, so from a charged start nothing else ever acts. [Lean, every size, no axioms: `every_made_meaning_is_charged`, `checks/WhatFiringMakes.lean`; `CHAIN.md` step 61]")
l=line(s,'27. **The light cone.**'); s=rep(s,l,l+" *Added later on Dec 26:* the complex scalar need not be put in. In a world grown from one witness by one disclosure, keep any one made item J. Exactly three readable words stay silent to J, their product is J up to sign, and they give this same form. Without a kept item there are five. [`checks/GrowScan.py`, all 10 choices of J; `CHAIN.md` step 62]")
l=line(s,'    - **The one-cell condition does not carry over.**'); s=rep(s,l,l+"""
    - **When every turn acts** (added Dec 26). The condition above does not hold in the worlds the chain has reached, because firing makes only charged items and only they act. [Lean, every size: `every_made_word_squares_to_the_sign`, `made_by_firing_is_not_central`, `checks/WhatFiringMakes.lean`] It does hold among the items silent to a kept charged item J. There, exactly one of m and m ⊕ J acts, and the i is J itself. [Lean, every size: `kept_item_pairs_acting_with_reading`, `kept_item_makes_readable`, `checks/OneWitness.lean`; `CHAIN.md` steps 61 and 62, `related/From-one-witness.md`]""")
s=rep(s,"it follows from the sign bit once every turn acts, step 28), the trace rule","it follows from the sign bit once every turn acts, step 28; corrected later on Dec 26: a complex scalar is a kept item once one trace is disclosed, so it is not a separate item, `CHAIN.md` step 62), the trace rule")
s=rep(s,"A complex scalar is supplied only for the light cone (step 27) and for continuous phases.","A complex scalar is not a separate item: with one disclosure it is a kept item, and with the real weights of step 9 it gives the light cone (step 27) and continuous phases (`CHAIN.md` step 62).")
assert len(s.split('"'))==q; save(p,s)
p='README.md'; s=load(p); s=rep(s,"a symmetry-breaking record; the selection criterion;","a symmetry-breaking record (a kept item is one, and once a trace is disclosed it is also the i of the complex numbers, step 62); the selection criterion;"); s=rep(s,"a complex scalar for the light cone and continuous phases only, and,","and,"); save(p,s)
p='NEXT.md'; s=load(p); l=line(s,'8a.'); s=rep(s,l,l+" Added Dec 26: if a formulation does disclose, the only datum is the number of disclosures (step 62)."); save(p,s)
p='STATUS.tsv'; s=load(p).rstrip('\n')+'\n'
s+='61\tFiring is the bracket and keeps charge: every word ever made squares to -1; neither, sums of silent charged items, and a central i are never made\tchecks/WhatFiringMakes.lean; checks/MadeScan.py; checks/obl/10a to 10d\tall sizes, any depth + finite + 15 .obl judgments\tyes (one and two pairs)\n'
s+='58b\tOn one pair from the minimal start the lead reverses every round, for ever\tchecks/WhatFiringMakes.lean (two_beat)\tall rounds\tn/a\n'
s+='62\tGrown from one witness: only the number of disclosures matters; always quaternionic; a kept made item is the i, and with one disclosure gives the light cone\tchecks/OneWitness.lean; checks/GrowScan.py; checks/obl/11_one_witness.obl\tall sizes for the counts and the kept item + finite + 33 .obl judgments\tyes (two pairs)\n'
save(p,s)
p='tools/run_all.sh'; s=load(p); s=rep(s,"TwiceTurn OrderIsTheSign; do","TwiceTurn OrderIsTheSign WhatFiringMakes OneWitness; do"); s=rep(s,"NoDirectionScan OrderScan; do","NoDirectionScan OrderScan MadeScan GrowScan; do"); save(p,s)
