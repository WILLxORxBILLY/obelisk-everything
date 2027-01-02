import shutil
O='/tmp/claude-0/s/503938981348/scratchpad/out/'
load=lambda p:open(p,encoding='utf8').read()
def save(p,s): open(p,'w',encoding='utf8').write(s)
def rep(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:90]); return s.replace(a,b)
line=lambda s,st:next(l for l in s.split('\n') if l.startswith(st))
for f in('TwoCopies.lean','TwoCopyScan.py','NeverKnownAway.lean'): save('checks/'+f,load(O+f))
for f in('19a_two_copies_answers.obl','19b_two_copies_tables.obl'): save('checks/obl/'+f,load(O+f))
r=load(O+'Two-copies.md')
r=rep(r,"\n\n**Result:**","\n\n*Note on saving, Dec 26:* Billy said to push this. It is step 80 in `CHAIN.md`. Steps 27 and 78 have a short note, and step 72 has its new label.\n\n**Result:**"); save('related/Two-copies.md',r)
p='related/PUSEY.md'; s=load(p)
a="shows that the odds between the forced points need only whole-number counts (step 78)."
save(p,rep(s,a,a+" `Two-copies.md` shows that two copies of one witness, asked only word questions, force the ball, and that the light-cone form is a share (step 80)."))
p='CHAIN.md'; s=load(p)
s=rep(s,"steps 51–78 (Dec 26)","steps 51–80 (Dec 26)")
l=line(s,"27. **The light cone.**"); s=rep(s,l,l+" For two copies of one record, the form is the share of \"other on every question\" (step 80).")
s=rep(s,"[all sizes, no axioms: `an_act_settles_one_difference`; finite: `ChangeScan.py`]","[all sizes: that many are enough, no axioms, `an_act_settles_one_difference`; fewer never are, `least_number_of_acts`, `NeverKnownAway.lean`; finite: `ChangeScan.py`]")
s=rep(s,"  - What stays supplied is those three premises. The result is known","  - For one pair, a second copy of the witness can take the place of the premise on pooled answers (step 80).\n  - What stays supplied is those three premises. The result is known")
step='''- **80. Two copies force the ball.** Step 78 supplies that pooled records can be answers. Repeat after composition: start one witness twice, separately, so that shares multiply, and ask only word questions.
  - *The collision.* "Other on X, on Y and on Z" is an answer of two witnesses; "the same on all three" is not (step 66; the sign of step 26c). For two copies with readings x, y, z out of a whole D, its share is D² − x² − y² − z², out of 4D². Step 67's table 1, 1, 1 gets −2 of 4, so it is refused.
  - *Exactly the ball.* Two copies pass every word question if and only if x² + y² + z² ≤ D². No pooled answer, no real number and no cited theorem is used. [every whole number: `two_copies_force_the_ball`, `ball_passes_every_translation`, `TwoCopies.lean`; all 2,555 tables with D up to 5: `TwoCopyScan.py`; `.obl`: `checks/obl/19a`, `19b`]
  - *Pooled answers come back.* Hold a helper with a table in the ball and ask the same question of the helper and a witness. That is a pooled answer about the witness, with step 78's share. [`helper_asks_the_pooled_answer`]
  - *The light-cone form is a share.* It is the share of "other on every question" for two copies of one record. For step 9's counts it is AD − B², out of (A + D)². [`the_interval_is_a_share`] For any number of pairs it is the squares of the readable words less the squares of the words that act. [signs, all sizes: `doubled_signs_cancel`; 1, 2 and 3 pairs: `TwoCopyScan.py`]
  - *Each premise is needed.* Without the second copy, or without the sign, the table 1, 1, 1 passes. Two linked witnesses that each read 2, 2, 2 out of 3 also pass. [`alone_it_passes`, `without_the_sign_it_passes`, `linked_copies_pass`]
  - *It stops at one pair.* Two copies refuse step 67's two-cell table (−4 of 64), but not every table on two pairs that is not quantum. Enough separate helpers with tables in the ball refuse every one: each lets a question be turned by part of a word, and part turns by all words reach every record. [by hand, with a textbook fact; sampled: `TwoCopyScan.py`]
  - So for one pair, what is supplied is about the start: a witness can be started twice, separately. That Obelisk allows this is a reading. Report: `related/Two-copies.md`.

'''
s=rep(s,"**How this fits steps 46–48.**",step+"**How this fits steps 46–48.**")
s=rep(s,"once pooled records can be answers and the same record always has the same share (step 78);","once pooled records can be answers and the same record always has the same share (step 78); for one pair, a witness that can be started twice is enough (step 80);")
save(p,s)
p='STATUS.tsv'; s=load(p)
s=s.rstrip('\n')+"\n80\tTwo copies of one witness, asked only word questions, force the ball for one pair; the light-cone form is the share of \"other on every question\"; on two pairs and more, enough helpers with ball tables are needed\tchecks/TwoCopies.lean; checks/TwoCopyScan.py; checks/obl/19a, 19b\tLean core, every whole number (one pair) + scan + 8 .obl judgments; more pairs: by hand + sampled\tyes (one pair)\n"
save(p,s)
p='tools/run_all.sh'; s=load(p)
s=rep(s,"AnyQuestion BornFromPools","AnyQuestion BornFromPools TwoCopies"); s=rep(s,"AskerScan BornScan;","AskerScan BornScan TwoCopyScan;"); save(p,s)
p='checks/obl/README.md'; s=load(p)
l=line(s,"| `18_asker_counted_in.obl`"); s=rep(s,l,l+"\n| `19a_two_copies_answers.obl`, `19b_two_copies_tables.obl` | Step 80 (added Dec 26): with the sign on, two witnesses are never the same on X, Y and Z, and can be other on all three; for all 343 tables from −3 to 3 out of 3, two copies refuse exactly those outside the ball, and with the sign off that no longer holds | 8 |"); save(p,s)
