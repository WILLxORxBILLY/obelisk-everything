import sys,itertools; sys.dont_write_bytecode=True; sys.path.insert(0,'/tmp/claude-0/s/503938981348/scratchpad/work/ground/keep426')
from fractions import Fraction as F
import PortAskingScan as P
W={'I':P.I,'X':P.X,'Z':P.Z,'J':P.J}
# things on B and on one more pair (Rb), each squaring to -1: an odd number of J
T=[(a,b) for a in W for b in W if (a=='J')^(b=='J')]; w=lambda t:P.word(B=W[t[0]],Rb=W[t[1]])
R=[(a,b) for a in W for b in W if (a,b)!=('I','I') and (a=='J')==(b=='J')]      # words that square to 1, to be read
A=[('X','I'),('Z','I')]
best={}
for k in (1,2,3):
    for act in itertools.combinations(T,k):
        f0=P.start(); f=f0.copy()
        for t in act: f=f+P.do(w(t),f0)          # one round: left alone, or acted on by one of the k different things
        N=P.dot(f,f); E={(a,r):F(P.dot(f,P.do(P.word(A=W[a[0]]),P.do(w(r),f))),N) for a in A for r in R}
        S=max(abs(E[A[0],r]+s*E[A[0],q])+abs(E[A[1],r]-s*E[A[1],q]) for r in R for q in R for s in (1,-1))
        if S>best.get(k,(0,))[0]: best[k]=(S,act)
print('different things in one round, B asks words after it: most S for 1, 2, 3 of them:',{k:(str(v[0]),round(float(v[0]),4),v[1]) for k,v in best.items()})
# and with B free to ask the one word before and the other after different rounds (none, or one of these)
E={}
for k in (0,1,2):
    for act in itertools.combinations(T,k):
        f0=P.start(); f=f0.copy()
        for t in act: f=f+P.do(w(t),f0)
        N=P.dot(f,f)
        for r in R: E[act,r]=tuple(F(P.dot(f,P.do(P.word(A=W[a[0]]),P.do(w(r),f))),N) for a in A)
for kk in (1,2):
    V=sorted({v for (act,r),v in E.items() if len(act)<=kk}); m=max((abs(p[0]+s*q[0])+abs(p[1]-s*q[1]),p,q) for p in V for q in V for s in (1,-1)); print('at most',kk,'in a round, each question with its own round: most S',m[0],float(m[0]),[str(x) for x in m[1]+m[2]])
print('--- every pair, one round, each question with its own choice of: no round, that round, or any one act before or after')
held=('I','Z')
def same_up_to_held(a,b):
    # a b is plus or minus a held word (I or Z on the last pair)
    f=P.start(); g=P.do(w(a),f); h=P.do(w(b),f); return bool((g==h).all()) or bool((g==-h).all())
for act in itertools.combinations(T,2):
    f0=P.start(); vals=set()
    for s1,s2 in ((1,1),(1,-1)):
        g=f0+s1*P.do(w(act[0]),f0)+s2*P.do(w(act[1]),f0)
        for f in [g]+[g+P.do(w(t),g) for t in T]:
            N=P.dot(f,f)
            if N==0: continue
            for r in R: vals.add(tuple(F(P.dot(f,P.do(P.word(A=W[a[0]]),P.do(w(r),f))),N) for a in A))
    for r in R: vals.add(tuple(F(P.dot(f0,P.do(P.word(A=W[a[0]]),P.do(w(r),f0))),P.dot(f0,f0)) for a in A))
    V=sorted(vals); m=max(abs(p[0]+s*q[0])+abs(p[1]-s*q[1]) for p in V for q in V for s in (1,-1))
    a,b=w(act[0]),w(act[1]); f=f0; silent=bool((P.do(a,P.do(b,f))==P.do(b,P.do(a,f))).all())
    print(act,'silent' if silent else 'other','; same up to what is held',same_up_to_held(*act),'; most S',m,float(m))
