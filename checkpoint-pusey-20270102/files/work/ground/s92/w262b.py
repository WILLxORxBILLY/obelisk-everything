import re
S='/tmp/claude-0/s/503938981348/scratchpad/work/ground/s262/'
def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
# scans
p='checks/StillScan.py'; s=open(p,encoding='utf8').read(); q=open(S+'cost.py').read()
fn=q[q.index("def counted(st)"):q.index("for nm,s in")]; bl=q[q.index("for nm,s in"):]; bl=r(bl,"    print(nm,': speed","    print('5. '+nm+': speed").replace("for nm,s in (('two'","for nm,s in (('two'")
bl=bl.replace("; m=f=0; t=s","; m=f=0; t=s"); s=r(s,"L=24\ndef beatd","L=24\n"+fn+"def beatd")
s=s.rstrip('\n')+'\n'+''.join('    '+l+'\n' if l.strip() else '' for l in bl.rstrip('\n').split('\n'))
s=r(s,'4. How long it lasts in a crowd."""','4. How long it lasts in a crowd. 5. For four bodies: how often a thing is turned in a beat, and the parts of the ways along the links at their far ends, for each thing and beat, beside 1 - v^2 (SlowActs.lean)."""'); open(p,'w',encoding='utf8').write(s)
p='checks/LinkTurnsScan.py'; s=open(p,encoding='utf8').read()
s=r(s,"def beat(k,Js,order=(0,1,2),place=None):","def beat(k,Js,order=(0,1,2),place=None,F=(0,0,0)):"); s=r(s,"        w=np.exp(1j*(C[j]@k))\n        for par in (0,1):","        w=np.exp(1j*(C[j]@k))\n        for par in (F[j],1-F[j]):")
a="    rng=np.random.default_rng(1); x=rng"; assert s.count(a)==1,s.count(a)
s=s.replace(a,'''    R=[]
    for deg in (0,10,20,30,60,90):
        k=.02*np.array([np.cos(np.radians(deg)),np.sin(np.radians(deg))]); U=sum(beat(k,JL,o,None,F) for o in itertools.permutations((0,1,2)) for F in itertools.product((0,1),repeat=3))/48; z=1j*np.log(np.linalg.eigvals(U)); z=z[np.argsort(abs(z))][:4]; R.append((max(-a.imag for a in z if a.real/.02>.5)/.02**2,min(-a.imag for a in z if abs(a.real/.02)<.1)/.02**2))
    print('5. the order of the rows, and which links of a row go first, by chance at each beat, 6 directions: sound lowered %.4f to %.4f, stream %.4f to %.4f'%(min(a for a,b in R),max(a for a,b in R),min(b for a,b in R),max(b for a,b in R)))
'''+a); open(p,'w',encoding='utf8').write(s)
c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c; c=r(c,a,b)
# 258
rep("a stream is lowered by exp(−g k² t) with g = 0.21, 0.20 and 0.20. [12 crowds of 96 by 96]","a stream is lowered by exp(−g k² t) with g = 0.21, 0.20 and 0.20. [12 crowds of 96 by 96] (The Maldacena session has rebuilt the crowd and finds 0.19 to 0.20 in longer runs. With each seat by itself the count gives 0.18. What seats have to do with each other adds the rest.)\n    - *It is not quite a round flow.* The fourth sum of step 230 is still there, for a link turns as many of the one kind as of the other. It mixes with the stream. So a stream is lowered by 0.180 to 0.183, by its direction, even if chance picks the order of the links. That is one sum too many for a fluid. (The Maldacena session; the numbers are counted here too.)")
rep("If it turns round from beat to beat, 0.137 to 0.143. For pairs the order does not matter.","If it turns round from beat to beat, 0.137 to 0.143. If chance picks the order, and which links of a row go first, at each beat, 0.143 in every direction looked at. (The Maldacena session.) So round to the last digit it is only with chance, and chance is supplied too. For pairs the order does not matter.")
rep("Whether the parts along the link add up to nothing can not be seen by odd and even. That is the price that step 230 names for a flow, and it is paid here.","Whether the parts along the link add up to nothing can not be seen by odd and even. That is the price that step 230 names for a flow, and it is paid here. With it comes one frame at each place, as \"in balance\" needs in steps 234 and 238: which seat of the one row goes with which seat of the other. (The Maldacena session.)")
rep("It is a demand I add. It is what acts at one place keep anyway.","It is a demand I add. It is what acts at one place keep anyway. The framework session holds that it is chosen: known gases on a net ask only for number and sum. That is so. What it does is that the two push each other along the link, and not aside. (The Maldacena session: so it earns its place.)")
# 262
rep("    - So a body can be slower than its parts, down to rest, though each part has only the one speed. The reason why not that was looked for is not there.","    - So a body can be slower than its parts, down to rest, though each part has only the one speed.")
rep("  - *It comes about by itself.* Heaps of nine things","""  - *Forced: the slower a body, the more its things must act.* The Ellis session asked in its review whether a body at rest can be. It proved that there is none if each thing takes part in one act at most in a beat, and none slower than 0.71. (`checks/EllisRest.lean`, `no_rest`, `speed`; compiled here.) But in the law of step 258 a thing can take part in up to six acts in a beat, one for each link at its place. So its reason can be made into a count.
    - *The count.* Take for each thing its way along its place, and add up. By going this grows by one for each thing at each beat. A body that stays together can not let it grow, but for what comes from its moving on. So the links must take away the rest. What a link takes is what the ways at its far end have along it (`link_takes`). So in each beat, for each thing, the links take 1 − v² in the mean, where v is the speed of the body beside that of a thing. That is exact, for every body that comes back to itself.
    - *So each thing must be turned at least 2 (1 − v²) times in a beat* in the mean (`slower_more_acts`), for a link takes at most half for each thing it turns (`at_most_half`). At rest that is twice. [Lean, Mathlib: `checks/SlowActs.lean`]
    - *The runs.* Pair 0.25, three things 0.222, five 0.24, six at rest 1: that is 1 − v² for each. The body at rest is turned just twice for each thing and beat, the least there can be. No turn in it is lost. [same scan]
    - A body as fast as its parts has no acts inside. A body at rest has the most. (That is not the rule for clocks that move. There it is the root of 1 − v².)
  - *It comes about by itself.* Heaps of nine things""")
rep("[Mine: the question, the search, the proof. That rest and slowness may come from two that go different ways is the Ellis session's.","[Mine: the question, the search, the body, the exact count. That rest and slowness may come from things that go different ways, and that acts must take away what going adds, is the Ellis session's.")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read()
t=r(t,"one thing that hits it breaks it in 28 of 32 cases\tchecks/Still.lean (turn_is, one_beat, fixed, stands_still, none_stands, other_order); checks/StillScan.py\tLean, core, no axioms, at the four kinds of place by even and odd;","one thing that hits it breaks it in 28 of 32 cases; in any body that comes back to itself, moved on or not, things are turned at least 2 (1 - v^2) times each in a beat in the mean, v its speed beside that of a thing\tchecks/Still.lean (turn_is, one_beat, fixed, stands_still, none_stands, other_order); checks/SlowActs.lean (link_takes, at_most_half, slower_more_acts); checks/StillScan.py\tLean, core, no axioms, at the four kinds of place by even and odd; Lean, Mathlib, for the count;")
open('STATUS.tsv','w',encoding='utf8').write(t)
s=open('tools/run_all.sh',encoding='utf8').read(); s,n=re.subn(r'(?<![\w/])LinkTurns(?!\w)','LinkTurns SlowActs',s,count=1); assert n==1; open('tools/run_all.sh','w',encoding='utf8').write(s)
