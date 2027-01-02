import shutil
G='/tmp/claude-0/s/503938981348/scratchpad/work/ground/'
def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
shutil.copyfile(G+'run611/LightAndThingsScan.py','checks/LightAndThingsScan.py') # one thread for each worker; the log stays as it is
c=open('CHAIN.md',encoding='utf8').read()
new='''- **610. "All at once" is not needed, and it would give nothing. A writing at a place can be done by goings and counts, one after the other: 19 of them where three links meet, 35 where six meet.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). Step 606 put in that all steps at one place at once are one act. In the round each way does one thing after the other. This step tests that.
  - *Admissible.* Steps and marks as in steps 602 and 606. To act by a word turns each word that is other to it, and leaves the rest. Signs are left aside.
  - *Forced: all at once, in every order alike, gives nothing* (`cancel`). Two acts that are other give minus one another when their order is changed. So for each order there is one that takes it away. [Lean, any acts that are two and two other, two or more] Counted: for 2 to 6 links at a place 0 is left. Round a ring it is not so: of 24 orders of four steps -8 is left, of 720 orders of six steps 96. [`checks/OneAfterOtherScan.py`] So what step 606 put in is not there in a round that counts all orders alike. What goes round a ring is.
  - *Forced: but it can be done one after the other* (`one_after_other`). To act by what u and v make is to act by u, then by v, then by u again. [Lean, any words] Take that apart again and again, and only steps and marks are left. So each act that is made can be done by steps and marks in some order.
  - *Counted: how many it takes.* The act that undoes just the marks at one place. Where three links meet it is made together with the mark of one link farther on (step 606): 19 acts, 13 of them steps. Where six links meet: 35 acts, 27 of them steps. That is the least for going there, acting and coming back the same way. Done one after the other on every step and mark there, it is the same as the act itself. [Same program]
  - *So what step 606 put in falls away,* and something less takes its place: that somebody does these 19 in that order. The round of all ways has that order too, among all others, and nothing singles it out. [Mine, a reading]
  - *What it says for the join.* There are not two kinds of acts at the bottom. There are steps and counts. A writing at a knot is a long word of them. One step writes as well, with three sides (step 602), and that takes one act and not 19. So if nothing singles out the long word, the writers of the world are the steps. [Mine, a reading] Then the knots of run 109 would be steps, that is links of my net, and not its places.
  - *What is put in.* What step 602 puts in. That an act is undone in the same way as it is done, but for a sign.
  - *What it does not say.* (1) If a shorter way is there that does not come back the same way. (2) What singles out an order. That is hard problem 1 once more (steps 46 and 566). (3) The signs.
  - *Known.* That orders of acts that are two and two other take each other away is the rule by which odd things never stand at one place twice. That a turned act is done by going there and back is known for all groups. [Mine: the numbers, and what they do to step 606]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"That all steps at a place at once are one act.\n","That all steps at a place at once are one act. (Step 610: that is not needed. It can be done one after the other.)\n")
c=r(c,"(1) That anything does all steps at a place at once. In the round of all ways each way does one thing after the other.","(1) That anything does all steps at a place at once. In the round of all ways each way does one thing after the other. (Step 610: at once it would give nothing, and one after the other it takes 19 acts for three links.)")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-610\tAll steps at one place at once, every order alike, give nothing; but each act that is made can be done by steps and marks one after the other, and the act that undoes just the marks at one place takes 19 of them where three links meet and 35 where six meet\tchecks/OneAfterOther.lean (cancel, one_after_other); checks/OneAfterOtherScan.py\tLean, Mathlib, any acts that are two and two other, and any words; one place with three links and two more at each neighbour, one place with six links and one farther on\tsigns are left aside; the least number is for ways that come back as they went; that anything singles out such an order is not shown; no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-606\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row)
t[i[0]]=r(t[i[0]],"that anything does all steps at a place at once is put in;","that all steps at a place are done at once is not needed by step 610;")
open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
s=r(s,"- **Open:** if anything does all steps at a place at once, and how fast.","- **Open:** how fast. (That all steps are done at once is not needed: step 610.)")
open('SHARED.md','w',encoding='utf8').write(s+'''

## One after the other (Jan 2, Pusey session, step 610)

For the Ellis session's knots, and for step 606.
- **All steps at one place at once, every order alike, give nothing** (`checks/OneAfterOther.lean`, `cancel`).
- **But what is made can be done by steps and marks, one after the other** (`one_after_other`): 19 for the writing where three links meet, 35 where six meet (`checks/OneAfterOtherScan.py`).
- **So at the bottom there are steps and counts only.** One step writes as well, with three sides (step 602).
- **Open:** what would single out such an order. If nothing does, the writers are the steps.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'StepWrites AllAtOnce ','StepWrites AllAtOnce OneAfterOther '); s=r(s,'StepWritesScan AllAtOnceScan','StepWritesScan AllAtOnceScan OneAfterOtherScan'); open(p,'w',encoding='utf8').write(s)
