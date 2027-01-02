import sys,itertools; sys.dont_write_bytecode=True; sys.path.insert(0,'/tmp/claude-0/s/503938981348/scratchpad/work/ground/keep426')
from fractions import Fraction as F
import numpy as np, PortAskingScan as P
W={'I':P.I,'X':P.X,'Z':P.Z,'J':P.J}; on=lambda t: P.word(B=W[t[0]],Rb=W[t[1]])
T=[(a,b) for a in W for b in W if (a=='J')^(b=='J')]; R=[(a,b) for a in W for b in W if (a,b)!=('I','I') and (a=='J')==(b=='J')]; f0=P.start(); xz=[P.word(A=P.X),P.word(A=P.Z)]
com=lambda a,b: bool((P.do(on(a),P.do(on(b),f0g))==P.do(on(b),P.do(on(a),f0g))).all())
rng=np.random.default_rng(1); f0g=np.array([int(v) for v in rng.integers(-9,9,64)],dtype=object)
def rnd(f,things): # one round: all ways left, sets of silent things
    out=np.zeros(64,dtype=object)
    for m in range(1<<len(things)):
        s=[things[i] for i in range(len(things)) if m>>i&1]
        if all(com(a,b) for a,b in itertools.combinations(s,2)):
            g=f
            for a in s: g=P.do(on(a),g)
            out=out+g
    return out
def seen(f): N=P.dot(f,f); return {tuple(F(P.dot(f,P.do(a,P.do(on(r),f))),N) for a in xz) for r in R}
def most(V): V=sorted(V); return max(abs(p[0]+c*q[0])+abs(p[1]-c*q[1]) for p in V for q in V for c in (1,-1))
def linked(s):
    q={s[0]}; t=[s[0]]
    while t:
        a=t.pop()
        for b in s:
            if b not in q and not com(a,b): q.add(b); t.append(b)
    return len(q)==len(s)
def scalar(things): a=rnd(f0g,things); n=sum(1 for m in range(1<<len(things)) if all(com(x,y) for x,y in itertools.combinations([things[i] for i in range(len(things)) if m>>i&1],2))); g=f0; return P.dot(rnd(f0,things),rnd(f0,things))==n*P.dot(f0,f0) and P.dot(a,a)==n*P.dot(f0g,f0g)
for k in (1,2,3,4):
    res={}
    for s in itertools.combinations(T,k):
        if not linked(s) or not scalar(s): continue
        f=f0; V=set(seen(f0)); m=[]
        for r in range(1,5): f=rnd(f,s); V|=seen(f); m.append(most(V))
        if m[-1]>res.get('m',(0,))[0]: res['m']=(m[-1],s,m)
        res['n']=res.get('n',0)+1; res['over']=res.get('over',0)+(m[-1]>2)
    print(k,'start things on B, linked, a turn:',res.get('n'),'; pass 2 within 4 rounds',res.get('over'),'; most',str(res['m'][0]),'%.4f'%float(res['m'][0]),res['m'][1],[('%.3f'%float(x)) for x in res['m'][2]])
