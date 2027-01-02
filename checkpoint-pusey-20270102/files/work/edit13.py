import re
O='/tmp/claude-0/s/503938981348/scratchpad/out/'
load=lambda p:open(p,encoding='utf8').read()
def save(p,s): open(p,'w',encoding='utf8').write(s)
def rep(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:90]); return s.replace(a,b)
line=lambda s,st:next(l for l in s.split('\n') if l.startswith(st))
s=load(O+'WhoAsks.lean'); save('checks/WhoAsks.lean',rep(s,"sees no chance. Lean 4.15.0","sees no chance (step 76). Lean 4.15.0"))
save('checks/AskerScan.py',load(O+'AskerScan.py')); save('checks/obl/18_asker_counted_in.obl',load(O+'18_asker_counted_in.obl'))
p='checks/obl/README.md'; s=load(p); l=line(s,'| `17a_question'); save(p,rep(s,l,l+"\n| `18_asker_counted_in.obl` | Step 76 (added Dec 26): two witnesses ask two others, 12 cases. After the one act the question alone is not held, the question tied to the asker's word is, and so is the old fact tied to the asker's old fact | 48 |"))
r=load(O+'Who-asks.md'); r=rep(r,"The run after step 74, one level deeper.\n","The run after step 74, one level deeper.\n\n*Note on saving, Dec 26:* Billy said to push this result. It is step 76 of `CHAIN.md`, and steps 11, 46 and 74 and the supplied list point to it. The checks are `checks/WhoAsks.lean`, `checks/AskerScan.py` and `checks/obl/18_asker_counted_in.obl`.\n"); save('related/Who-asks.md',r)
p='related/PUSEY.md'; s=load(p); save(p,rep(s,"shows that such a change is a question, and its answer an order.","shows that such a change is a question, and its answer an order. `Who-asks.md` shows that what is known cannot pick the question, and what happens when the asker is counted in."))
p='CHAIN.md'; s=load(p)
s=re.sub(r"plus steps 51–(\d+) \(Dec 26\)",lambda m:f"plus steps 51–{max(76,int(m[1]))} (Dec 26)",s,count=1)
l=line(s,'11. **What happens next'); s=rep(s,l,l+" What is known cannot supply it (step 76).")
l=line(s,'46. **No rule that respects'); s=rep(s,l,l+" The same holds one level up: what is known cannot pick a question (step 76).")
s=rep(s,"Which question is asked stays supplied. The register's D1","Which question is asked stays supplied, and step 76 shows that held facts cannot supply it. The register's D1")
a='**How this fits steps 46–48.**'
s=rep(s,a,"""- **76. What is known cannot pick the next question, and with the asker counted in there is no chance.** For held facts, as in step 74.
  - *Every kind of question looks alike.* Sort questions by which held facts are other to them: 2^s − 1 kinds for s independent facts. There are relabellings that keep every comparison and charge, bring the held facts back as a set, and carry one kind to another. So a rule that uses only what is known cannot choose. [single steps, all sizes: `relabelling_keeps_everything`, `relabelling_moves_the_facts`, `WhoAsks.lean`; every kind to every other, by firings, with the answers kept: finite, 2, 3 and 4 witnesses, `AskerScan.py`]
  - *No priority, no memory.* If all kinds are equally likely, a given fact survives one question with chance (2^(s−1) − 1)/(2^s − 1), always below one half. [`a_fact_survives_less_than_half`]
  - *Count the asker in.* Let the asker be witnesses with facts of their own: the world holds f, the asker holds β and has a word α other to β. The act f + g + α asks g. After it, g agrees with α and f agrees with β are held, g alone is not, and three more firings bring everything back. So the question is one act with no chance and no loss. [all sizes, no axioms: `asking_is_one_act`; 360 random cases: `AskerScan.py`; `.obl`: `checks/obl/18_asker_counted_in.obl`]
  - Which question is asked stays supplied. That a last asker would be step 70's left-over witness is a reading. Report: `related/Who-asks.md`.

"""+a)
s=rep(s,"the question says which fact is let go and which act fires (steps 72 and 74);","the question says which fact is let go and which act fires (steps 72 and 74), and what is known cannot pick it (step 76);")
save(p,s)
p='STATUS.tsv'; s=load(p).rstrip('\n')+'\n'
s+='76\tWhat is known cannot pick the next question (every kind looks alike); with no priority a fact survives one question with chance below one half; with the asker counted in, a question is one reversible act\tchecks/WhoAsks.lean; checks/AskerScan.py; checks/obl/18_asker_counted_in.obl\tall sizes (single relabellings, the asking act) + finite + 48 .obl judgments\tyes (four witnesses)\n'; save(p,s)
p='tools/run_all.sh'; s=load(p); s=rep(s,"OneActOneFact QuestionAndAnswer","OneActOneFact QuestionAndAnswer WhoAsks"); s=rep(s,"ChangeScan AskScan","ChangeScan AskScan AskerScan"); save(p,s)
