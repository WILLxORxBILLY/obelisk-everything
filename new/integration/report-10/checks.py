"""Exact algebraic matrices, rejection controls and finite arithmetic checks."""
import json,sys
from pathlib import Path
from itertools import product
from fractions import Fraction as F
from math import ceil
from sympy import Matrix,zeros,eye,diag,sqrt,simplify,Rational as Q, Integer
import price

def out(name,value):
    text=json.dumps(value,indent=1,sort_keys=True)+'\n'
    path=Path('certificates')/name
    if '--write' in sys.argv:path.write_text(text)
    assert path.read_text()==text
def check(X):assert X.applyfunc(simplify)==zeros(*X.shape),X
def rows(X):return [[str(simplify(x)) for x in row] for row in X.tolist()]
def seven():
    a=sqrt(13)/sqrt(28);b=sqrt(5)/sqrt(28);c=3/sqrt(14)
    Y=Matrix([[a,0,a,0],[b,0,-b,0]])
    H=Matrix([[1,1],[1,-1]])/sqrt(2)
    W=diag(H,H)
    V=Matrix([0,1])
    R=eye(4)
    R[0,0]=R[2,2]=2/sqrt(14);R[0,2]=R[2,0]=-1/sqrt(14)
    check(R**2+Y.T*Y-eye(4))
    K=Y.row_join(c*V).col_join((W*R).row_join(-W*Y.T*V))
    check(K.T*K-eye(5))
    O=zeros(6).row_join(K).col_join(K.T.row_join(zeros(5)))
    check(O**3-O)
    assert (O*O).trace().simplify()==10 and O.trace()==0
    # The last-column coupling is needed. Killing just the corner makes a
    # principal minor of the norm slack negative.
    broken=K.copy()
    broken[2:,4]=zeros(4,1)
    minor=simplify((eye(5)-broken.T*broken).extract([0,4],[0,4]).det())
    assert minor<0
    edge=broken.copy()
    edge[2:4,2:4]=zeros(2);edge[4:6,0:2]=zeros(2)
    direction=Matrix([1,0,1,0,0])
    excess=simplify((edge*direction).dot(edge*direction)/2-1)
    assert excess==Q(3,14)
    names=['HL','HR','H0','L1','L2','R3','R4']
    masks=[0,0,9,17,34,66,1,1,2,2,4]
    data=[]
    blocks=[([0,1],[0,1]),([0,1],[2,3]),([0,1],[4]),([2],[0,1]),
        ([3],[0,1]),([4],[2,3]),([5],[2,3])]
    for i,(rr,cc) in enumerate(blocks):
        A=K.extract(rr,cc)
        assert A.rank()==1 and simplify((A.T*A).trace())==Q(9,14)
        x=Matrix([1]) if len(rr)==1 else A[:,0]/c
        y=A.T*x/c
        check(A*y-c*x)
        enc=[]
        for bit in [0,1]:
            psi=zeros(11,1)
            for j,z in zip(rr,x):psi[j]=z/sqrt(2)
            for j,z in zip(cc,y):psi[6+j]=(-1)**bit*z/sqrt(2)
            check(psi.T*psi-eye(1))
            enc.append(rows(psi.T)[0])
            # Compute the quadratic form by the exact contributions on its support.
            terms=[(u,v,simplify(psi[u]*O[u,v]*psi[v])) for u in range(11) for v in range(11)
                  if psi[u]*O[u,v]*psi[v]!=0]
            assert all(masks[u]^masks[v]==1<<i for u,v,_ in terms)
            for g in range(128):
                val=sum((-1)**((g&masks[u]).bit_count()+(g&masks[v]).bit_count())*x for u,v,x in terms)
                assert val==(-1)**(bit+((g>>i)&1))*c
        data.append(dict(edge=names[i],preparations=enc))
    out('seven.json',dict(K=rows(K),basisMasks=masks,labels=data,minor=str(minor),excess=str(excess)))
    print('11D isometry and spectrum, 1792 final signed expectations; rejected shortcuts',minor,excess)

def arithmetic():
    # Check the induction with weight -1, -2, and all branches that can become negative.
    sat=0
    for s,a,f in product(range(1,41),range(14),range(8)):
        for c in range(1+s+a):
            for income in [0,1,2]:
                W=s+2*(a+f)-2-2*f-c+income
                assert W>=a-2
                if W==-2:assert a==0 and c==s
                if W==-1:assert a==0 or (a==1 and c==s+1)
                sat+=1
    # All n under 11 except 9 are shortcut cases. Sweep every rational p of
    # denominator <= 70. Enumerate every relevant partition of savings separately.
    law=0
    for denominator in range(2,71):
        for numerator in range(denominator//2+1,denominator):
            p=F(numerator,denominator);q=1-p;r=ceil(1/q)
            for n in (1,2,3,4,5,6,7,8,10):
                k=max(k for k in range(n+1) if (r-1)*k+ceil(F(k,3 if 5*(r*q)-q>=5 else 2))<=n)
                assert price.exact(n,p)==2*n-k
                law+=1
    assert price.exact(9,F(5,8))==14
    assert price.exact(1075200,F(2,3))==1720320
    assert price.exact(16862860541952,F(2,3))==26980576867124
    hubs=0
    for r in range(3,41):
        for j in range(2,r+1):
            u=F(4,j+3)
            q=1/(r-1+u)
            assert (j*j*u-(j-1+u)-(j-1)*(1-u))**2==4*(j-1+u)*(j-1)*(1-u)
            assert j*j*u-(j-1+u)-(j-1)*(1-u)>0
            # Two rational eigenvalues determine the attaining residual matrix.
            g=(r-j)*q
            assert 1-g+(j-1)*q*(1-u)/(j-1)==j*q
            n=(r-1)*(j+1)+1
            assert price.exact(n,1-q)==2*n-j-1
            hubs+=1
    print(hubs,'exact hub-star crossings, two large charged fibres')
    curves=[]
    for r in range(3,41):
        qb=F(5,5*r-1)
        assert qb==F(1,r-F(1,5))
        for q in [F(1,r),qb-F(1,10**5),qb,(qb+F(1,r-1))/2]:
            t=1-(r-1)*q
            assert (4*q>=5*t)==(q>=qb)==(2*t<=q or (2*t-q)**2<=q*q-t*t)
        for n in range(1,1001):
            p=F(r-1,r)
            assert price.exact(n,p)==2*n-2*n//(2*r-1)
        curves.append(dict(r=r,one=r,two=2*r-1,three=3*r-2,p=str(1-qb),saturation=str(F(r-1,r))))
    out('breaks.json',curves)
    print(sat,'weight transitions,',law,'small dimensions, 38000 reciprocal cases')
def trees():
    N=0
    for r in (3,4,5):
        p=1-F(5,5*r-1)
        for k in range(1,7):
            for surplus in range(3):
                j=1+(r-1)*k+surplus
                for row in price.candidates(j,k,r,p):
                    sides,tests=price.trim(row,p)
                    big,alls=price.skeleton(row)
                    assert sum(sides)<=3*k-2
                    assert sum(big)==2*j-k and len(alls)==j and len(tests)<=2*k-1
                    N+=1
    print(N,'decorated trees checked before and after compression')
def realchecks():
    import z3
    print('z3',z3.get_version_string())
    # Raw complex equations, and bank-compressed equations with different variables.
    single={'parents':[],'degree':[2],'leaves':[2],'savings':[1]}
    for trim in [False,True]:
        for p in (F(1,2),F(2,3)):
            verdict=price.decision(single,p,trim).check()
            assert verdict==(z3.sat if p<=F(1,2) else z3.unsat)
    pair={'parents':[0],'degree':[3,3],'leaves':[2,2],'savings':[1,1]}
    assert price.decision(pair,F(1,2)).check()==z3.sat
    assert price.decision(pair,F(3,4)).check()==z3.unsat
    print('6 exact real decisions, raw and compressed')
if __name__=='__main__':
    seven()
    arithmetic()
    trees()
    realchecks()
