"""Independent truncated-power integration and finite adversaries."""
from fractions import Fraction as F
from math import comb, factorial, pi, exp, log, sin
from itertools import product
def weight(y,r,d):
    # Centred hold convolved with three r-bin boxes. Inclusion-exclusion.
    return sum((-1)**j*comb(3,j)*(
        max(0,y+F(3*r+1,2)-j*r)**(3-d) -
        max(0,y+F(3*r-1,2)-j*r)**(3-d))
        for j in range(4))/F(factorial(3-d)*r**3)

def audit():
    count=0
    for r in (1,2,3,5):
        for k in range(13):
            t=F(k,13)
            ix=range(-2*r,2*r+2)
            rows=[[weight(t-i,r,d) for i in ix] for d in range(3)]
            assert min(rows[0])>=0
            assert [sum(map(abs,row)) for row in rows][2]<=F(4,r*r)
            for n in [24,48,72]:
                h=F(1,n)
                m=n//2
                x=h*(m+t)
                K=[(m+i)*(n-m-i) for i in ix]
                def calc(v):
                    return [sum(w*u for w,u in zip(row,v))*h**(2-d)
                            for d,row in enumerate(rows)]
                assert calc(K)==[x*(1-x)-h*h*F(3*r*r+1,12),1-2*x,-2]
                if r==1:
                    J=[a*F(n+2*(m+i),4*n) for a,i in zip(K,ix)]
                    assert calc(J)==[(x+x*x-2*x**3)/4+h*h*(1-6*x)/12,
                                     (1+2*x-6*x*x)/4-h*h/2,F(1,2)-3*x]
                    if not k:
                        K[ix.index(0)]-=1
                        assert calc(K)[1:]==[0,0]
                count+=1
        phase=F((r+1)%2,2)
        assert sum(abs(weight(phase-i,r,2)) for i in range(-2*r,2*r+2))==F(4,r*r)
    print(count,'rational scans with derivative orders 0..2 and sharp error extremizers')
    for n in range(2,151):
        vals=[m*(n-m) for m in range(n+1)]
        assert len(set(zip(vals,[2*m>n for m in range(n+1)])))==n+1
        assert len(set(zip(vals,vals[1:]+[0])))==n+1
    for s in [4,8,16,32]:
        n=16
        k=lambda i:i*(n-i)
        # Cubic aperture from integer offset triples. Half-bin ties round up.
        for u in (5,8,11):
            raw=sum(k(u+(2*(i+j+l)+3-2*s)//(2*s)) for i,j,l in product(range(s),repeat=3))
            assert abs(F(raw,n*n*s**3)-F(3*k(u)-1,3*n*n))<=F(3,2*s)
    for a in product(range(4),repeat=4):
        if not sum(a):continue
        for p in product((1,2),repeat=4):
            chain=all(a[i]*p[i+1]==p[i]*a[i+1] for i in range(3))
            assert chain==(len({F(x,y) for x,y in zip(a,p)})==1)
    print('12 finite triple scans, 4080 connected dwell tests')
    # Exact attenuation and fixed resource illustrations, separate temporal charge
    a=F(9999,10000)**447
    assert F(995,1000)*a>F(95,100) and a/8>F(119,1000)
    print('149 cyclic repairs. Retention lower bound',format(float(a),'.12f'))
    # Floating sanity checks only. Independent state and fixed Hamiltonian.
    def S(p):return -sum(x*log(x) for x in (p,1-p) if x)
    for beta in (0,1,2*pi):
        p=1/(1+exp(-beta))
        eps=1e-7
        assert abs((S(p-eps)-S(p+eps))/(2*eps)-beta)<1e-6
        q=p-eps
        D=q*log(q/p)+(1-q)*log((1-q)/(1-p))
        assert abs(S(q)-S(p)-beta*eps+D)<1e-12
    assert S(1e-9)/1e-9>S(1e-4)/1e-4>10
    assert abs(sin(pi*1.5)/(1.5*pi))>0.2
    print('Floating checks only: three state slopes, relative entropy, leakage and detuning')
if __name__=='__main__':
    assert __debug__
    audit()
