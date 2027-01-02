"""Independent integer contractions of the actual signed sensor and partial exchanges."""
from pathlib import Path
import numpy as np
import json
from math import prod,comb,ceil,log,sqrt
from fractions import Fraction as F
assert __debug__
cfg=json.loads(Path('data/plan.json').read_text())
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
    for i in range(12):
        checks.append(H)
        if i<8:assert any(eq(H,s*J[f['questions'][i]]) for s in (1,-1))
        H=rotate(H)
    for i in range(8):
        assert eq(checks[i]@checks[i+4],-checks[i+4]@checks[i])
        for j in range(i+1,i+4):assert eq(checks[i]@checks[j],checks[j]@checks[i])
        X=J[f['twins'][i]]
        assert [int(eq(X@H,-H@X)) for H in checks[:8]]==[int(i==j) for j in range(8)]
    # Verify the unobserved channel, including all imaginary grade coordinates.
    for x,X in enumerate(J):
        for H in checks[:8]:X=X+H@X@H
        assert eq(X,256*I if x==0 else 0*I)
    def frame(start):
        a=[]
        for s in D:
            X=I
            for j,H in enumerate(checks[start:start+4]):X=X@(I+(-1)**((s>>j)&1)*H)
            assert np.trace(X)==16 and eq(X@X,16*X)
            a.append(X)
        return a
    P0,P4=frame(0),frame(4)
    assert all(np.trace(X@Y)==16 for X in P0 for Y in P4)
    for s,X in enumerate(P0):
        for _ in range(3):X=rotate(X,W.T)
        a,c=cfg['actors'][s]
        L=J[a]@J[c]
        X=L@X@L.T
        if not s:zero=X
        assert eq(X,zero)
    # Noncommuting instrument, physical order. Check 4096 transcripts.
    for x,X in enumerate(P0):
        for y,Y in enumerate(P4):
            assert eq(Y@X@Y,16*Y)
    P8=frame(8)
    assert all(eq(Z@Y@X@Y@Z,256*Z) for X in P0 for Y in P4 for Z in P8)
    # Every suffix leak, classical balanced linear maps of rank r.
    for r in range(5):
        tv=F(sum(abs((1<<r if s%(1<<r)==0 else 0)-1) for s in D),32)
        assert tv==1-F(1,2**r)
    print('EU'[k],'256 erased grades, 8 deletions, 16 corrections, 4096 transcripts PASS')
# Hidden star family T. Integers parameterize a rational unit circle.
for d in (3,4,8,16):
    for a,c,t in [(0,1,1),(3,4,5),(5,12,13),(1,0,1)]:
        M=np.eye(d*d,dtype=np.int64)*t
        for j in range(1,d):
            r,s=(a,c) if j==d-1 else (t,0)
            M[j,j]=M[d*j,d*j]=s
            M[j,d*j],M[d*j,j]=r,-r
        assert eq(M@M.T,t*t*np.eye(d*d))
        blocks=M.reshape(d,d,d,d).transpose(0,2,1,3)
        # Input E=0, tracial visible register.
        score=F(int((blocks[0,:,:,0]**2).sum()),d*t*t)
        ds=F(a*a,t*t)
        assert score==F(d-1,d)+ds/d
        med=(blocks**2).sum(axis=(0,1))
        star=d*t*t*np.eye(d,dtype=np.int64)
        for j in range(1,d):
            w=a*a if j==d-1 else t*t
            star[0,j]=star[j,0]=w
            star[0,0]-=w;star[j,j]-=w
        assert eq(med,star)
        # Hidden diagonal invariance and actual spectral inequality on the slow mode.
        for j in range(d):
            x=blocks[:,:,:,j].reshape(d*d,d)
            assert eq(x.T@x,np.diag(star[:,j]))
        bound=ds/d*(1-2*(1-ds)/d)**2
        assert 0<=bound<=ds/d and (1-ds/(d-1))**2<=1-bound
    print('D',d,'four partial exchanges, exact score, sealed level, slow modes PASS')
# Exact confidence boundaries and certification schedules (no samples drawn).
assert F(15,16)**47<F(1,20)<F(15,16)**46
for h in [F(63,64),F(127,128),F(1)]:
    delta=16*h-15
    g=delta/16*(1-2*(1-delta)/16)**2
    n=next(j for j in range(1000) if 64*(1-g)**j<=F(1,10000))
    print('lower score',h,'gap',g,'rounds for 1/100',n)
# Non-IID tail certificate. At most two failures.
p=F(63,64)
for j in (256,512):
    tail=sum(comb(j,i)*p**i*(1-p)**(j-i) for i in range(j-2,j+1))
    print(j,'at most 2 failures under threshold',p,'p-value upper rounded to 1e-9',ceil(10**9*tail))
# Deterministic rational subproblem behind the singular-vector inequality.
count=0
for a in range(1,17):
    for b in range(a+1):
        for x in range(-6,7):
            for y in range(-6,7):
                assert (a*a+b*b)*((a*y-b*x)**2+(b*y-a*x)**2)==(a*a-b*b)**2*y*y+((a*a+b*b)*x-2*a*b*y)**2
                count+=1
print(count,'two-mode identities PASS')
# Dirty reference variant, including the sharp equality model.
for p in range(1,9):
    beta=F(p,8)
    for j in range(9):
        h=F(120+j,128)
        # Count the visible populations separately, last sector succeeds with weight j/8.
        y=1-beta+15*beta/16+beta*F(j,8*16)
        assert 1-(1-y)/beta==h
        assert (y>1-beta/16)==(j>0)
        if j:
            g=F(j,128)*(1-F(8-j,64))**2
            assert 16*16*(1-g)**1024<1
            assert 0<1-beta**1024/2<1
print('72 dirty-reference conversions, threshold and strict contraction PASS')
