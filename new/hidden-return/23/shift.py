"""Rational reconstruction and matched waiting tests. No sampled input."""
from fractions import Fraction as F
from itertools import product
from collections import Counter
from math import comb
import csv,json
from pathlib import Path
import sympy as sy

def plus(a,b):return tuple(x+y for x,y in zip(a,b))
def scale(g,a):return tuple(g*x for x in a)
def cross(a,b):
    d,x,z=a;e,u,v=b
    return (4*(z*u-x*v),4*(z*e-d*v),4*(d*u-x*e))
def coeff(a,b):
    d,x,z=a;e,u,v=b
    A,H,C=d+x,-2*z,d-x
    D,J,F=e+u,-2*v,e-u
    i,j,k=2*(A*J-H*D),4*(A*F-C*D),2*(H*F-C*J)
    return ((i+k)/2,(i-k)/2,-j/2)
def rim():
    R=[]
    for j in range(4):
        for t in (0,605,1214,1833,2465,3116,3792,4501,5248,6045,6903,7834,8859):
            a=F(t,10000)
            x,z=(1-a*a)/(1+a*a),-2*a/(1+a*a)
            for _ in range(j):x,z=z,-x
            R.append((F(1),x,z))
    assert len(set(R))==52 and all(x*x+z*z==1 for d,x,z in R)
    assert sum(x for d,x,z in R)==sum(z for d,x,z in R)==0
    for i,p in enumerate(R):
        for j,q in enumerate(R):
            d,x,z=cross(p,q)
            assert coeff(p,q)==(d,x,z)
            assert (d>0 and x*x+z*z<=1)==((j-i)%52 in (1,2))
    gains=[]
    for i,a,b in product(range(52),(1,2),(1,2)):
        p=R[(i-a)%52];q=R[i];r=R[(i+b)%52]
        out=cross(cross(p,q),cross(q,r));g=out[0]
        assert out==scale(g,q) and 0<64*g*g<63
        gains.append([i,a,b,g])
    print('52 rational sites, 2704 ordered tests, 208 admissible two-step gains')
    return R,gains
def det_checks():
    a,b,c=[sy.symbols(k+'0:3')for k in 'abc']
    det=sy.det(sy.Matrix([a,b,c]))
    assert all(sy.expand(x+64*det*y)==0 for x,y in zip(cross(cross(a,b),cross(b,c)),b))
    for m in range(1,6):
        # g=1/2 is a separate algebraic test of the proof for 0<g<1.
        A=sy.Matrix([[sy.Rational(1,2)**(2**(i+j)-1)for j in range(m)]for i in range(m)])
        assert sy.sign(A.det())==(-1)**(m*(m-1)//2)
    print('Double cross polynomial identity, five signed Vandermonde determinants')
def rotor(n):
    u,v=F(1),F(0);ans=[]
    for i in range(n):
        assert u*u+v*v==1
        ans.append((u,v,F(1,2)+v/4))
        u,v=(3*u-4*v)/5,(4*u+3*v)/5
    return ans
def interval():
    seq=rotor(81)
    assert len(set(seq))==81
    assert sy.Matrix([[sy.Rational(seq[i+j][2])for j in range(3)]for i in range(3)]).det()!=0
    # A compressed Toeplitz effect, mixed torsion and infinite order. Frequencies (-1)^b z^i.
    m=8
    modes=list(product(range(2),range(m)))
    coef={(0,0):F(1,2),(1,0):F(1,12),(0,1):F(1,12),(0,-1):F(1,12)}
    def ratio(x,y):return (y[0]^x[0],y[1]-x[1])
    pairs=Counter(ratio(i,j) for i in modes for j in modes)
    E=[[coef.get(ratio(i,j),F(0))*len(modes)/pairs[ratio(i,j)]for j in modes]for i in modes]
    assert all(u[i]==F(1,2) and sum(map(abs,u))<F(7,8)for i,u in enumerate(E))
    assert all(sum(E[i][j] for i,x in enumerate(modes)for j,y in enumerate(modes)if ratio(x,y)==d)==len(modes)*coef.get(d,0)for d in pairs)
    # Stable tail 1/(16*2^n) via two-state classical retention, visible in the same effect.
    with open('data/wait.csv','w')as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow(['wait','cos','sin','p1','p1_mixed','stochastic_limit'])
        for n,(u,v,p)in enumerate(seq):
            w.writerow([n,u,v,p,F(1,2)+F((-1)**n,12)+u/6+F(1,16*2**n),F(1,2)+F((-1)**n,12)+F(1,16*2**n)])
    print('Rank-three wait witness and exact 16-mode compression with two-state stable tail')
    return [str(i[2])for i in seq]
def stats():
    for n in range(1,14):
        fixed=Counter();fresh=Counter()
        for z in product((1,2),repeat=n):
            fresh[sum(z)]+=1
            if len(set(z))==1:fixed[sum(z)]+=1
        assert fresh=={n+k:comb(n,k)for k in range(n+1)}
        assert fixed=={n:1,2*n:1}
    # 3/4 accurate diagnostic of the first shift. Forward posterior after +, smoothing after net 3.
    M={(i,j):F(3 if i==1 else 1,8)for i,j in product([1,2],repeat=2)}
    assert sum(M.values())==1
    assert sum(v for (i,j),v in M.items()if i==1)==F(3,4)
    assert M[1,2]/(M[1,2]+M[2,1])==F(3,4)
    print('8192 length-13 tapes, fixed and fresh displacements, diagnostic and smoothing checked')
if __name__=='__main__':
    R,g=rim();det_checks();stats()
    Path('data/shift.json').write_text(json.dumps(dict(rim=R,gains=g,p=interval()),default=str,separators=(',',':'))+'\n')
