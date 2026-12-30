"""Independent rational reconstruction of the entire six-vertex obstruction.
No numerical root queries or symbolic algebra packages."""
import csv,json
from math import comb
from itertools import permutations,combinations
from fractions import Fraction as F
if not __debug__: raise SystemExit('enable assertions')
def val(c,x):
    n=0
    for a in reversed(c):n=n*x+a
    return n
def variations(c,lo,hi):
    # Coefficients of p((lo+hi*s)/(1+s))*(1+s)^degree.
    d=len(c)-1
    a,b,m=lo.numerator*hi.denominator,hi.numerator*lo.denominator,lo.denominator*hi.denominator
    u=[0]*(d+1)
    for j,t in enumerate(c):
        if t:
            for k in range(j+1):
                h=t*comb(j,k)*a**(j-k)*b**k*m**(d-j)
                for z in range(d-j+1):
                    u[z+k]+=h*comb(d-j,z)
    sig=[1 if t>0 else -1 for t in u if t]
    assert sig
    return sum(v!=w for v,w in zip(sig,sig[1:]))
def no_roots(c,lo,hi,k=0):
    if not variations(c,lo,hi):return
    assert k<30
    mid=(lo+hi)/2
    assert val(c,mid)!=0
    no_roots(c,lo,mid,k+1);no_roots(c,mid,hi,k+1)
def matmult(X,Y):
    ys=list(zip(*Y))
    return [[sum(a*b for a,b in zip(row,col)) for col in ys] for row in X]
def elementary(n,E,t):
    a=[[1+5*t if i==j else -(1+t) if (min(i,j),max(i,j)) in E else t*(1+5*t)
        for i in range(n)] for j in range(n)]
    power=a; e=[1];tr=[]
    for k in range(1,n+1):
        tr.append(sum(power[i][i] for i in range(n)))
        v=sum((1 if (k-i)%2 else -1)*z*tr[k-i-1] for i,z in enumerate(e))
        assert v%k==0
        e.append(v//k)
        power=matmult(power,a)
    return e
def edges(z):return [tuple(map(int,t)) for t in z.split()]
def code(i,j): return 1<<(max(i,j)*(max(i,j)-1)//2+min(i,j))
records=json.load(open('graphs.json'));seen=set();ok={}
for r in records:
    es=edges(r['edges'])
    assert len(set(es))==len(es) and all(0<=i<j<6 for i,j in es)
    labels={sum(code(p[i],p[j]) for i,j in es) for p in permutations(range(6))}
    assert not labels&seen;seen.update(labels)
    m=r['coefficients']
    assert len(m)==7 and all(len(row)-1<=2*k for k,row in enumerate(m))
    for t in range(-6,7):
        assert elementary(6,es,t)==[val(c,t) for c in m]
    last=F(0)
    for root,sign in r['roots']:
        lo=F(root,10**6);hi=F(root+1,10**6)
        assert last<lo<hi<F(1,5)
        no_roots(m[6],last,lo)
        assert variations(m[6],lo,hi)==1 and val(m[6],lo)*val(m[6],hi)<0
        for v,j in zip(m[1:6],sign):
            assert variations(v,lo,hi)==0 and val(v,lo)*val(v,hi)>0
            assert j==('+' if val(v,lo)>0 else '-')
        assert len(sign)==5
        if sign=='+++++':
            assert root not in ok
            ok[root]=r['edges']
        last=hi
    no_roots(m[6],last,F(1,5))
triangles=[code(i,j)+code(j,k)+code(i,k) for i,j,k in combinations(range(6),3)]
assert seen=={b for b in range(2**15) if not any(b&t==t for t in triangles)}
print('PASS all 32768 labeled graphs,',len(seen),'triangle-free,',len(records),'orbits')
print('PASS Newton trace interpolation, Descartes exclusion and isolation,',len(ok),'feasible roots')
# upper and lower witnesses for exceptional roots, by direct count tables
target=lambda l:( (1-5*l*l)/(10*(1-l)*(1+3*l)),(1+5*l)**3/(10*(1+3*l)*(1+2*l+5*l*l)))
rows=list(csv.DictReader(open('phase.csv')))
assert len(rows)==len(ok)
for r,(root,label) in zip(rows,sorted(ok.items())):
    Lo,Hi=map(F,[r['l_low'],r['l_high']])
    assert Lo==F(root,10**6) and Hi==Lo+F(1,10**6) and label==r['edges']
    E=edges(label)
    assert len(E)!=5 or any(sum(i in edge for edge in E)>2 for i in range(6))
    N=int(r['max_batch'])
    assert N in (7,8)
    def values(n):
        return [sum((1+(i in S))*(1+(j in S)) for i,j in E) for S in combinations(range(6),n-6)]
    low,high=min(values(N)),max(values(N))
    assert (low,high)==(int(r['min_k']),int(r['max_k']))
    for h in (Lo,Hi):
        x,y=target(h)
        assert N-6<=x*comb(N,2)<=N-5
        f=N-5-x*comb(N,2)
        k=0 if N==8 else (10 if h>F(4,25) else 5)
        assert f*low<target(Lo)[1]*comb(N,2)<=target(Hi)[1]*comb(N,2)<f*high+(1-f)*k
        if x*comb(N+1,2)>=N-5:
            assert N==7 and 28*target(Hi)[1]<(3-28*x)*min(values(8))
print('PASS exceptional intervals and both count envelopes')
# Robust clique errors in the anchored projection
d=F(1,500);v=F(11,15);l=F(1,10)
assert 3+6*(-v+d)<0
norm2=2+4*v*v+2*(l+d)+8*v*(d-v)
import itertools
for P in itertools.product([-v,l], repeat=3):
    lo=abs(P[0]+P[2]+2*v*P[1])-(2+2*v)*d
    assert lo>0 and lo**2>norm2
assert 6*(d+d*d+F(3,2)*3*d)<1-v-2*l
print('PASS projection tolerance 1/500, all 8 path extensions and matched gap')
rows=list(csv.DictReader(open('batches.csv')))
assert len(rows)==99
for n,r in enumerate(rows,2):
    blocks=[sum(i%5==t for i in range(n)) for t in range(5)]
    h=F(sum(comb(k,2) for k in blocks),comb(n,2))
    assert int(r['N'])==n and h==F(r['xN']) and 1-h==F(r['legal_cap'])
    assert max(F(0),h-F(19,234))==F(r['TV'])
    if n>=7:
        p=F(1,5) if n<=8 else (1-h)/5
        assert (1-h)/5<=p<=F(blocks[0]*blocks[1]+blocks[2]*blocks[3],comb(n,2))
        assert p<=F(27,130) and 1-p-h<=F(32,45)
print('PASS all finite TV rows independently recovered')
