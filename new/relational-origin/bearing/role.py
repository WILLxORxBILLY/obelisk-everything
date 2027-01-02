"""Access is the retained actor incidence, not an absolute sign, phase or input ID.
All signed checks evaluate the 256 original sign assignments simultaneously."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'interlock'))
from core import *
from collections import deque
from itertools import combinations,permutations,product as cross
from functools import lru_cache
from math import comb
D=json.loads(Path('../interlock/pair.json').read_text())
G=json.loads(Path('../interlock/geometry.json').read_text())
def hot(a,b):
    assert dot(a,b)
    return mul(b,a)
def rot(a,i):return a[i:]+a[:i]
def cycle(A):
    # Break the arbitrary traversal using only the relative signed closure.
    H=[row(A,x)for x in A];R=ring(H)
    def ok(w):return reduce(mul,[A[i]for i in w[1:]])==A[w[0]]
    assert ok(R)!=ok(R[::-1])
    return R if ok(R)else R[::-1]
def placement(A,v,R):
    # The member is the sum of a directed length-three arc plus a perpendicular.
    return next(j for j in P if all(dot(v,a)==sum(dot(A[i],a) for i in rot(R,j)[:3])%2 for a in A))
def opening(A,x,y):
    R=cycle(A)
    i,j=placement(A,x,R),placement(A,y,R)
    if i==j:return None
    # Clean motion increases the directed arc index by 4 (mod 7).
    if ((2*(i-j))%7)%2:i,j,x,y=j,i,y,x
    R=rot(R,i)
    return x,y,R
def prepare(t):
    d=D[t];L,X,H,h,_,Y=setup(t,d['y'],d['x'],d['seq'])
    x,y,R=opening(L,X,Y)
    assert (x,y)==(X,Y) and opening(L,Y,X)==(X,Y,R)
    A=[L[i]for i in R]
    assert reduce(mul,A[1:])==A[0]
    M1=hot(X,A[0]);M=hot(A[2],M1)
    # Path-order coordinates are derived from the preparation.
    return L,A,R,X,Y,M1,M
def parity(x,m):return (x&m).bit_count()%2
def arm(A,x,y):
    # Candidate role and direction computed afresh for all positive contact histories.
    return row(A,x),row(A,y),dot(x,y)
def kernel(H):
    return [i for i in range(1,128)if all(not parity(i,h)for h in H)]
def census(t):
    L,A,R,X,Y,M1,M=prepare(t)
    S={reduce(xor,(A[i][0]for i in bits(m)),0)for m in range(64)}
    ext=sorted(z for z in range(1,256)if all(not B[z][a]for a in S))
    e=M[0]^A[1][0];f=next(z for z in ext if (Y[0]^z) in S)
    assert {e,f,e^f}==set(ext) and (C[e][e],C[f][f],C[e^f][e^f])==(0,0,1)
    assert B[e][f] and (X[0]^e) in S
    # Every chart invariant under both return maps at the positive cuts.
    fields={tuple(sorted(a['cases'])) for a in G[t]}
    assert len(fields)==7 and set.intersection(*map(set,fields))=={e,f}
    all21=set(fields)
    todo=list(all21)
    for c in todo:
        for a,_ in A:
            z=tuple(sorted((u^a if B[u][a] else u) for u in c))
            if z not in all21:todo.append(z);all21.add(z)
    assert len(all21)==21 and set.intersection(*map(set,all21))=={e,f}
    switch=lambda v:(v^(e^f)) if B[v][e^f] else v
    assert all(tuple(sorted(map(switch,c)))==c for c in all21)
    assert all(switch(s)==s for s in S)
    # All 49 role determinations. The bare comparison matrix cannot distinguish
    # the two physical residents at any diagonal input.
    W=D[t]['W'];V=D[t]['V'];U=walk(L,X,W)[:-1];Z=walk(L,Y,V)[:-1]
    diag=0
    for x,y in cross(U,Z):
        p=opening(A,x,y)
        if p is None:
            assert switch(x[0])==y[0]and dot(x,y)
            diag+=1
        else:
            assert p==opening(A,y,x)
            assert p[2][0]in bits(row(A,p[0]))
    assert diag==7
    print(t,'positive root closure, arc indices',R,'roles',e,f,'transposition',e^f,'charts',len(all21),'diagonals',diag)
    print('  ring',list(map(literal,A)),'hits',literal(M1),literal(M))
    # Role distinguishability by fixed charged arms with arbitrary Boolean decoder.
    for name,F,rad,bound in [('bare',A,127,0),('one',A[1:]+[M1],67,3),('two',A[1:]+[M],65,2)]:
        H=[row(F,v)for v in F];assert kernel(H)==[rad]
        assert reduce(xor,(F[i][0]for i in bits(rad)))==(0 if name=='bare' else e)
        xx={row(F,v)for v in U};yy={row(F,v)for v in Z}
        masks=[m for m in range(128) if all(m&(u^v)for u in xx for v in yy)]
        assert min(map(int.bit_count,masks),default=0)==bound
        if bound:
            assert all(parity(j,rad)==0 for j in xx) and all(parity(j,rad)==1 for j in yy)
            assert all(parity(row(F,(g,0)),rad)==B[g][e] for g in range(256))
            assert all(not B[e][g[0]]for g in F)
            assert all(B[e][a]==B[e][a^b] for a in range(256)for b in S)
        else:assert xx==yy
        print(' ',name,'radical mask',rad,'minimum raw panel',bound,'actor table',H)
    # Every single directed contact preserving the two mobiles but changing
    # a ring actor. Ring-on-ring writes remain within S.
    costs=Counter()
    for v in [X,Y]:
        for j in bits(row(A,v)):
            F=A[:];F[j]=hot(v,A[j])
            r=kernel([row(F,u)for u in F]);assert len(r)==1
            cost=min(m.bit_count()for m in range(128)if all(m&(row(F,x)^row(F,y)) for x,y in cross(U,Z)))
            costs[r[0].bit_count(),cost]+=1
    print('  single-hit support and panel costs',sorted(costs.items()))
    assert all(n>=3 for _,n in costs)
    return dict(ring=R,initial=list(map(literal,[X,Y])),marks=list(map(literal,[M1,M])),
                e=e,f=f,charts=sorted(all21),angles=[placement(A,v,list(P)) for v in [X,Y]])
if __name__=='__main__':
    info={t:census(t) for t in D}
    save('roles.json',json.dumps(info,separators=(',',':'))+'\n')
