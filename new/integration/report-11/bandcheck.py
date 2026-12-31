"""Independent residue tests and a rigorous lift with initially intersecting bank spaces."""
from fractions import Fraction as F
from math import isqrt
from pathlib import Path
import json,sys
import sympy as S
from bands import window,split,templates,saves,staircase,raw
from price import trim,bounds,exact

def lift():
    # In color B the two end banks initially span the entire two-plane.
    # In color A the center bank is its constant line.
    tau=S.Rational(1,10000)
    gamma=81*tau
    q=tau**2
    v=S.Rational(3,4)
    z=S.Matrix([[2,1],[1,2]])/S.sqrt(5)
    G=z.T*z
    assert G==S.Matrix([[1,S.Rational(4,5)],[S.Rational(4,5),1]])
    A=S.Matrix([1,1,0,0,0])*S.sqrt((1-tau)/2)+S.eye(5)[:,4]*S.sqrt(tau)
    B=S.eye(5)[:,:2]*S.sqrt(1-tau)+S.eye(5)[:,2:4]*S.sqrt(tau)
    D=S.eye(5)[:,:2]*z*S.sqrt(1-gamma)
    U=S.eye(5)[:,2:4]*(B.T*D)/S.sqrt(tau)
    W=U-D
    assert A.T*A==S.eye(1) and B.T*B==S.eye(2)
    assert A.T*U==S.zeros(1,2) and B.T*W==S.zeros(2)
    h=(1-gamma)*(1-tau)/tau
    assert U.T*U==U.T*W==G*h and W.T*W==G*(h+1-gamma)
    left=(B[:,0].T*U[:,0])[0,0]**2
    right=(B[:,1].T*U[:,1])[0,0]**2
    center=(A.T*W*W.T*A)[0,0]
    assert left==right>=v and center>=1+v
    # Both top square roots diagonalize on the constant line and its perpendicular.
    def root_floor(f,N=10**30):
        return F(isqrt(N*N*int(f.p)//int(f.q)),N)
    diag=F(q*h)
    for l in [S.Rational(9,5),S.Rational(1,5)]:
        a,b=1-q*h*l,1-q*(h+1-gamma)*l
        assert min(a,b)>0
        diag+=root_floor(a*b)/2
    # q=1/10^8 would force v=1. For the actual device choose q'=1/(10^8+3/4).
    # Redo the two spectral comparisons at that precise loss.
    r=10**8+1
    loss=1/(r-1+v)
    assert 0<loss<q and diag**2>=F(1-q)
    diag=F(loss*h)
    for l in [S.Rational(9,5),S.Rational(1,5)]:
        a,b=1-loss*h*l,1-loss*(h+1-gamma)*l
        diag+=root_floor(a*b)/2
    assert diag**2>=F(1-loss)
    n=3*(r-1)+1
    assert staircase(n,F(1-loss))==2*n-3
    return dict(r=r,n=n,loss=str(loss),v=str(v),tau=str(tau),gamma=str(gamma),
                bankOverQ=list(map(str,[left,center,right])),biasLower=str(diag),
                dimension=2*n-3)

def checks():
    counts=[]
    for k in range(1,7):
        for j in range(1,k+1):
            count=0
            for t in templates(k,j):
                count+=1
                c=t[0].count(-1)
                assert len(t[0])<=k and sum(t[1])==2*(len(t[0])-c)
                r=11
                edges=coords=0
                for row in split(t,r):
                    edges+=1+sum(x-1 for x in row['degree'])
                    shape,requires=trim(row,F(1)-F(1,r))
                    coords+=sum(shape)
                    assert min(row['leaves'])>=1
                assert edges==(r-1)*k+c+sum(t[-1])<=(r-1)*k+j
                assert coords<=2*(len(t[0])-c)+k<=3*k-2*c
            counts.append([k,j,count])
    tested=0
    for n in range(1,129):
        for r in range(3,23):
            p=1-F(1,r)
            assert staircase(n,p)==2*n-2*n//(2*r-1)
            tested+=1
        for v in [F(1,20),F(13,20),F(4,5),F(9,10)]:
            for r in [3,4,7,13]:
                p=1-1/(r-1+v)
                if bounds(n,p)[1]!=bounds(n,p)[2]:continue
                assert staircase(n,p)==exact(n,p)
                tested+=1
    # All jumps for n <= 10. No general solver used to produce these expectations.
    for n in range(1,11):
        for k in range(1,(n-1)//2+1):
            r,j=window(n,k)
            if 2*j>=k:
                lo=1-F(1,r)
                hi=lo+F(1,10**12)
            elif k==3:
                lo=1-F(5,5*r-1)
                hi=lo+F(1,10**12)
            else:
                assert (k,r,j)==(4,3,1)
                a,b,d=json.loads(Path('certificates/path.json').read_text())['boxes']['p']
                lo,hi=F(int(a),10**d),F(int(b),10**d)
            assert saves(n,k,lo) and not saves(n,k,hi)
    assert raw(3,1,F(2,3)) and not raw(3,1,F(7,10))
    assert raw(5,2,F(2,3))
    a=lift()
    receipt=dict(templates=counts,comparisonCount=tested,threeHubLift=a)
    f=Path('certificates/bands.json')
    s=json.dumps(receipt,indent=1)+'\n'
    if '--write' in sys.argv:f.write_text(s)
    assert f.read_text()==s
    print(sum(l[-1] for l in counts),'templates through six savings and',tested,'dimension checks')
    print('All steps through n=10, three compressed decisions and an intersecting-bank lift for',a['n'],'cases')

if __name__=='__main__':checks()
