S='/tmp/claude-0/s/503938981348/scratchpad/work/ground/s274/'
def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
d=open(S+'deep.py').read(); p='checks/HappenedScan.py'; s=open(p,encoding='utf8').read()
fn=d[d.index("oth=lambda a,b"):d.index("for D in (1,2,3): print")]+d[d.index("def run(T,out=()"):d.index("if __name__=='__main__':")]
fn=fn.replace("def run(T,","def deeper(T,").replace("    need={}      # how many others less deep than d has a, by a's meaning\n","")
s=r(s,'The same without waiting."""','The same without waiting. 5. The rule that each thing meets the less deep before the deeper (from the Lincoln session), start x and y: [a, b] is made if a and b are other by odd and even; a may act with b when a has met all that is less deep than b and other to a, and b likewise. One act is left out for good: after how many acts can nothing more be done? The depth cut at 2, 3 and 4."""\nimport random')
s=s.rstrip('\n')+'\n'+fn+'''for name,o in (('[y, x]',(1,0)),('[x, [x, y]]',(0,2)),('[[x, y], x]',(2,0)),('[y, [y, x]]',(1,3))): print('5.',name,'left out: acts done till nothing more can be done, depth cut at 2, 3, 4:',[deeper(universe(D),{o},1)[0] for D in (2,3,4)])
'''
open(p,'w',encoding='utf8').write(s)
c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c; c=r(c,a,b)
rep("    - *No evidence forces it* (the Lincoln session, from the record; reported to me, not yet audited). A world that stops here has no record that was not there before. So a rule that shows in some record wherever it is broken is kept by the world that stops. So such rules never force a next act.","    - *No evidence forces it* (the Lincoln session, from the record, round 46: `Happen.may_stop`, `no_evidence_forces_a_next`; rechecked by the framework session, the files not seen here). A world that stops here has no record that was not there before. So a rule that shows in some record wherever it is broken is kept by the world that stops. So such rules, all of them at once, never force a next act. That session asked me to break this from the side of the motion, and I can not. It rests on one thing only: that the world which stops here is a world too. To deny that is just to put in that it goes on.")
i=c.index("  - *So what has to be put in?* Something that nobody can ever find wrong."); j=c.index("  - *Each premise removed.*\n    - *All states may be there.*",i)
c=c[:i]+"""  - *So what has to be put in?* That it goes on, which nobody can ever find wrong. And one thing more, for "it goes on" alone lets any one act wait for ever. For that there are four ways. (All four are the Lincoln session's, round 46, the last from its auditor. That the third needs three marks only, and that in the third and the fourth no act can be missing alone, is found here.)
    1. *For each two by themselves:* two others that are there do make, sooner or later. That is one line for each two, and none of them can be found wrong. It keeps the hypothesis "only those two" (step 81).
    2. *A beat that all share:* at each beat all others that are there make. It keeps "only those two". But the beat is the same for all, and that is put in.
    3. *Waiting for neighbours,* as above. It can be found wrong, for where it is broken two neighbours show it. But a part looks at what its neighbours have done, so "only those two" does not hold.
    4. *Each thing meets the less deep before the deeper.* It can be found wrong too, and needs no beat. A thing looks at its own past only. So the hypothesis that meanings alone are read (once decision 4) does not hold.
       *This is a waiting as well.* What is less deep must have been made before a thing can meet it, and others make it. So a thing waits for the others and sees it in its own record. Leave out one act for good, and nothing more can be done after a while: after 3 acts if it is [y, x], after 49 if it is [x, [x, y]], after 77 if it is [[x, y], x]. [run, the same with the depth cut at 3 and at 4, same scan; the 3 is the Lincoln session's own example]
       And by that session's own test for the third way ("the same two, another answer") it does not keep "only those two" either: x may not meet [x, [x, y]] before it has met [y, x], and may after. That hangs on whether what a thing has met is a part of the thing.
    In the first and the second way an act that fails leaves the rest going. In the third and the fourth it stops the world. So there each act that is ever done bears witness for all that came before it.
    Which of them to take is Billy's to say. For the crowds of steps 230 to 270 only the second and the third are open, for there nothing is made and nothing has a depth. I lean to the third: it can be found wrong, it needs no beat for all and no memory that grows, and it fits both halves of the chain.
"""+c[j:]
rep("That evidence forces no next act, and the three ways, are the Lincoln session's.","That evidence forces no next act, and the four ways, are the Lincoln session's.")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read()
t=r(t,"a ring of 144 parts, computed\tthat it goes on is not forced and no evidence can force it (the Lincoln session, not yet audited); the waiting is supplied; which of three ways to take is open","a ring of 144 parts, and one act left out under the rule of depth, computed\tthat it goes on is not forced and no evidence can force it (the Lincoln session, round 46); the waiting is supplied; which of four ways to take is open"); open('STATUS.tsv','w',encoding='utf8').write(t)
