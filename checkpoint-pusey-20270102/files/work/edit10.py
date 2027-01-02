O='/tmp/claude-0/s/503938981348/scratchpad/out/'
load=lambda p:open(p,encoding='utf8').read()
def save(p,s): open(p,'w',encoding='utf8').write(s)
def rep(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:90]); return s.replace(a,b)
line=lambda s,st:next(l for l in s.split('\n') if l.startswith(st))
s=load(O+'WhatIsLeft.lean'); save('checks/WhatIsLeft.lean',rep(s,"at most one witness is left. Lean 4.15.0","at most one witness is left (step 70). Lean 4.15.0"))
save('checks/LeftScan.py',load(O+'LeftScan.py'))
for a in('15a_two_witnesses_nothing_left','15b_three_witnesses_one_left'): save(f'checks/obl/{a}.obl',load(O+a+'.obl'))
p='checks/obl/README.md'; s=load(p); l=line(s,'| `14a_ties'); save(p,rep(s,l,l+"\n| `15a_two_witnesses_nothing_left.obl`, `15b_three_witnesses_one_left.obl` | Step 70 (added Dec 26): for each of the 6 full sets of facts about two witnesses no word is left over (infeasible); for each of the 45 about three, every word left over acts (forced) | 51 |"))
r=load(O+'What-is-left.md'); r=rep(r,"The run after step 68, one level deeper.\n","The run after step 68, one level deeper.\n\n*Note on saving, Dec 26:* Billy said to push this result. It is step 70 of `CHAIN.md`, and steps 60 and 66 point to it. The checks are `checks/WhatIsLeft.lean`, `checks/LeftScan.py`, `checks/obl/15a` and `15b`.\n"); save('related/What-is-left.md',r)
r=load('related/Two-witnesses.md'); a="For every size, this is a known theorem about charges (Witt), which I cite and did not prove here."; save('related/Two-witnesses.md',rep(r,a,a+" *Added Dec 26:* step 70 now proves it (`What-is-left.md`, section 2)."))
p='related/PUSEY.md'; s=load(p); save(p,rep(s,"and finds the kept item and the disclosed trace among them.","and finds the kept item and the disclosed trace among them. `What-is-left.md` shows that when every fact is held, at most one witness is left."))
p='CHAIN.md'; s=load(p)
s=rep(s,"plus steps 51–68 (Dec 26)","plus steps 51–70 (Dec 26)")
l=line(s,'- **60. The witness of a step is a record'); s=rep(s,l,l+" Step 70 reaches one pair from the other side: it is what is left of any odd world when every fact is held (the link is my reading).")
s=rep(s,"for every size it is Witt's theorem on charges, cited]","every size: step 70]")
a='**How this fits steps 46–48.**'
s=rep(s,a,"""- **70. Hold every fact, and at most one witness is left.** This holds for any world with the charge of step 23 in which nothing is silent to everything: any number of started pairs, disclosures and held facts.
  - *At most one.* When no more facts can be added, every word left over acts. Two of them that were silent to each other would sum to a readable word, one more fact (step 61). So they are all other to each other, and what is left is nothing, or exactly the three meanings of one other pair. [all sizes: `all_left_are_other`, `at_most_one_witness_is_left`, `if_anything_a_whole_witness`, `WhatIsLeft.lean`; finite, all full sets for up to four witnesses, a sample of the 25,245 for five, and grown worlds: `LeftScan.py`; `.obl`: `checks/obl/15a`, `15b`]
  - *Odd leaves one, even leaves none.* Count readable words as +1 and acting words as −1. A witness multiplies the sum by −2, a disclosure by 2, and a held fact halves it. So the parity of the number of witnesses decides. This also gives the number of facts in step 66 for every size. [all sizes: `others_cancel`, `silent_come_in_like_pairs`, `odd_leaves_one_even_leaves_none`, `number_of_facts`]
  - *The witness that cannot be known away.* A world grown from one witness is odd, so with every fact held exactly one witness is always left.
  - *A witness can be made of witnesses.* What is left has the words, comparisons and charge of a single started pair. With five witnesses and facts that each need four of them (2,592 sets), no word about one or two of the five touches it. Translated into a sixth, it gives complete knowledge in which every fact needs at least four witnesses. [finite: `LeftScan.py`]
  - Known on the physics side as Kramers' theorem (1930) and the five-qubit code. Report: `related/What-is-left.md`.

"""+a); save(p,s)
p='STATUS.tsv'; s=load(p).rstrip('\n')+'\n'
s+='70\tHold every fact and at most one witness is left: nothing for an even number of witnesses, exactly one for an odd number; a witness can be made of witnesses\tchecks/WhatIsLeft.lean; checks/LeftScan.py; checks/obl/15a, 15b\tall sizes + finite + 51 .obl judgments\tyes (two and three witnesses)\n'; save(p,s)
p='tools/run_all.sh'; s=load(p); s=rep(s,"OnlyReading TwoWitnesses Ties;","OnlyReading TwoWitnesses Ties WhatIsLeft;"); s=rep(s,"TwoWitnessScan TieScan;","TwoWitnessScan TieScan LeftScan;"); save(p,s)
