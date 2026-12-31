"""Exact checks first. The window and small frame tests use floating point."""
from math import comb, perm, factorial as fact, prod
from itertools import permutations, combinations, product
from collections import defaultdict
import numpy as np
import mpmath as mp
assert __debug__
for n in range(2,61):
    q=[1,0]
    for j in range(1,n):
        q.append(2*j*q[-1]+j*(n-j+1)*q[-2])
    for j in range(n+1):
        assert q[j]==sum(comb(j,k)*(-1)**k*n**(j-k)*perm(n-j+k,k) for k in range(j+1))
        if n>4: continue
        # Integer-scaled expansion of sigma_j((nP)X(nP)).
        A=defaultdict(int)
        def P(i,x):return n*(i==x)-1
        for rows in combinations(range(n),j):
            for cols in permutations(range(n),j):
                a={():1}
                for i,k in zip(rows,cols):
                    b=defaultdict(int)
                    for v,c in a.items():
                        for x,y in product(range(n),repeat=2):
                            b[tuple(sorted(v+(x*n+y,)))]+=c*P(i,x)*P(k,y)
                    a=b
                for v,c in a.items():A[v]+=c
        norm=sum(c*c*prod(fact(v.count(i))for i in set(v))for v,c in A.items())
        assert norm==fact(j)*(n**j*comb(n,j)*q[j])**2
print('Integer recurrence through 60, Wick norms all degrees through 4')
for k in range(3):
    x=[[4]*4 for _ in range(4)]
    x[1][2:]=[2-k+4,k+4]
    x[2][2:]=x[1][2:][::-1]
    assert sum(prod(x[i][p[i]] for i in range(4))for p in permutations(range(4)))==[7808,7744,7808][k]
# Test the transposition filter on a row orbit with distinct labels, j=4
orbit=list(permutations(range(4)))
D=6*np.eye(24,dtype=np.int64)
for i,v in enumerate(orbit):
    for a,b in combinations(range(4),2):
        w=list(v);w[a],w[b]=w[b],w[a]
        D[orbit.index(tuple(w)),i]-=1
T=np.eye(24,dtype=np.int64)
for e in (4,6,8,12):T=e*T-D@T
assert (T*24==4*6*8*12).all()
print('Three four-bin permanents and exact 24 by 24 spectral filter')
# Compression to degrees 0..14, exact moment formulas in floating point
for x in np.linspace(0,.95,40):
    h=.0001
    y=(1+x*x+h+np.sqrt((1+x*x+h)**2-4*x*x))/2
    d=y-x*x
    def c(i):return (i==0)/y-h*(-x)**i*((i+1)/d+x*x/d**2)
    A=np.zeros((15,15))
    for a,b in product(range(15),repeat=2):
        k=min(a,b)
        A[a,b]=(y**k*c(abs(a-b))+(4*h/3)*sum(comb(a,l)*comb(b,l)*(-x)**(a+b-2*l)*.75**l*fact(l)for l in range(k+1)))/(fact(a)*fact(b))**.5
    v=np.array([x,1]+[0]*13)
    assert np.linalg.norm(A@v-v)<1.e-12 and np.linalg.eigvalsh(A)[-1]<1+1.e-12
print('40 numerical one-mode compressions')
mp.mp.dps=50
log=mp.log
def g(s):return (1-s*s)*(1+s)/(2-s*s)
def f(s,c):
    u=s*s
    return s-u/2+u*log(c)-(1-u)*log((1-u)*(1+s))+(2-u)*log(2-u)-2*log(2)
s=mp.findroot(lambda s:f(s,1/g(s)),.6)
u=s*s;c=1/g(s)
D=-mp.diff(g,s)/(2*s*g(s))
B=(2-u)/(4*(1+s)*(1-u)*mp.sqrt(2*u*D))
L=1/mp.sqrt(1-(c/2)**4)
print('c, u, curvature, L, B',*[mp.nstr(t,18) for t in (c,u,D,L,B)])
for n in (256,1024,4096,16384):
    w=[mp.mpf(1),mp.mpf(0)]
    b0,b1=mp.mpf(1),mp.mpf(0)
    scale=c*mp.sqrt(n)/2
    for j in range(1,n):
        b0,b1=b1,(2*j*b1+j*(n-j+1)*b0/n)/n
        scale*=c*mp.sqrt(n)*(n-j)/((2*n-j)*mp.sqrt(j+1))
        w.append((scale*b1)**2)
    print(n,'low, high, cosine')
    for t in (-3,0,3):
        r=mp.exp(mp.mpf(2*t)/n)
        z=mp.mpf(1);a=mp.mpf(0);b=mp.mpf(0)
        for j,v in enumerate(w):
            if j*10<3*n:a+=v*z
            else:b+=v*z
            z*=r
        print(t,*[mp.nstr(v,12)for v in (a,b,1/mp.sqrt(a+b))])
        if n>=4096:
            assert abs(a/L-1)<.03 and abs(b/(B*mp.exp(2*u*t))-1)<.1
