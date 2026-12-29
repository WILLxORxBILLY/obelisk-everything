"""Finite checks on actual words, their liveness tables and their extensions."""
from collections import Counter
from itertools import product
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'sparse'))
from Verify import quotient, submonoids, laws
from Hazards import cycle

def live(t):
    keep=set(range(len(t)))
    while True:
        q={x for x in keep if (set(t[x]) & keep)-{x}}
        if q==keep: return q
        keep=q

def tables(t,v):
    return [tuple(v[j] for j in r) for r in t]

def basic(t,e,v):
    S=set(range(len(t)))
    r=tables(t,v)
    assert len(set(r))==len(S)
    assert all(t[e][x]==t[x][e]==x and not r[x][x] for x in S)
    assert all(r[x][y]==r[y][x] for x in S for y in S)
    A=live(t)
    if A!=S:
        z=r.index((0,)*len(t))
        assert all(t[z][x]==t[x][z]==z for x in S)
    assert all(x in A and y in A for x in S for y in S if t[x][y] in A)
    L=tuple(int(x in A) for x in range(len(t)))
    if L in r:
        c=r.index(L)
        assert c not in A and t[c][c]==z
        for x in S:
            assert t[x][c] not in A and t[t[x][c]][c]==z
            if x in A: assert len({x,t[x][c],z})==3
            else: assert t[x][c]==t[c][x]==z
    return r,L

def extend(t,e,v,counts):
    r,L=basic(t,e,v)
    n=len(t)
    S=range(n)
    P=tables(t,L)
    ok=all(P[x]==P[y] for x in S for y in t[x] if x in t[y])
    counts['tables']+=1
    counts['nonconstant']+=int(len(set(L))==2)
    counts['direct nonconstant']+=int(L in r and len(set(L))==2)
    F={(0,)*n}
    for a in S:
        for b in S:
            F.add(tuple(P[b][t[x][a]] for x in S))
    funcs=sorted(F)
    index={f:i+n for i,f in enumerate(funcs)}
    z=index[(0,)*n]
    R=[list(q)+[index[tuple(f[t[x][s]] for x in S)] for f in funcs]
       for s,q in enumerate(t)]
    R.extend([[index[tuple(f[t[s][x]] for x in S)] for s in S]+[z]*len(F) for f in funcs])
    # Compute activity prior to identifying equal rows, independently
    # of the old mutual-reachability criterion.
    awake=live(R)
    assert ((index[L] not in awake)==ok)
    if not ok:
        counts['impossible']+=1
        assert L not in r
        return
    assert awake=={x for x in S if L[x]}
    V=tuple(v)+tuple(f[e] for f in funcs)
    Q=tables(R,V)
    by={q:i for i,q in enumerate(dict.fromkeys(Q))}
    reps=list(map(Q.index,by))
    T=[tuple(by[Q[R[x][s]]] for s in reps) for x in reps]
    assert len(T)==len(set(r)|F)
    for x in range(len(R)):
        if x!=reps[by[Q[x]]]:
            assert all(by[Q[R[x][y]]]==by[Q[R[reps[by[Q[x]]]][y]]] and
                       by[Q[R[y][x]]]==by[Q[R[y][reps[by[Q[x]]]]]] for y in range(len(R)))
    H,W=basic(T,e,tuple(V[i] for i in reps))
    assert T[0][:n]==tuple(t[0]) and W[:n]==L and W in H
    assert all(tuple(T[j][:n])==tuple(t[j]) for j in S)
    assert not any(W[n:])
    assert (len(T)==n)==(L in r)
    counts['possible']+=1
    counts['new rows']+=len(T)-n

def named():
    # The four-state fork in order 1,u,c,zero.
    t=((0,1,2,3),(1,0,2,3),(2,2,3,3),(3,3,3,3))
    r,L=basic(t,0,(0,1,1,0))
    assert L==(1,1,0,0) and r[2]==L
    assert all(r[t[x][1]]==tuple(a^(L[x]&b) for a,b in zip(r[x],L)) for x in range(4))
    print('four rows, exact direct read and reversible turn verified')
    # Signed matrix units, last index 2 forms a separate block.
    one,zero=10,11
    s=[(i,j,k) for i,j in [(0,0),(0,1),(1,0),(1,1),(2,2)] for k in (0,1)]
    def mul(x,y):
        if x==zero or y==zero:return zero
        if x==one:return y
        if y==one:return x
        i,j,a=s[x]
        k,l,b=s[y]
        return s.index((i,l,a^b)) if j==k else zero
    M=range(12)
    t=[[mul(x,y) for y in M] for x in M]
    v=[k*(i==j) for i,j,k in s]+[0,0]
    assert all(mul(mul(x,y),z)==mul(x,mul(y,z)) for x,y,z in product(M,repeat=3))
    r,L=basic(t,one,v)
    assert tuple(sum(r[x][:10])%2 for x in M)==L==(1,)*11+(0,)
    assert t[0][2]==2 and t[2][4]==0 and L[t[0][0]]!=L[t[2][0]]
    counts=Counter()
    extend(t,one,v,counts)
    assert counts['impossible']==1
    print('12 states, XOR of ten old readings detects liveness, direct extension impossible')

def sweep():
    seen=set()
    for c,e,lam in laws(4):
        def mul(x,y):
            z=0
            for i,j in product(range(4),repeat=2):
                if x>>i&y>>j&1: z ^= c[i][j]
            return z
        U=set(range(16))
        t={(x,y):mul(x,y) for x,y in product(U,repeat=2)}
        for T in submonoids(U,e,t):
            seen.add(quotient(T,e,t,lambda x:(x&lam).bit_count()%2))
    U={(h,1) for h in (0,3,7,2,6,32,8,24,40,56)}|{(0,2),(0,0)}
    t={(a,b):(cycle(a[0],b[0]),(a[1]*b[1])%4) for a in U for b in U}
    v=lambda x:((x[0]>>4)^(x[0]>>5)^(x[1]>>1))&1
    seen.update(quotient(T,(3,1),t,v) for T in submonoids(U,(3,1),t))
    counts=Counter()
    for t,e,v in seen: extend(t,e,v,counts)
    print('indexed quotient checks',sorted(counts.items()))

if __name__=='__main__':
    named()
    sweep()
