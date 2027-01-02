import re
O='/tmp/claude-0/s/503938981348/scratchpad/out/'
load=lambda p:open(p,encoding='utf8').read()
def save(p,s): open(p,'w',encoding='utf8').write(s)
def rep(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:90]); return s.replace(a,b)
line=lambda s,st:next(l for l in s.split('\n') if l.startswith(st))
s=load(O+'QuestionAndAnswer.lean'); save('checks/QuestionAndAnswer.lean',rep(s,"and its answer is an order. Lean 4.15.0","and its answer is an order (step 74). Lean 4.15.0"))
save('checks/AskScan.py',load(O+'AskScan.py'))
for a in('17a_question_decides','17b_leftover_moves_questions'): save(f'checks/obl/{a}.obl',load(O+a+'.obl'))
p='checks/obl/README.md'; s=load(p); l=line(s,'| `16a_closed'); save(p,rep(s,l,l+"\n| `17a_question_decides.obl`, `17b_leftover_moves_questions.obl` | Step 74 (added Dec 26): for two witnesses, a full set of facts and an open question force which held facts stay and which go (72); for three, an act of the left-over witness leaves every question's comparisons with the held facts alone, and moves some questions (60) | 132 |"))
r=load(O+'Question-and-answer.md'); r=rep(r,"The run after step 72, one level deeper.\n","The run after step 72, one level deeper.\n\n*Note on saving, Dec 26:* Billy said to push this result. It is step 74 of `CHAIN.md`, and steps 11, 26f and 72 and the supplied list point to it. The checks are `checks/QuestionAndAnswer.lean`, `checks/AskScan.py`, `checks/obl/17a` and `17b`.\n"); save('related/Question-and-answer.md',r)
p='related/PUSEY.md'; s=load(p); save(p,rep(s,"`One-act-one-fact.md` shows what one act does to the facts held.","`One-act-one-fact.md` shows what one act does to the facts held. `Question-and-answer.md` shows that such a change is a question, and its answer an order."))
p='CHAIN.md'; s=load(p)
s=re.sub(r"plus steps 51–(\d+) \(Dec 26\)",lambda m:f"plus steps 51–{max(74,int(m[1]))} (Dec 26)",s,count=1)
l=line(s,'11. **What happens next'); s=rep(s,l,l+" In every case it is which question is asked (step 74).")
s=rep(s,"What makes a fact be let go stays supplied, and so does whether the act fires once or three times (g or −g).","What makes a fact be let go stays supplied, and so does whether the act fires once or three times (g or −g). Step 74 reduces the first to the question asked and the second to an order record.")
l=line(s,'        - *The bare frame is unchanged.*') if any(x.startswith('        - *The bare frame is unchanged.*') for x in s.split('\n')) else None
if l: s=rep(s,l,l+" The answer to a question about held facts is the same kind of record (step 74).")
a='**How this fits steps 46–48.**'
s=rep(s,a,"""- **74. A change is a question, and its answer is an order.** For a full set of held facts, as in steps 70 and 72. A question is a readable word g.
  - *The question decides what goes.* If the answer to g is held, nothing changes. If not, exactly one independent fact f goes, and g alone says which. Then f + g is the act of step 72, and it turns f into g. So for held facts the criterion is one thing: which question is asked. [all sizes, no axioms: `question_says_which_fact_goes`, `fact_and_question_make_an_act`, `QuestionAndAnswer.lean`; `.obl`: `checks/obl/17a_question_decides.obl`]
  - *The answer is an order.* On signed words the act g·f turns the fact f into g, and f·g turns it into −g. The two differ by the sign that order leaves, so the answer is a record of the kind of step 26f. [all sizes, no axioms: `two_orders_two_answers`; sampled, two to five witnesses: `AskScan.py`]
  - *Chance is no priority.* With decision 3 between the question and the old fact, the two orders weigh the same, and the reading is 0, the fair coin of step 64. [`no_priority_is_a_fair_coin`]
  - *Learning is free until full, then one for one.* Asking the old question again leaves both answers open. So an act can be undone, and an answer only if its order was kept. [all sizes, no axioms: `asking_back_forgets`; `AskScan.py`]
  - *The left-over witness can change the question and no fact.* Its acts leave every held fact alone, and they carry g to a question that lets the same fact go. They reach all four of them. [all sizes, no axioms: `leftover_changes_only_the_question`; `.obl`: `checks/obl/17b_leftover_moves_questions.obl`; the four: `AskScan.py`]
  - Which question is asked stays supplied. The register's D1 has "one kind of expression: a query", which "yields exactly one bit"; the match is my reading. Report: `related/Question-and-answer.md`.

"""+a)
s=rep(s,"For held facts it is which fact is let go; with an even number of witnesses the act then follows, and with an odd number four acts are possible (step 72);","For held facts it is one thing, which question is asked: the question says which fact is let go and which act fires (steps 72 and 74);")
save(p,s)
p='STATUS.tsv'; s=load(p).rstrip('\n')+'\n'
s+='74\tA change in held facts is a question, which decides what goes and which act fires; its answer is an order record; the fair coin is no priority between question and old fact; the left-over witness can change only the question\tchecks/QuestionAndAnswer.lean; checks/AskScan.py; checks/obl/17a, 17b\tall sizes + sampled scan + 132 .obl judgments\tyes (two and three witnesses)\n'; save(p,s)
p='tools/run_all.sh'; s=load(p); s=rep(s,"WhatIsLeft OneActOneFact","WhatIsLeft OneActOneFact QuestionAndAnswer"); s=rep(s,"LeftScan ChangeScan","LeftScan ChangeScan AskScan"); save(p,s)
print('26f line found:',bool(l))
