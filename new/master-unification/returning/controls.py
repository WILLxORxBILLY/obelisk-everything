"""Independent signed matrices, exact exclusion, coherent attack and exhaustive private masks."""
from pathlib import Path
import numpy as np
import json
from math import prod,comb,ceil,log,sqrt
from fractions import Fraction as F
assert __debug__
cfg=json.loads(Path('../reset/data/plan.json').read_text())
P=json.loads(Path('../reference/data/plan.json').read_text())
D=range(16);I=np.eye(16,dtype=np.int64)
eq=np.array_equal
for k,R in enumerate(P['B']):
    f=cfg['frames'][k]
    axes=[96,99]+[v[k] for v in P['basis'][:6]]
    def b(x,y):return sum((r&y).bit_count() for i,r in enumerate(R) if x>>i&1)%2
    def root(x):
        a=sum(b(x,axes[i+1])<<(i//2) for i in range(0,8,2))
        z=sum(b(x,axes[i])<<(i//2) for i in range(0,8,2))
        M=I*0
        for i in D:M[i^a,i]=(-1)**((i&z).bit_count())
        return M
    J=[I]
    for i in range(8):J+=[m@root(1<<i) for m in J]
    W=I
    for a in cfg['cycle'][::-1]:W=(I+J[a])@W
    assert eq(W.T@W,128*I)
    H=J[6];assert eq(H,H.T)
    def rotate(X,op=W):
        a=op.T@X@op
        assert not (a%128).any()
        return a//128
    checks=[]
    rays=[]
    for s in D:
        X=I
        for j in range(4):
            if j:X=rotate(X,W.T)
            X=(I+(-1)**((s>>j)&1)*H)@X
        assert eq(X@X,16*X) and np.trace(X)==16
        rays.append(X)
    routes=json.loads(Path('data/routes.json').read_text())
    for t in D:
        L=I
        for a in routes['words'][str(t)]:
            assert eq(J[a]@J[a],-I)
            assert eq((I+J[a])@(I+J[a]),2*J[a])
            L=J[a]@L
        for s,X in enumerate(rays):
            assert eq(L@X@L.T,rays[s^t])
    print('EU'[k],'256 exact signed terminal actions PASS')
from collections import Counter
from itertools import combinations_with_replacement,islice
# Independent support recursion. Cover the first missing point using any translate.
def subspace(values):
    b=[0]*4
    for j in values:
        for i in range(3,-1,-1):
            if j>>i&1:
                if b[i]:j^=b[i]
                else:
                    b[i]=j
                    break
    return sum(map(bool,b))
def mincost(c):
    from functools import lru_cache
    candidates=[[j for j in c if j>>i&1] for i in D]
    @lru_cache(None)
    def f(s):
        if not s:return 0
        return 1+min(f(s&~j) for j in candidates[(s&-s).bit_length()-1])
    return f(65535)
cache={}
ch=Counter()
for mask in range(1,65536):
    S=[i for i in D if mask>>i&1]
    c=frozenset(sum(1<<(i^t) for i in S) for t in D)
    if c not in cache:cache[c]=mincost(c)
    ch[(5-subspace(i^S[0] for i in S),cache[c])]+=1
assert [[*k,v] for k,v in sorted(ch.items())]==routes['histogram']
print('65535 supports by pivot recursion and elimination',len(cache),'orbits PASS')
# Enumerate all unordered deterministic laws of eight equiprobable addresses.
A=np.array([[(-1)**((i&j).bit_count()) for j in range(1,16)] for i in D],dtype=np.int16)
it=combinations_with_replacement(D,8)
laws=Counter()
while rows:=list(islice(it,10000)):
    z=np.array(rows)
    m=np.abs(A[z].sum(axis=1)).max(axis=1)
    for x,y in zip(m,(z==0).sum(axis=1)):laws[int(x),int(y)]+=1
assert min(x for x,y in laws)==4 and max(y for x,y in laws if x==4)==3
assert sum(laws.values())==comb(23,8)
print('all',sum(laws.values()),'eight-address laws, best Walsh numerator 4, attaining count by zero actions',sorted((y,n) for (x,y),n in laws.items() if x==4))
for w in json.loads(Path('data/masks.json').read_text()):
    n=w['change'];t=w['rows']
    B=sum((np.array([[int(i^j==u) for j in D] for i in D]) for u in t))
    assert eq(B@B.T@A,A*np.array(w['spectrum'])**2)
    assert t.count(0)==n
# Perfect-score whole-contact permutation adversary in each arm.
def perm(omit):
    f={(i,j):(i,j) for i in D for j in D}
    for j,i in enumerate([i for i in D if i!=omit]):
        a=(i,0);b=(0,j)
        # When zero is not omitted it is the first i. Otherwise b with j=0 can
        # move the omitted input, which then fails.
        f[a],f[b]=f[b],f[a]
    assert len(set(f.values()))==256
    assert all((j==15)==(u==15) for (i,j),(v,u) in f.items())
    assert [int(f[i,0][0]==0) for i in D]==[int(i!=omit) for i in D]
for z in D:perm(z)
for t in range(1,16):
    count=np.array([[int(i!=j)+int((i^t)!=j) for j in D] for i in D])
    assert F(int(count.min(axis=0).sum()),480)==F(1,30)
print('16 sealed permutations, 15 private binary repairs with exclusion floor 1/30 PASS')
# Disconnected kicks. All size classes up to label permutation.
for r in range(1,16):
    # Choose V swapping 0 and r off A. Extend the prescribed e=0 mapping.
    u={(i,0):(0,i) for i in D}
    def inv(i,j):return j if i<r else r if j==0 else 0 if j==r else j
    for inside in (False,True):
        dom=[(i,j) for i in D for j in D if j and (inv(i,j)<r)==inside]
        ran=[(s,l) for s in D for l in D if s and (l<r)==inside]
        assert len(dom)==len(ran)
        u.update(zip(dom,ran))
    assert len(set(u.values()))==256
    assert all((j<r)==(u[i,inv(i,j)][1]<r) for i in D for j in D)
print('15 partition sizes, clean score one, returned kick preserves both sectors PASS')
# Coherent counterexample. Integer columns scaled by 25 for program and rotation.
psi=[np.array([25,0]),np.array([7,24])]
R=[25*np.eye(2,dtype=int),np.array([[24,-7],[7,24]])]
J=np.array([[0,-1],[1,0]])
P=np.diag([1]*8+[0]*8)
M=np.zeros((256,256),dtype=int)
assert psi[0]@psi[1]==175
out=0*I
for i in D:
    a=i>>3
    T=np.stack([psi[a],J@psi[a]],axis=1)
    assert eq(T@T.T,625*np.eye(2,dtype=int))
    B=np.kron(R[a],np.eye(8,dtype=int))
    for j in D:M[16*j+(j^i),16*i:16*i+16]=B[j]
    actual=np.kron(np.outer(psi[a],psi[a]),np.eye(8,dtype=int))
    U=M[:,16*i:16*(i+1)]
    result=(U@actual@U.T).reshape(16,16,16,16).trace(axis1=0,axis2=2)
    assert eq(result,625**2*P)
    out+=result
assert eq(M@M.T,625*np.eye(256,dtype=int))
score=F(int((M[:16,::16]**2).sum()),625*16)
assert score==F(1201,1250)>F(15,16) and eq(out,16*625**2*P)
print('coherent tag overlap 7/25, clean',score,'U orthogonal, P fixed PASS')
# Scalar audit vs full table. Positive arm but small aggregate.
e=F(1,8)
assert e+(1-e)/16 < 1-e/16
# Live collision, including the entire joint pass output operator.
for m in range(2,17):
    C=np.ones((m,m),dtype=int);S=0*C;S[:,0]=1
    assert S.sum()==m and max(S.sum(axis=1))==1
    S2=np.diag([m]+[0]*(m-1))
    assert eq(S.sum(axis=0),S2.sum(axis=0)) and max(S2.sum(axis=1))==m
    C[-1]=0;C[:,-1]=0;C[-1,-1]=m-1
    assert (C.sum(axis=0)==m-1).all() and (C.sum(axis=1)==m-1).all()
    assert C[-1,0]==0
print('table advantage, tracial pass vs concentration and sharp active blocks PASS')
