O='/tmp/claude-0/s/503938981348/scratchpad/out/'
load=lambda p:open(p,encoding='utf8').read()
def save(p,s): open(p,'w',encoding='utf8').write(s)
def rep(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:90]); return s.replace(a,b)
line=lambda s,st:next(l for l in s.split('\n') if l.startswith(st))
for f in('BornFromPools.lean','BornScan.py','NeverKnownAway.lean','Ties.lean'): save('checks/'+f,load(O+f))
r=load(O+'Rigour-second-round.md')
r=rep(r,"\n\n**Result:**","\n\n*Note on saving, Dec 26:* Billy said to push this. Section 1 is step 78 in `CHAIN.md`. Steps 41 and 64 are corrected, step 67 has a dated note, and the labels are updated.\n\n**Result:**"); save('related/Rigour-second-round.md',r)
p='related/Rigour-pass.md'; s=load(p)
s=rep(s,"## 4. Still not proved here\n","## 4. Still not proved here\n\n*Later on Dec 26:* the second round, `Rigour-second-round.md`, settles all five, and also the two short proofs by hand in section 1.\n"); save(p,s)
p='related/PUSEY.md'; s=load(p)
s=rep(s,"which were corrected, and which are still open.","which were corrected, and which are still open. `Rigour-second-round.md` settles those, and shows that the odds between the forced points need only whole-number counts (step 78)."); save(p,s)
p='related/Physics-items.md'; s=load(p)
s=rep(s,"by a known theorem (Gleason, 1957). I cite it. I did not prove it here.","by a known theorem (Gleason, 1957). I cite it. I did not prove it here. *Corrected later on Dec 26:* if pooled records can be answers, whole-number counts and one pair are enough, and it is proved here (`CHAIN.md` step 78).")
s=rep(s,"- The real weights are still supplied. The example 3r + 4w needs only whole numbers.","- The real weights are still supplied. The example 3r + 4w needs only whole numbers. *Later on Dec 26:* so does Born's rule (`CHAIN.md` step 78).")
save(p,s)
p='FRAMEWORK.md'; s=load(p)
a="The rival (1 + t³)/2 of part (c) breaks it there. [`CHAIN.md` step 64]"
s=rep(s,a,a+" *Corrected later on Dec 26:* neither real weights nor two pairs are needed. If pooled records with whole-number counts can be answers, the same premise and shares that add up give Born's rule from one pair on, with no cited theorem. [`checks/BornFromPools.lean`; `CHAIN.md` step 78]")
s=rep(s,"- the weights between the forced points (step 41);\n- the real completion (step 9);\n","- the weights between the forced points (step 41); the counts settle them once pooled records can be answers and the same record always has the same share (`CHAIN.md` step 78);\n- the real completion (step 9);\n")
save(p,s)
p='CHAIN.md'; s=load(p)
s=rep(s,"steps 51–76 (Dec 26)","steps 51–78 (Dec 26)")
s=rep(s,"The premise that settles the weights in between is that an answer has the same share in every menu, asked of pools with real weights and on two pairs or more (steps 64 and 67).","The premise that settles the weights in between is that an answer has the same share in every menu, asked of pooled records. Whole-number counts and one pair are enough (step 78, which corrects this line; steps 64 and 67).")
s=rep(s,"the same premise gives Born's rule by Gleason's theorem (1957), cited and not proved here.","the same premise gives Born's rule by Gleason's theorem (1957), cited and not proved here. Corrected by step 78: with pooled answers it needs one pair and no cited theorem.")
l=next(x for x in s.split('\n') if x.startswith("  - So on words the premise gives a polytope larger than the quantum states."))
s=rep(s,l,l+"\n  - *Note, later on Dec 26 (the Pusey session):* the two tables above stand for word answers. The cost is smaller than the line above says: if pooled records can be answers, whole-number counts and one cell are enough (step 78).")
s=rep(s,"at most k: the counting step `no_more_facts_than_disclosures`; finite, k up to 3: `ReadingScan.py`]","at most k: `number_of_facts_exact`, `NeverKnownAway.lean`; finite, k up to 3: `ReadingScan.py`]")
s=rep(s,"[finite, up to four witnesses and two disclosures: `TwoWitnessScan.py`; every size: step 70]","[all sizes: `number_of_facts_exact`, `NeverKnownAway.lean`; finite, up to four witnesses and two disclosures: `TwoWitnessScan.py`]")
s=rep(s,"[all sizes: `others_cancel`, `silent_come_in_like_pairs`, `odd_leaves_one_even_leaves_none`, `number_of_facts`]","[all sizes: `others_cancel`, `silent_come_in_like_pairs`, `odd_leaves_one_even_leaves_none`, `number_of_facts`; from the start to the exact number: `sum_exact`, `number_of_facts_exact`, `NeverKnownAway.lean`]")
s=rep(s,"and the world becomes real. [all sizes: `charged_always_lead`, `fresh_pair_counts`]","and the world becomes real. [all sizes: `charged_always_lead`, `fresh_pair_counts`] In our own terms: with every fact held, an odd number of witnesses leaves exactly three meanings that act and are other to each other, which is the table of i, j, k; an even number leaves only ±1. [all sizes: `odd_world_leaves_one_witness`, `even_world_leaves_nothing`, `NeverKnownAway.lean`]")
i=s.index("[short proof by hand in `related/Rigour-pass.md`"); j=s.index("]",i)
s=s[:i]+"[all sizes: `shape_of_full_ties`, `at_most_one_alone`, `alone_only_beside_couples`, `Ties.lean`; finite, 3, 4 and 5 witnesses: `TieScan.py`"+s[j:]
i=s.index("at most one new fact in the closed case, all sizes: `closed_gap_has_one_new_fact`"); j=s.index("and finite, all cases for two and three witnesses",i)
s=s[:i]+"all sizes, `NeverKnownAway.lean`: something always fits, `gap_always_has_a_new_fact`; exactly one in the closed case, `closed_gap_has_one_new_fact`; exactly four in the open case, `open_gap_has_four`, `open_gap_has_no_fifth`; also `closed_gap`, `open_gap`; "+s[j+4:]
s=rep(s,"`any_kind_to_any_other`, `AnyQuestion.lean`; the same by firings,","`any_kind_to_any_other`, `AnyQuestion.lean`; that every independent fact has a word that picks it out: `double_silence`, `NeverKnownAway.lean`; the same by firings,")
step='''- **78. The odds between the forced points need only counts.** This corrects step 41 and the last points of steps 64 and 67. A pooled record is a sum of records with whole-number counts (step 9).
  - *Born's rule from counts.* Suppose that the shares in a menu add up to the whole, that a share belongs to the record alone, and that pooled records can be answers. Then the share of a pooled record is the reading of each of its words, times its count, added up. No real number, no second pair and no cited theorem is used. [any number of pairs, for any set of answers that is closed under pooling and has complements: `shares_add`, `born`, `BornFromPools.lean`]
  - *Example.* With the fact r held, every word other to r reads 0 (step 64). So the answer 5 + 3r + 4w gets 8 of 10. [`three_four_five`]
  - *One pair, both ways.* If shares are never negative, the readings of the three words satisfy x² + y² + z² ≤ (whole)², and every such point gives a rule that meets the premises. The answers here are step 27's cone. [`one_pair_forward`, `one_pair_back`]
  - *Step 67's tables.* A pooled answer refuses each of them: 2 − X − Y − Z gets −1 of 4, and one pooled record of two pairs gets −28 of 176. [whole numbers; that the two-pair record is an answer is sampled: `BornScan.py`]
  - *Each premise is needed.* Offer only the word answers and their pools, and step 67's one-cell table passes. Let a share depend on more than the record, and "the answer listed first gets everything" passes. Drop the sum, and "every answer gets 1" passes. [`BornScan.py`]
  - What stays supplied is those three premises. The result is known (Busch 2003, quant-ph/9909073; Caves, Fuchs, Manne and Renes 2004, quant-ph/0306179); the whole-number version and its place in the chain are ours. That the three premises are what an answer means is a reading. Report: `related/Rigour-second-round.md`.

'''
s=rep(s,"**How this fits steps 46–48.**",step+"**How this fits steps 46–48.**")
s=rep(s,"- the weights between the forced points (step 41). In the process they are the start's counts (step 58);","- the weights between the forced points (step 41). In the process they are the start's counts (step 58), and for answers the counts settle them once pooled records can be answers and the same record always has the same share (step 78);")
save(p,s)
p='STATUS.tsv'; s=load(p)
def cell(k,a,b):
    global s
    l=line(s,k+'\t'); s=rep(s,l,rep(l,a,b))
cell('64','Born between the forced points rests on one premise and Gleason (cited)','Born between the forced points: step 78')
cell('67','Born needs real-weighted pools (step 9) and two cells','what Born needs beyond words is pooled answers (whole-number counts, one cell: step 78)')
cell('66','checks/TwoWitnesses.lean;','checks/TwoWitnesses.lean; checks/NeverKnownAway.lean;')
s=s.rstrip('\n')+"\n78\tThe odds between the forced points need only whole-number counts: shares that add up, same record same share, and pooled records as answers give Born's rule, from one pair on; one pair is exactly the ball\tchecks/BornFromPools.lean; checks/BornScan.py\tLean core, all sizes + whole-number scan (two-pair example sampled)\tn/a\n"
save(p,s)
p='tools/run_all.sh'; s=load(p)
s=rep(s,"NeverKnownAway SameWorld AnyQuestion","NeverKnownAway SameWorld AnyQuestion BornFromPools"); s=rep(s,"AskScan AskerScan;","AskScan AskerScan BornScan;"); save(p,s)
