import itertools
QI={'X':1,'Z':2,'Y':3}
def st(ab,s,q):
    if s==4: return 4
    if s==0: return QI[q]
    if s==QI[q]: return 4 if ab else 0
    return 6-s-QI[q]
def an(s,q): return int(s not in (0,4) and s!=QI[q])
def run(ab,s,w):
    for q in w: s=st(ab,s,q)
    return s
obs=[((),i,i,0) for i in 'XZY']
for i,j,k in itertools.permutations('XZY'): obs+=[((),i,j,1),((i,),j,k,1),((i,j),k,i,0)]
def conflict(ab,u,v):
    return any(o[1]==p[1] and o[2]==p[2] and run(ab,0,o[0])==u and run(ab,0,p[0])==v and o[3]!=p[3] for o in obs for p in obs)
ab=True
print("repeats:",all(an(s,q)==an(st(ab,s,q),q) for s in range(5) for q in 'XZY'))
print("fits:",all((an(run(ab,0,o[0]),o[1])^an(st(ab,run(ab,0,o[0]),o[1]),o[2]))==o[3] for o in obs))
for L in range(0,5):
    W=[w for l in range(L+1) for w in itertools.product('XZY',repeat=l)]
    sepc=all(any(conflict(ab,run(ab,s,w),run(ab,t,w)) for w in W) for s in range(5) for t in range(5) if s!=t)
    fut=all(any(an(run(ab,s,w),q)!=an(run(ab,t,w),q) for w in W for q in 'XZY') for s in range(5) for t in range(5) if s!=t)
    print("max word length",L,"conflict separation:",sepc,"| futures:",fut)
    bad=[(s,t) for s in range(5) for t in range(5) if s!=t and not any(conflict(ab,run(ab,s,w),run(ab,t,w)) for w in W)]
    print("   pairs without conflict word:",bad)
W=[w for l in range(3) for w in itertools.product('XZY',repeat=l)]
def ok(ab,s,t):
    if any(conflict(ab,run(ab,s,w),run(ab,t,w)) for w in W): return True
    if any(run(ab,t,w1)==run(ab,t,w2) and conflict(ab,run(ab,s,w1),run(ab,s,w2)) for w1 in W for w2 in W): return True
    if any(run(ab,s,w1)==run(ab,s,w2) and conflict(ab,run(ab,t,w1),run(ab,t,w2)) for w1 in W for w2 in W): return True
    return False
print("size 5, every pair refuted with words of length <= 2 (equivalence reading):",all(ok(True,s,t) for s in range(5) for t in range(5) if s!=t))
print("size 4 likewise:",all(ok(False,s,t) for s in range(4) for t in range(4) if s!=t))
