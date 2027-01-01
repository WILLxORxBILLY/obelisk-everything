"""Separate exact recurrence in ambient monomials. No Jacobi transformation used."""
from itertools import combinations_with_replacement as words, combinations, product
from collections import defaultdict
from math import comb
from fractions import Fraction as Q
import csv, json, hashlib
from pathlib import Path
import sympy as sp
assert __debug__

def rank(A):
    # Fraction-free symmetric elimination with vanishing-pivot row test
    n=len(A); d=1; r=0
    for i,v in enumerate(A):
        p=v[i]
        if p==0:
            assert not any(v[i:])
            continue
        assert p>0
        for j in range(i+1,n):
            row=A[j]
            for k in range(j,n):
                row[k],rem=divmod(p*row[k]-v[j]*v[k],d)
                assert rem==0
        r+=1;d=p
    return r

def sample(lam,w,r,N):
    d=len(w)
    sat=sum(i*i for i in w)==(2+lam)*r*r
    hard=sum(abs(i)==r for i in w)
    bits=[1<<(4*i) for i in range(d)]
    mask=sum(bits); shift=4*d
    h={0:1};g={}
    ns=[];count=0
    for n in range(1,N+1):
        t=defaultdict(int)
        for b in bits:
            add=(b<<shift)+b
            for u,v in h.items():t[u+add]+=(2*n-2+lam)*r*v
        for i,j in product(range(d),repeat=2):
            if w[i]*w[j]:
                a=(n-1)*(n-2+lam)*w[i]*w[j]
                add=2*((bits[i]<<shift)+bits[j])
                for u,v in g.items():t[u+add]-=a*v
        g,h=h,dict(t)
        # Eliminate each parity block
        blocks=defaultdict(list)
        for z in words(bits,n):blocks[sum(z)&mask].append(sum(z))
        assert all((k&mask)==((k>>shift)&mask) for k in h)
        assert all(h[(i<<shift)+j]==h[(j<<shift)+i] for k in h for i,j in [divmod(k,1<<shift)])
        rr=sum(rank([[h.get((i<<shift)+j,0) for j in ids] for i in ids]) for ids in blocks.values())
        count+=len(blocks)
        null=comb(n+d-1,n)-rr
        expected=0 if not sat or n==1 else (1 if n==2 else comb(n+hard-3,n-2))
        assert null==expected
        ns.append(null)
    print('twice lambda',lam,'spectrum',w,'/',r,'blocks',count,'nullities',ns)
sample(2,[5,5,-5,4,-3],5,9)
sample(2,[4,-4,4,4,4,4,2],5,7)
sample(1,[1,1,-1,0,0],1,8)
sample(3,[3,3,3,2,-1],3,8)
# Norm obstruction with strictly subcritical squared norm
s=[Q(1),Q(2)]
while s[-1]>=0:
    s.append(2*s[-1]-Q(121,100)*s[-2])
print('11/10 negative on a single axis at degree',len(s)-1)
# Dimension obstruction with a positive measure
assert 4*5-5*5<0

G=Path('../../frontier24/rank/grams.json').read_bytes()
assert hashlib.sha256(G).hexdigest()=='a69ea91c77e7bc5bc94567efe310fad379cec0d35d6655902a375424217e6d16'
R=sp.sqrt(2); x=1/R
z=sp.Matrix([1,2*x-1,(2*x-1)**2,(2*x-1)**3,1-x*x,(2*x-1)*(1-x*x)])
G=[(z.T*sp.Matrix(g)*z)[0].expand()/10**7 for g in json.loads(G)]
c0=G[2]/3+G[4]*11/5
c1=G[3]+G[5]*13/3
# Re-enclose the exact costs at 26 places via integer squaring.
r=Q(141421356237309504880168872,10**26)
assert r*r<2<(r+Q(1,10**26))**2
def enc(c):
    b=Q(str(c.coeff(R)))
    a=Q(str(c.subs(R,0)))
    return min(a+b*r,a+b*(r+Q(1,10**26))),max(a+b*r,a+b*(r+Q(1,10**26)))
vals=[enc(c0+c1*sp.Rational(j,20)**2) for j in range(21)]
vs=[0,1,2,7,11,15]
ed=[i^j for i,j in combinations(vs,2)]
def anti(a,b):
    return (((a&5)&(b>>1))^((b&5)&(a>>1))).bit_count()%2
seen=set();tables={}
for row in csv.DictReader(open('bias.csv')):
    d,b,tail,l,h,b3,b5,L,H,p,q,c,ok=map(Q,row.values())
    assert (d,b) not in seen
    seen.add((d,b))
    prob=[(Q(9999,10000)-d)/3]*3+[d/2]*2+[Q(1,100000)]*10
    m=sum(prob[:3]);w=sum(a*a for a in prob[3:])
    assert tail==sum(prob[4:]) and b3==b5==b
    assert 0<l-m*m-w<h-m*m-w
    assert (l-m*m-w)**2<4*m*m*w<(h-m*m-w)**2
    for j,L0,H0 in [(int(b*20),L,H),(20,p,q)]:
        a,t=vals[j]
        assert L0<Q(243,250)-4*(1-l)*t<Q(243,250)-4*(1-h)*a<H0
    assert L<=H<c and ok==(L>Q(47,50))
    if d not in tables:
        tables[d]=[sum(prob[i]*prob[j] for i,j in product(range(15),repeat=2) if (2 if i==j else anti(ed[i],ed[j]))==k) for k in range(3)]
    x,y,z=tables[d]
    assert 50*c==243*x+7*y+(207+200*b*b)*z
assert seen==set(product([Q(k,1000) for k in range(1,91)],[Q(k,20) for k in range(21)]))
print('all prices, coefficient bounds, coverage and intervals independently checked')
