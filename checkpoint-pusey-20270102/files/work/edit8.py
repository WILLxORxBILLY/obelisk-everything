O='/tmp/claude-0/s/503938981348/scratchpad/out/'
load=lambda p:open(p,encoding='utf8').read()
def save(p,s): open(p,'w',encoding='utf8').write(s)
def rep(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:90]); return s.replace(a,b)
line=lambda s,st:next(l for l in s.split('\n') if l.startswith(st))
s=load(O+'TwoWitnesses.lean'); save('checks/TwoWitnesses.lean',rep(s,"/-! # It takes two witnesses to make a fact. Lean","/-! # It takes two witnesses to make a fact (step 66). Lean"))
save('checks/TwoWitnessScan.py',load(O+'TwoWitnessScan.py'))
for a in('13a_acting_is_odd','13b_nine_words_no_table','13c_facts_are_relations'): save(f'checks/obl/{a}.obl',load(O+a+'.obl'))
p='checks/obl/README.md'; s=load(p); l=line(s,'| `12_only'); save(p,rep(s,l,l+"\n| `13a_acting_is_odd.obl`, `13b_nine_words_no_table.obl`, `13c_facts_are_relations.obl` | Step 66 (added Dec 26): a word acts exactly when it touches an odd number of started pairs; the nine readable words between two pairs have no table of fixed answers (infeasible), and one fewer rule leaves it free; every readable word is about both | 15 |"))
r=load(O+'Two-witnesses.md'); r=rep(r,"The next run of the Obelisk algorithm, after step 64.\n","The next run of the Obelisk algorithm, after step 64.\n\n*Note on saving, Dec 26:* Billy said to push this result. It is step 66 of `CHAIN.md`, and step 64 points to it. The checks are `checks/TwoWitnesses.lean`, `checks/TwoWitnessScan.py` and `checks/obl/13a` to `13c`.\n"); save('related/Two-witnesses.md',r)
p='related/PUSEY.md'; s=load(p); save(p,rep(s,"`Physics-items.md` shows that the four physics items are not separate items.","`Physics-items.md` shows that the four physics items are not separate items. `Two-witnesses.md` shows what a start with two pairs forces, and finds this report's square there as the whole set of facts."))
p='CHAIN.md'; s=load(p)
s=rep(s,"plus steps 51–65 (Dec 26)","plus steps 51–66 (Dec 26)")
l=line(s,'  - *As many facts as disclosures.*'); s=rep(s,l,l+" This is the case of one started pair; step 66 has the general count.")
a='**How this fits steps 46–48.**'
s=rep(s,a,"""- **66. It takes two witnesses to make a fact.** This is about a start with more than one other pair, which is supplied (steps 56 and 60). The started pairs are silent to each other. Call each one a witness.
  - *Acting is odd, reading is even.* A word acts exactly when it touches an odd number of witnesses, and it can be read as ±1 exactly when it touches an even number. "Odd" is the charge of step 23. So no fact is about one witness alone. [any number of witnesses: `odd_touched_is_the_charge`, `no_fact_about_one_alone`, `TwoWitnesses.lean`; `.obl`: `checks/obl/13a_acting_is_odd.obl`]
  - *Between two witnesses there are nine readable words, each about both.* They are the Mermin–Peres square, so no table of fixed answers fits them. [`two_witnesses_read_relations`, `no_table_for_the_nine`; `.obl`: `13b`, `13c`]
  - *Complete knowledge is a translation.* Three matched answers can be held together exactly when the matching keeps every product. There are 24 such translations, and they are rotations, never mirror images. [`complete_knowledge_is_translation`, `twenty_four`; rotations: `TwoWitnessScan.py`] With one kept, each of the other six words reads 0.
  - *The count.* Facts that can be held together = disclosures + 2 for each pair of witnesses. [finite, up to four witnesses and two disclosures: `TwoWitnessScan.py`; for every size it is Witt's theorem on charges, cited]
  - *Two i's.* If each witness keeps an item (step 62), whether the two i's go the same way round is a readable word about both, and no actor that leaves both alone can change it. [finite: `TwoWitnessScan.py`] Report: `related/Two-witnesses.md`.

"""+a)
save(p,s)
p='STATUS.tsv'; s=load(p).rstrip('\n')+'\n'
s+='66\tIt takes two witnesses to make a fact: acting is odd, reading is even; two started pairs give nine joint words (the Mermin-Peres square); complete knowledge is one of 24 translations; facts = disclosures + 2 per pair of witnesses\tchecks/TwoWitnesses.lean; checks/TwoWitnessScan.py; checks/obl/13a to 13c\tany number of witnesses (odd/even) + two-witness results decided by the kernel + finite count + 15 .obl judgments\tyes (two and three pairs)\n'; save(p,s)
p='tools/run_all.sh'; s=load(p); s=rep(s,"OneWitness OnlyReading","OneWitness OnlyReading TwoWitnesses"); s=rep(s,"GrowScan ReadingScan;","GrowScan ReadingScan TwoWitnessScan;"); save(p,s)
