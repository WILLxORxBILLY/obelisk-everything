import re
O='/tmp/claude-0/s/503938981348/scratchpad/out/'
load=lambda p:open(p,encoding='utf8').read()
def save(p,s): open(p,'w',encoding='utf8').write(s)
def rep(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:90]); return s.replace(a,b)
line=lambda s,st:next(l for l in s.split('\n') if l.startswith(st))
s=load(O+'OneActOneFact.lean'); save('checks/OneActOneFact.lean',rep(s,"/-! # One act, one fact. Lean","/-! # One act, one fact (step 72). Lean"))
save('checks/ChangeScan.py',load(O+'ChangeScan.py'))
for a in('16a_closed_is_forced','16b_open_is_free'): save(f'checks/obl/{a}.obl',load(O+a+'.obl'))
p='checks/obl/README.md'; s=load(p); l=line(s,'| `15a_two'); save(p,rep(s,l,l+"\n| `16a_closed_is_forced.obl`, `16b_open_is_free.obl` | Step 72 (added Dec 26): let go of one fact from a full set. With two witnesses the act that changes it is forced, apart from the facts that stay (18); with three it is free (45) | 63 |"))
r=load(O+'One-act-one-fact.md'); r=rep(r,"The run after step 70, one level deeper.\n","The run after step 70, one level deeper.\n\n*Note on saving, Dec 26:* Billy said to push this result. It is step 72 of `CHAIN.md`, and step 11 and the supplied list point to it. The checks are `checks/OneActOneFact.lean`, `checks/ChangeScan.py`, `checks/obl/16a` and `16b`.\n"); save('related/One-act-one-fact.md',r)
p='related/PUSEY.md'; s=load(p); save(p,rep(s,"`What-is-left.md` shows that when every fact is held, at most one witness is left.","`What-is-left.md` shows that when every fact is held, at most one witness is left. `One-act-one-fact.md` shows what one act does to the facts held."))
p='CHAIN.md'; s=load(p)
s=re.sub(r"plus steps 51–(\d+) \(Dec 26\)",lambda m:f"plus steps 51–{max(72,int(m[1]))} (Dec 26)",s,count=1)
l=line(s,'11. **What happens next'); s=rep(s,l,l+" When held facts are the whole state of knowledge, the criterion comes down to which fact is let go: with an even number of witnesses the act then follows (step 72).")
a='**How this fits steps 46–48.**'
s=rep(s,a,"""- **72. One act, one fact.** By step 70 the held facts are all that can be known, so an act shows only as a change in them. Like steps 66 to 70, this is about starts with several witnesses, or grown worlds.
  - *One act changes exactly one independent fact, or none.* The changed fact f becomes a + f, which is a fact again, and all that is silent to the act stays. [all sizes, no axioms: `two_changed_facts_share_one`, `replaced_by_a_fact`, `OneActOneFact.lean`]
  - *Distance is disagreement.* If f is held in one full set and g in another, and they are other, then f + g acts, turns f into g, and leaves all that the two share. So the least number of acts between two full sets is the number of facts in which they differ. [all sizes, no axioms: `an_act_settles_one_difference`; finite: `ChangeScan.py`]
  - *Closed is forced, open is free.* Let go of one fact and keep the rest. When nothing was left over (an even number of witnesses), one act changes it and one new fact fills the gap. When one witness was left (odd), there are four of each. The fillers are all other to each other. [`fillers_are_other`, `closed_gap`, `open_gap`; finite, all cases for two and three witnesses, samples for four and five: `ChangeScan.py`; `.obl`: `checks/obl/16a` forced, `16b` free]
  - *The clock.* Repeating the act takes the fact f → a·f → −f → −a·f → f, the quarter turn of step 26c. [`four_step_clock`] In the closed case it is the only change there is while the other facts are kept.
  - What makes a fact be let go stays supplied, and so does whether the act fires once or three times (g or −g). Report: `related/One-act-one-fact.md`.

"""+a)
l=line(s,'- the criterion that selects among allowed actions'); s=rep(s,l,l[:-1]+". For held facts it is which fact is let go; with an even number of witnesses the act then follows, and with an odd number four acts are possible (step 72);")
save(p,s)
p='STATUS.tsv'; s=load(p).rstrip('\n')+'\n'
s+='72\tOne act changes exactly one held fact or none; distance between states of knowledge = facts that differ; let one fact go: one act (forced) when nothing is left over, four (free) when a witness is left; every change is a four-step clock\tchecks/OneActOneFact.lean; checks/ChangeScan.py; checks/obl/16a, 16b\tall sizes + finite + 63 .obl judgments\tyes (two and three witnesses)\n'; save(p,s)
p='tools/run_all.sh'; s=load(p); s=rep(s,"Ties WhatIsLeft","Ties WhatIsLeft OneActOneFact"); s=rep(s,"TieScan LeftScan","TieScan LeftScan ChangeScan"); save(p,s)
