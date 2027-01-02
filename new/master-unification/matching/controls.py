"""Exact signed control adapted from Master X. Rebuild rays from read operators."""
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
    F0=json.loads(Path('data/probes.json').read_text())
    sent=F0['charts']['EU'[k]]
    frames=[]
    for path in [[1]*4,F0['chronological']]:
        M=I
        for a in path:
            assert eq(J[a].T,-J[a])
            M=(I+J[a])@M
        assert eq(M.T@M,16*I)
        current=[]
        for i,X in enumerate(rays):
            Z=M@X@M.T
            assert not (Z%16).any()
            Z=Z//16
            assert eq(Z@Z,16*Z) and np.trace(Z)==16
            current.append(Z)
            for a in reversed(path):
                # Three positive turns undo a single positive turn up to scalar phase.
                V=np.linalg.matrix_power(I+J[a],3)
                Z=V@Z@V.T
                assert not (Z%8).any()
                Z=Z//8
            assert eq(Z,X)
            for _ in range(3):Z=rotate(Z)
            for j in range(4):
                if j:Z=rotate(Z,W.T)
                assert eq(H@Z,(-1)**(i>>j&1)*Z)
            assert eq(Z,X)
        frames.append(current)
    for i,T in enumerate(frames):
        assert eq(sum(T),16*I)
        assert all(np.trace(x@y)==256*int(x is y) for x in T for y in T)
        weights=[]
        for A in J:
            values={int(np.trace(x@A@x@A.T)) for x in T}
            assert len(values)==1 and values<={0,256}
            weights.append(values.pop())
        assert [j for j,w in enumerate(weights) if w]==sent['silent'][i]
    assert all(np.trace(x@y)==16 for x in frames[0] for y in frames[1])
    # Bell catalogue and all nonzero attacks, across the actual frame pair
    classes=[sum(j in W for W in sent['silent']) for j in range(256)]
    assert [classes.count(i) for i in (0,1,2)]==[225,30,1]
    assert classes[6]==1 and classes[0]==2
    print('EU'[k],'32 forward and inverse paths, 256 cross probabilities and 8192 grade tests PASS')
    print('EU'[k],'dummy acceptance 0, 1/2, 1 multiplicities',[classes.count(i) for i in range(3)])
# Qudit counterexample: exact components for a fixed basis dummy x=0 and all d
# maximally mixed side basis entries. Orthogonal target and error flags.
for d in (2,4,8,16,32):
    for v in (F(1,5),F(1,1024),F(1,10**6)):
        a=(1-v*v)/(1+v*v)
        b=2*v/(1+v*v)
        assert a*a+b*b==1
        r=0
        # The exceptional projection is sum_i |ii><jj|/d on G,B.
        for j in range(d):
            good=[F(int(i==0 and j==0))+(a-1)*int(j==0)/d for i in range(d)]
            bad=[b*int(j==0)/d for i in range(d)]
            r+=(sum(x*x for x in good[1:])+sum(y*y for y in bad))/d
        assert r==(b*b+(1-a)**2*(1-F(1,d)))/d**2
        contrast=sum(abs((a+(-1)**i*b)**2-1) for i in range(d))/(2*d)
        assert contrast==a*b
        if v==F(1,10**6):assert (1-F(1,10**9))*d*d*r<contrast**2<=d*d*r
print('correlated substitution and dimension loss for d=2,4,8,16,32 PASS')
for s in range(2,30):
    theta=F(1,2**s)
    r=theta/(1-theta)
    assert theta/(theta+(1-theta)*r)==F(1,2)
    q=F(3,16)
    p=q+(1-q)*theta
    assert q/p-q==(1-p)*q/p
for n in (1,12,516,306178):
    s=1
    while 512*n*10000>2**s-1:s+=1
    assert (2**(s-1)-1)<512*n*10000<=2**s-1
    print('interfaces',n,'eta <= 1/100, decision bits',s,'expected slots at most',n*2**s)
print('selection bias, phase lower bound and dyadic decision costs PASS')
# Independent threshold grid for all scalar estimates in the filling proof.
for i in range(257):
    z=F(i,512)
    t=F(1,32768)
    assert 1-(z+4*t)**2>=1-z*z-5*t>=F(7,10)
    for m in [F(3,4),F(1)]:
        assert (1-z*z-5*t)*(m/2+20*t)>=m*(1-z)/2+6*t
        assert m/2-20*t-4*t*t>=F(37,100)
        assert (1-z+16*t)*(m-4*t*t)>=m*(1-z)+8*F(1415,1000)*t
        assert 2*t<m*m/128
print('filling constants at maximum tolerance on 514 endpoint cases PASS')
