from bank import *
from itertools import combinations
from collections import Counter
import os
out=Path(os.environ["OUT"])
out.mkdir(parents=True,exist_ok=True)
x=min(A)
# Enumerate the two types of projected circuits.
cert=[]
bad=Counter()
Z=[tuple(sorted(set(min(y,y^x) for y in g if y!=x))) for g in L if x in g]
def pattern(l):
 for d in (1,2):
    for B in combinations(l,d):
        for S in combinations(set(l)-set(B),5-2*d):
            if d==1 and min(S[0]^S[1],S[0]^S[1]^x)!=S[2]:continue
            if d==2 and min(B[0]^B[1],B[0]^B[1]^x)==S[0]:continue
            yield {y:2*(y in B)+(y in S) for y in l}
R=[list(pattern(l)) for l in Z]
ans=Counter()
F=[g for g in L if x not in g]
outside=set(A)-set.union(*(set(g) for g in L if x in g))
sets=[g&outside for g in F]
def solve(P):
 C['lift']+=1
 R=[]
 for g,s in zip(F,sets):
    H=g&P
    if len(span(H))!=1<<len(H):return
    R.append([s,4-len(H)])
 def search(R,T):
    C['try']+=1
    if not R:
        assert len(T)==12
        C["balanced"]+=1
        panel=P|T
        assert len(panel)==37 and all(len(panel&g)==4+(x in g) for g in L)
        failed=[g for g in L if len(span(g&panel))<16]
        assert failed, ("37 works",sorted(panel))
        bad[len(failed)]+=1
        g=failed[0]
        i=G[g][0]
        j=next(j for j in G[g][1:] if all(A[y][i]==A[y][j] for y in panel))
        cert.append(bytes([*sorted(panel),*divmod(i,256),*divmod(j,256)]))
        return
    s,w=min(R,key=lambda r:min(r[1],len(r[0])-r[1])*10+len(r[0]))
    for b in combinations(s,w):
        B=set(b);Q=[]
        for a,t in R:
            u=a-s;k=t-len(B&a)
            if k<0 or k>len(u):break
            if u:Q.append((u,k))
        else:
            search(Q,T|B)
 search(R,set())
C=Counter()
def lifts(M):
 S=[y for y in M if M[y]==1]
 D={z for y in M if M[y]==2 for z in (y,y^x)}
 U={0,x};free=[]
 for y in S:
    if y in U:free.append(y)
    else:U|={z^y for z in U}
 for k in range(1<<len(free)):
    T={y for i,y in enumerate(free) if k>>i&1}
    solve(D|(set(S)-T)|{y^x for y in T})
calls=Counter()
def go(M,V):
 calls[len(V)]+=1
 if not V:
    ans[list(M.values()).count(2)]+=1
    lifts(M)
    return
 Q=[[d for d in v if all(M.get(y,w)==w for y,w in d.items())] for v in V]
 j=min(range(len(Q)),key=lambda i:len(Q[i]))
 for d in Q.pop(j):go(M|d,Q)
assert all(Counter(list(t.values()).count(2) for t in r)=={1:28,2:84} for r in R)
assert len(sets)==240 and all(len(s)==8 for s in sets)
print("seed plane",Z[0],"patterns",len(R[0]))
for p in (R[0][0],R[0][-1]):
 go(p,R[1:])
 print("after seed",list(p.values()).count(2),"cumulative",ans,C)
assert len(set(cert))==len(cert)==4832
print("deficient supports",sorted(bad.items()))
print("quotient nodes",sum(calls.values()))
(out/'pairs.bin').write_bytes(b''.join(sorted(cert)))
