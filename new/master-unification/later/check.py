"""Independent word, matrix, time and rank checks. No floating point."""
from pathlib import Path
from fractions import Fraction as Q
from collections import Counter
from itertools import product
import json,sys,ast
import numpy as np
import sympy as s
assert __debug__
d=Path(sys.argv[1]); bank=json.loads((d/'menus.json').read_text())
def span(V):
    S={0}
    for x in V:S|={y^x for y in S}
    return S
for k in 'EU':
    rows=ast.literal_eval((d/('Closure'+k+'.obl')).read_text().splitlines()[0].split('compare = ')[1].split('}')[0])
    def B(x,y):return sum((r&y).bit_count() for i,r in enumerate(rows) if x>>i&1)%2
    data=bank[k]; P=data['P']
    assert P==[B(x,2)*B(x,1) for x in range(256)]
    def step(x,i):return x^((1<<i)*B(x,1<<i))
    sets=[{x} for x in range(256)]
    ranks=[];first=[-1]*256
    for n in range(5):
        ranks.append([len(span(S)).bit_length()-1 for S in sets])
        flags=[0]*256
        for b,S in enumerate(sets):
            flags[b]=int(any(B(z,1) or B(z,2) for z in S))
            if ranks[n][b]>=7 and first[b]<0:first[b]=n
        assert flags==data['levels'][min(n,len(data['levels'])-1)]
        if n==2:
            b=next(b for b in range(1,256) if ranks[n][b]==6)
            T=span(sets[b])
            perp=[x for x in range(1,256) if all(not B(x,y) for y in T)]
            assert len(perp)==3
            a,c=perp[:2]
            assert sum(B(a,u)*B(c,u) for u in range(256))==64
            print(k,'surviving two-turn grade',b,'annihilator',perp)
        sets=[S|{step(x,i) for i in range(8) for x in S} for S in sets]
    assert min(ranks[3][1:])>=7 and max(first)==3 and min(ranks[4][1:])==8
    print(k,'ranks by depth',*[sorted(Counter(r[1:]).items()) for r in ranks])
    data.update(ranks=ranks,first=first)
    # Check the complete signed basis, conjugation and trace support of every flip.
    vec=[0]
    for x in data['axes']:vec+=[z^x for z in vec]
    def J(x):
        a=vec.index(x);u,v=a%16,a//16
        return np.eye(16,dtype=int)[np.arange(16)^u]*np.array([(-1)**((j&v).bit_count()) for j in range(16)])[:,None]
    U=[J(x) for x in range(256)]
    V=np.stack(U).reshape(256,256)
    assert np.array_equal(V@V.T,16*np.eye(256))
    for i in range(8):
        A=U[1<<i]+np.eye(16,dtype=int)
        for x in range(256):
            M=A@U[x]@A.T;N=2*U[step(x,i)]
            assert np.array_equal(M,N) or np.array_equal(M,-N)
    mismatch=[sum(P[i]!=P[i^a] for i in range(256)) for a in range(256)]
    assert Counter(mismatch)=={0:64,128:192}
    assert [int(m>0) for m in mismatch]==data['levels'][0]
    assert sum((U[1].T+U[1]).flatten()**2)==0
    print(k,'256 signed words, 2048 conjugations, all 192 crossing sectors PASS')
(d/'paths.json').write_text(json.dumps(bank,separators=(',',':'))+'\n')
# Equal opposite rotations in each paired plane, scaled by normalized rank e.
for m in range(1,41):
    for n in range(m+1):
        a,b=m*m-n*n,2*m*n;h=m*m+n*n
        assert a*a+b*b==h*h
        for e in [Q(1,256),Q(1,4),Q(1,2)]:
            R=e*(1-Q(a,h)); V=e*Q(b,h)
            assert V**2==R*(2*e-R)
            assert V**2/e**2==1-Q(a,h)**2
            for sign in [-1,1]:
                A=np.array([[m*m,sign*m*n],[sign*m*n,n*n]])
                assert np.array_equal(A@A,h*A)
print('2580 rational F09 rotations and sharp bias values')
# Independently invert the retry transcript after every erasure.
for n in range(2,9):
    for mask in range((1<<n)-1):
        assert all(sum((-1)**x.bit_count() for x in range(1<<n) if x&mask==y)==0 for y in range(1<<n) if not y&~mask)
print('501 proper retry projections')
# m=2,3,4. Construct Choi matrices for both subchannels with a rational
# traceless orthogonal basis. Check strict positivity and first actual difference.
for m in range(2,5):
    I=s.eye(m); tau=I/m
    def unit(i,j):return I[:,i]*I[:,j].T
    F=[s.diag(*([1]*i+[-i]+[0]*(m-i-1))) for i in range(1,m)]
    for i in range(m):
        for j in range(i):
            A=unit(i,j)
            F.extend([A+A.T,s.I*(A-A.T)])
    norms=[(a*a).trace() for a in F]; n=len(F)
    assert n==m*m-1
    a=s.Rational(1,16*m**4)
    shift=sum((s.kronecker_product(x.T,y)/r for x,y,r in zip(F,F[1:],norms)),s.zeros(m*m))
    last=s.kronecker_product(F[-1].T,tau)/norms[-1]
    for v in [1,-1]:
        C=s.kronecker_product(I,tau)/2+a*(shift+v*last)
        assert C.is_hermitian and all(C[i,i]>sum(abs(C[i,j]) for j in range(m*m) if i!=j) for i in range(m*m))
    Y=F[0]
    for i in range(1,n+1):
        z=[(x*Y).trace()/r for x,r in zip(F,norms)]
        Y=a*(sum((u*x for u,x in zip(z,F[1:])),s.zeros(m))+z[-1]*tau)
        assert Y.trace()==(0 if i<n else a**n)
    print('memory',m,'first signal',n,'positive Choi blocks')
# Exact companion reconstruction and obstruction.
F=bank['F']
assert F==[1,2,4]
for F in [F,[0,1,3,9],[0,1,4,14,16]]:
    r=len(F);K=r*(r-1)+1
    assert { (x-y)%K for x in F for y in F }==set(range(K))
    e=s.eye(r).columnspace();u=s.ones(r,1)
    D=[K*x*x.T+u*(u.T-r*x.T) for x in e]
    assert sum(D,s.zeros(r))==K*s.eye(r)
    for h in range(K):
        assert sum((D[i]*e[j] for i,x in enumerate(F) for j,y in enumerate(F) if (x-y)%K==h),s.zeros(r,1))==u
    B=[s.eye(r)];dims=[]
    for j in range(3):
        C=B+[a*b for a in D for b in B]
        B=[C[i] for i in s.Matrix.hstack(*(x.reshape(r*r,1) for x in C)).rref()[1]]
        dims.append(len(B))
    assert dims[-1]==r*r
    print('K',K,'algebra dimensions',dims)
    if K==7:
        assert s.Matrix.hstack(*(x.reshape(9,1) for x in B)).det()==-23059204
        # Q=(D0 D1 D2)/7, ker Q is the full positive span. Compare direct
        # images of that kernel under three concrete late slices.
        Q0=s.Matrix.hstack(*D)
        bad=s.Matrix.hstack(*Q0.nullspace())
        good=s.Matrix.vstack(*([s.eye(3)]*3))
        for name,L in [('constant',s.eye(3)),('dephased',s.Matrix.hstack(*(x*x.T for x in e))),('full',s.eye(3)),('noisy',s.eye(9)+s.ones(9))]:
            if name=="full":L=s.eye(3).reshape(1,9)
            slices=[s.kronecker_product(s.eye(3),L[:,i:i+3]) for i in range(0,L.cols,3)]
            B0=s.Matrix.hstack(*(x*bad for x in slices));G0=s.Matrix.hstack(*(x*good for x in slices))
            meet=B0.rank()+G0.rank()-B0.row_join(G0).rank()
            assert (meet==0)==(L.rank()==L.cols)
            print(name,'slice matrix rank',L.rank(),'of',L.cols,'intersection',meet)
