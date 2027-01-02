"""Independent matrix reconstruction and adverse holds in the installed frames."""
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
    bank=json.loads(Path('data/spread.json').read_text())
    masks=json.loads(Path('data/mask.json').read_text())
    T=bank['panels']['EU'[k]]
    for i,(a,b) in enumerate(masks):
        A=J[b]@J[a]
        assert eq(A,J[i]) or eq(A,-J[i])
        assert eq(J[a]@J[b]@A,I)
    angles=np.array([[np.trace(A@U@A.T@U.T)//16 for U in J] for A in J])
    assert eq(angles@angles.T,256*np.eye(256,dtype=np.int64))
    table=[]
    for p,path in enumerate(bank['paths']):
        M=I
        for x in path:M=(I+J[x])@M
        base=[]
        for r,X in enumerate(rays):
            Z=M@X@M.T
            assert not (Z%16).any()
            Z=Z//16
            base.append(Z)
            for x in reversed(path):
                V=np.linalg.matrix_power(I+J[x],3)
                Z=V@Z@V.T
                assert not (Z%8).any()
                Z=Z//8
            assert eq(Z,X)
            for _ in range(3):Z=rotate(Z)
            for j in range(4):
                if j:Z=rotate(Z,W.T)
                assert eq(H@Z,(-1)**(r>>j&1)*Z)
        signs=np.array([[np.trace(X@J[j]) for j in range(256)] for X in base])
        diag=np.zeros(256,dtype=np.int64)
        diag[[0]+T[p]]=16**3
        assert eq(signs.T@signs,np.diag(diag))
        table.extend(base)
    gram=np.array([x.flatten() for x in table])
    assert eq(gram@gram.T,256*np.eye(144,dtype=np.int64)+16*(1-np.kron(np.eye(9,dtype=np.int64),np.ones((16,16),dtype=np.int64))))
    counts=[sum(i in T[j] for j in bank['choice'] if j<9) for i in range(1,256)]
    assert sorted(counts)==[0]*120+[14]*120+[15]*15 and counts[5]==15
    print('EU'[k],'256 signed masks and inverses, 144 paired paths, 20736 ray overlaps, 9 full grade Gram matrices PASS')
    # An actual joint unitary with coherent off-diagonal terms. Side control X
    # rotates one grade and its inverse coherently on the two control branches.
    # Test the signed ensemble on an entangled pure input with exact integers.
    eye=np.eye(2,dtype=np.int64)
    U=3*np.kron(J[0],eye)+4*np.kron(J[1],eye[::-1])
    assert eq(U.T@U,25*np.eye(32,dtype=np.int64))
    vec=np.arange(-15,17,dtype=np.int64)
    X=np.outer(vec,vec)
    S=X*0
    for G in J:
        full=np.kron(G,eye)
        C=full.T@U@full
        S+=C@X@C.T
    B=np.kron(J[1],eye[::-1])
    assert eq(S,256*(9*X+16*B@X@B.T))
    assert not eq(S-U@X@U.T,255*(9*X+16*B@X@B.T))
    print('EU'[k],'coherent two-level side memory, uniform mask cancellation and missing-key attack PASS')
for s in range(2,13):
    n=2**s-1
    good=(n+8)//9
    R=n-good
    assert max(sum(j%9==i for j in range(n)) for i in range(9))==good
    a=F(1,n+1); q=F(good,n+1)
    assert a/(1-q)==F(1,1+R)
    print(s,'decision signs, max silent',good,'exact optimal joint mass',a/(1-q))
# Adaptive two-state, two-crossing example. Each controller state picks a mixture
# of identity, maximal silence and no silence. Dummy pass toggles the controller,
# while release returns to the same state. Sum a rational absorbing process.
for t in range(1,6):
    def solve(rows,onlive):
        m=[sum(a*b for a,b in zip(w,[127,15,0]))/128 for w in rows]
        c=[sum(w[i]*onlive[i][j] for i in range(3))/128 for j,w in enumerate(rows)]
        return [(c[0]+m[0]*c[1])/(1-m[0]*m[1]),(c[1]+m[1]*c[0])/(1-m[0]*m[1])]
    rows=[[F(t,6),1-F(t,6),F(0)],[F(1,2),F(1,4),F(1,4)]]
    p=g=[F(1),F(1)]
    for j in range(2):
        p=solve(rows,[p]*3)
        g=solve(rows,[g,[0,0],[0,0]])
        for a,b in zip(p,g):assert 0<=a-b<=F(1,113) and 112*(a-b)<=1-a
print('adaptive side memory, two releases with geometric retries PASS')
