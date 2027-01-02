"""Independent exact E/U matrices for activation, basis transport and bias tomography."""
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
    G=json.loads(Path('data/guard.json').read_text())
    for t,(a,c0) in zip(G['rows'],G['commands']):
        A=J[c0]@J[a]
        assert all(eq(A@X@A.T,rays[s^t]) for s,X in enumerate(rays))
    print('EU'[k],'signed pulses on all 256 seed/ray pairs PASS')
    sch=json.loads(Path('data/balance.json').read_text())['EU'[k]]
    L=[];seen=[];orientation=[]
    for i,word in enumerate(sch['words']):
        Z=I
        for a in reversed(word):
            assert eq(J[a].T,-J[a])
            Z=(I+J[a])@Z
        seed=sch['seeds'][int(i>=2)]
        basis=sch['panels'][i]
        H=[];addr=[]
        for a in seed:
            X=Z.T@J[a]@Z
            assert not (X%(2**len(word))).any()
            X=X//(2**len(word))
            h,sgn=next((j,s) for j,U in enumerate(J) for s in (-1,1) if eq(U,s*X))
            H.append((X,0*I) if eq(X,X.T) else (0*I,X))
            addr.append((h,sgn))
        orientation.append(addr)
        def sums(z):
            out=[0]
            for t in z:out.extend([x^t for x in out])
            return sorted(out[1:])
        assert sums(h for h,_ in addr)==sums(basis)
        seen+=sums(basis)
        # Exact Gaussian integer matrices, each rank-one projector scaled by 16.
        for s in D:
            A,C=I,0*I
            for j,(x,y) in enumerate(H):
                e=(-1)**(s>>j&1)
                A,C=A+e*(A@x-C@y),C+e*(A@y+C@x)
            assert eq(A,A.T) and eq(C,-C.T)
            assert eq(A@A-C@C,16*A) and eq(A@C+C@A,16*C) and A.trace()==16
            L.append(np.concatenate((A,C)).ravel())
    assert sorted(seen)==list(range(1,256))
    L=np.array(L)
    assert eq(L@L.T,16*np.ones((272,272),dtype=np.int64)+np.kron(np.eye(17,dtype=np.int64),256*I-16))
    assert (L.sum(axis=0)==np.concatenate((272*I,0*I)).ravel()).all()
    # Real directions see none of the imaginary counterstates.
    assert sum(not eq(X,X.T) for X in J)==120
    print('EU'[k],'all 272 signed rank-one effects, 73984 pair products, 120 blind axes PASS')
    if not k:cal={}
    cal['EU'[k]]=orientation
import sys
signed=json.dumps(cal,separators=(',',':'))+'\n'
if '--write' in sys.argv:Path('orientation.json').write_text(signed)
assert Path('orientation.json').read_text()==signed

# Recompute each posterior matrix and verify the nonconstant singular bound by exact squares.
C=np.array([[(-1)**((i&j).bit_count()) for j in D] for i in D])
for a in D[1:]:
    for b in (0,1):
        p=[G['rows'][i] for i in D if C[i,a]==(-1)**b]
        T=np.array([[p.count(i^j) for i in D] for j in D])
        vals=[8]+G['walsh'][2*a-2+b]
        assert eq(T@C,C*np.array(vals)) and max(map(abs,vals[1:]))==4
print('30 actual posterior kernels diagonalized over all characters PASS')
# Compare the claimed rate to the exact family at rational overlaps approaching the threshold.
from rate import cert
for step in [3,6,9]:
    u=10**step
    g=F(u*u-1,u*u+1);s=F(2*u,u*u+1)
    f=(7+2*g*s)/8
    bound=F(cert(F(1),f,F(0))['gamma_lower'])
    loss=s*s/4
    assert bound<loss and (F(39,10) if step>=3 else 0)<loss/bound<F(41,10)
    print('angle parameter 10^-'+str(step),'mode loss / certified exponent between 3.9 and 4.1')
