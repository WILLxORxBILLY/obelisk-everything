def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
p='checks/EvenlyScan.py'; s=open(p,encoding='utf8').read()
s=r(s,'4. The same for the act at a place of step 230."""','4. The same for the act at a place of step 230. 5. The model of the Turok session (Common_1_Source.obl): 16 ways to choose two turns, all alike likely: how likely is each record of what happened, and each end?"""')
s=s.rstrip('\n')+'''
import collections
acts={'n':None,'a':(0,1),'b':(1,0),'c':(1,1)}; rec=collections.Counter(); end=collections.Counter()
for p in acts:
    for q in acts:
        z=(1,0); t=''
        for k in (p,q):
            w=acts[k]
            if w and (z[0]*w[1]+z[1]*w[0])%2: z=((z[0]+w[0])%2,(z[1]+w[1])%2); t+=k
        rec[t or 'nothing']+=1; end[z]+=1
print('5. of 16 ways to choose, all alike likely: what happened, in its order',dict(rec),'; the end',dict(end))
'''
open(p,'w',encoding='utf8').write(s)
c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c; c=r(c,a,b)
rep("Two weights must be kept apart: one on which act comes next (step 132), and one on states.","Three weights must be kept apart: one on which act comes next (step 132), one on histories, and one on states. \"Equal weight\" below is on states, but where it is said. (The framework session asked for that.) They are not the same. In the model of the Turok session (step 274) let all 16 ways to choose two turns be alike likely. Then the seven records of what happened are not: nothing at all has 4 of 16, two acts one after the other 1 or 2. [counted here, same scan as below]")
rep("whatever the order. [Lean, core: `checks/OneEnd.lean`. This closes what step 238 left open in Lean.]","whatever the order. [Lean, core: `checks/OneEnd.lean`. This closes what step 238 left open in Lean.] (The Lincoln session finds the like for things that are made: with one act left out, any order ends at the same set, `checks/lincoln/dry.py`.)")
rep("For a turn in which nothing moves leaves no trace either. [counted here]","For a turn in which nothing moves leaves no trace either. [counted here] That record still fixes the end and how many acts moved, and a clock adds only when. [`checks/turok/obl/Common_7_Order.obl`, 12 judgments, run here]")
rep("`Common_5_Next.obl` there; not rerun here.)","`Common_5_Next.obl` there, 12 judgments, run here.)")
open('CHAIN.md','w',encoding='utf8').write(c)
