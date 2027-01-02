O='/tmp/claude-0/s/503938981348/scratchpad/out/'
load=lambda p:open(p,encoding='utf8').read()
def save(p,s): open(p,'w',encoding='utf8').write(s)
def rep(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:90]); return s.replace(a,b)
line=lambda s,st:next(l for l in s.split('\n') if l.startswith(st))
s=load(O+'Ties.lean'); save('checks/Ties.lean',rep(s,"/-! # Ties between witnesses. Lean","/-! # Ties between witnesses (step 68). Lean"))
save('checks/TieScan.py',load(O+'TieScan.py'))
for a in('14a_ties_that_meet','14b_three_witnesses'): save(f'checks/obl/{a}.obl',load(O+a+'.obl'))
p='checks/obl/README.md'; s=load(p); l=line(s,'| `13a_acting'); save(p,rep(s,l,l+"\n| `14a_ties_that_meet.obl`, `14b_three_witnesses.obl` | Step 68 (added Dec 26): two ties that meet at a witness are silent exactly when they use the same meaning there; a joint word of two witnesses never acts, of three it does; a held fact can be divided out | 6 |"))
r=load(O+'Ties.md'); r=rep(r,"The run after step 66, one level deeper.\n","The run after step 66, one level deeper.\n\n*Note on saving, Dec 26:* Billy said to push this result. It is step 68 of `CHAIN.md`, and steps 59 and 62 and the supplied lists point to it. The checks are `checks/Ties.lean`, `checks/TieScan.py`, `checks/obl/14a` and `14b`.\n"); save('related/Ties.md',r)
p='related/PUSEY.md'; s=load(p); save(p,rep(s,"as the whole set of facts.","as the whole set of facts. `Ties.md` sorts the facts that witnesses can share, and finds the kept item and the disclosed trace among them."))
p='CHAIN.md'; s=load(p)
s=rep(s,"plus steps 51–67 (Dec 26)","plus steps 51–68 (Dec 26)")
s=rep(s,"The premise that settles the weights in between is that an answer has the same share in every menu (step 64).","The premise that settles the weights in between is that an answer has the same share in every menu, asked of pools with real weights and on two pairs or more (steps 64 and 67).")
a="If one does, the only thing about the disclosures that matters is their number (step 62)."; s=rep(s,a,a+" In a start with more pairs, a couple of witnesses that holds one fact has the same words, comparisons and charge as a disclosed trace with its reader (step 68).")
l=line(s,'  - *Keep one made item J.*'); s=rep(s,l,l+" In a start with several witnesses the kept item is forced: any witness tied to two others has one (step 68).")
a='**How this fits steps 46–48.**'
s=rep(s,a,"""- **68. One acts, two know, three make it public.** Like step 66, this is about a start with several other pairs (witnesses), which is supplied. A tie is a readable word about exactly two witnesses.
  - *The sharing law.* Two ties that meet at one witness can be held together exactly when they use the same meaning there. So a witness tied to two others uses one meaning for all its ties, everyone in such a group does too, and two witnesses that share more than one meaning have no tie to anyone else. [any number of witnesses, no axioms: `hub_uses_one_meaning`, `group_of_three_shares_one_meaning`, `sharing_more_excludes_others`, `Ties.lean`; `.obl`: `checks/obl/14a_ties_that_meet.obl`] For 3, 4 and 5 witnesses every full set of ties is made of couples that share all three meanings and groups of three or more that share one. [finite: `TieScan.py`]
  - *The kept item is forced there.* The one meaning of a witness tied to two others acts, and it leaves all its ties alone, so it is step 62's i. A couple that shares everything has none. [`hub_uses_one_meaning`; finite: `TieScan.py`]
  - *A disclosure is a couple that holds one fact,* as far as words can tell. One witness and such a couple, with the fact divided out, has step 59's words, comparisons and charge: 10 act and 6 do not. [`fact_can_be_divided_out`, `couple_is_a_ledger`; finite, all 27 facts of three witnesses: `TieScan.py`]
  - *Acting together takes three.* A joint word of exactly two witnesses never acts. [`two_cannot_act_together`, `with_a_third_they_can`; `.obl`: `checks/obl/14b_three_witnesses.obl`] One joint act of three is enough for firing to make everything that can act. [finite, all 27: `TieScan.py`]
  - So for such a start, the number of disclosures and the kept item are not separate data. What is supplied is how many witnesses there are, which facts are held, and which joint act fires. Report: `related/Ties.md`.

"""+a)
l=line(s,'- a record that breaks the symmetry'); s=rep(s,l,l[:-1]+". In a start with several witnesses, held facts are such a record: a witness tied to two others has a kept item, and a couple that holds one fact is a disclosure (step 68);")
save(p,s)
p='FRAMEWORK.md'; s=load(p)
a="one premise settles the weights in between: an answer has the same share in every menu that contains it."; s=rep(s,a,"one premise, asked of pools with real weights, settles the weights in between: an answer has the same share in every menu that contains it (on single words it is not enough, `CHAIN.md` step 67).")
l=line(s,'- for physics: nothing more, once a formulation'); s=rep(s,l,l[:-1]+". In a start with several witnesses, disclosures and kept items are facts held between witnesses (`CHAIN.md` step 68).")
save(p,s)
p='README.md'; s=load(p); s=rep(s,"it is also the i of the complex numbers, step 62)","it is also the i of the complex numbers, step 62; with several witnesses it is forced by the facts they hold, step 68)"); save(p,s)
p='STATUS.tsv'; s=load(p).rstrip('\n')+'\n'
s+='68\tOne acts, two know, three make it public: ties that meet use one meaning, so couples can share all and groups of three or more share one; the kept item is forced at a hub; a couple with one fact is a disclosure as far as words can tell; acting together takes three\tchecks/Ties.lean; checks/TieScan.py; checks/obl/14a, 14b\tany number of witnesses, no axioms + finite (up to five) + 6 .obl judgments\tyes (two and three witnesses)\n'; save(p,s)
p='tools/run_all.sh'; s=load(p); s=rep(s,"OnlyReading TwoWitnesses;","OnlyReading TwoWitnesses Ties;"); s=rep(s,"ReadingScan TwoWitnessScan;","ReadingScan TwoWitnessScan TieScan;"); save(p,s)
