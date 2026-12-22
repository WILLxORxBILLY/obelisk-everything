"""Reproduce the delayed probe examples with integer arithmetic. Python 3.9+."""
from itertools import product, combinations
from collections import Counter
from fractions import Fraction as F
import json
from pathlib import Path

# Bit 2j is X, bit 2j+1 is Z. P_v = i^(x.z) X^x Z^z.
def zx(a,b):
    return bin((a>>1) & b & 0x55555555).count("1")
def B(a,b):
    return (zx(a,b)+zx(b,a))%2
def phase(a,b):
    return (zx(a,a)+zx(b,b)+2*zx(a,b)-zx(a^b,a^b))%4
def pulse(a,x):
    return x^a if B(a,x) else x
def span(vs):
    S = {0}
    for v in vs:
        if v not in S:
            S |= {v^w for w in S}
    return S
def layers(x,M):
    R, D = {x}, {x}
    while True:
        S = span(D)
        assert S == span(R)
        yield R,D,S
        R1 = R | {pulse(a,v) for a in M for v in R}
        D1 = D | {a for a in M if any(B(a,v) for v in D)}
        if R1==R and D1==D:
            break
        R,D = R1,D1

def path(q):
    L = len(q)
    assert all(B(u,v)==(abs(i-j)==1) for i,u in enumerate(q) for j,v in enumerate(q))
    g = [0]
    for v in q:
        g.append(g[-1]^v)
    assert all(B(u,v) for u,v in combinations(g[1:],2))
    data = dict(q=q,prefix=g[1:])
    for on in [False,True]:
        M = q if on else q[1:]
        rows = []
        for k,(R,D,S) in enumerate(layers(q[0],M)):
            T = {g[a]^g[b] for a,b in combinations(range(L+1),2)
                 if (on or a==0) and a+b<=k+1}
            assert R==T and D==set(q[:k+1])
            radical = {v for v in S if all(not B(v,w) for w in D)}
            s = min(k+1,L-1)
            r,z = divmod(s,2)
            assert len(S)==2**s and len(radical)==2**z
            rows.append(dict(k=k,labels=sorted(R),count=len(R),r=r,z=z,
                             flags=2**z,dimension_per_flag=2**r,total=2**(z+r)))
        assert len(rows)==(2*L-1 if on else L)
        assert rows[-1]['count']==(L*(L+1)//2 if on else L)
        data['enabled' if on else 'disabled']=rows
        print('axes',q,'first pulse',on,'reachable',[u['count'] for u in rows])
    return data

# Independent 4 x 4 determinant. Map Gaussian integers to Z/(2^20+1)
# by i -> 1024. At x = 0 and 1 the determinant is real integral and its
# absolute value is <= 16^4 by the triangle inequality for the operator norm.
MOD = 1024**2+1
single = [(1,0,0,1),(0,1,1,0),(1,0,0,-1),(0,-1024,1024,0)]
def tensor(v,j,k):
    return single[v%4][2*(j%2)+k%2]*single[v//4][2*(j//2)+k//2]
coords=[[(v,tensor(v,j,k)) for v in range(1,16) if tensor(v,j,k)]
        for j in range(4) for k in range(4)]
def determinant(A,x):
    a,b,c,d,e,f,g,h,i,j,k,l,m,n,o,p = A
    a-=x
    f-=x
    k-=x
    p-=x
    residue=((a*f-b*e)*(k*p-l*o)-(a*g-c*e)*(j*p-l*n)+(a*h-d*e)*(j*o-k*n)
             +(b*g-c*f)*(i*p-l*m)-(b*h-d*f)*(i*o-k*m)+(c*h-d*g)*(i*n-j*m))%MOD
    return residue if residue<MOD//2 else residue-MOD

def isolate(a,b):
    # A quartic has at most four roots with multiplicity. Four proven
    # occurrences by sign change or exact substitution therefore suffice.
    def p(x): return x**4-30*x**2+a*x+b
    def dp(x): return 4*x**3-60*x+a
    N=10**12
    def fmt(x):
        sign="-" if x<0 else ""
        return f"{sign}{abs(x)//N}.{abs(x)%N:012d}"
    intervals=[]
    for j in range(-70,71):
        l,r=F(j,10),F(j+1,10)
        if p(l)==0:
            intervals.extend([(l,l)]*(1+(dp(l)==0)))
        elif p(l)*p(r)<0:
            left,right=j*(N//10),(j+1)*(N//10)
            while right-left>1:
                m=(left+right)//2
                if p(F(m,N))*p(l)>0: left=m
                else: right=m
            lo,hi=F(left,N),F(right,N)
            assert p(lo)*p(hi)<=0
            intervals.append((lo,hi))
    assert len(intervals)==4
    for (lo,hi),(l,r) in zip(intervals,intervals[1:]):
        assert hi<l or lo==hi==l==r and p(l)==dp(l)==0
    return ' '.join(fmt(int(l*N)) if l==r else '['+fmt(int(l*N))+','+fmt(int(r*N))+']'
                    for l,r in intervals)

def audit():
    labels = range(1,16)
    # Nonidentity coefficients of A² from the commuting unordered pairs.
    pairs = [(u,v,u^v,2 if phase(u,v)==0 else -2)
             for u,v in combinations(labels,2) if not B(u,v)]
    assert len(pairs)==45
    hist=Counter()
    for choices in product((1,-1),repeat=15):
        e=(0,)+choices
        c=[0]*16
        for u,v,w,t in pairs:
            c[w]+=t*e[u]*e[v]
        t3=4*sum(c[u]*e[u] for u in labels)
        assert t3%3==0
        a,b=-t3//3,225-sum(v*v for v in c)
        assert a>=-72 and b>=-27
        if sum(e)==15:
            assert (a,b)==(-72,-27)
        matrix=[sum(e[v]*value for v,value in entry) for entry in coords]
        assert determinant(matrix,0)==b and determinant(matrix,1)==a+b-29
        hist[a,b]+=1
    assert len(hist)==12 and sum(hist.values())==32768 and hist[-72,-27]==640
    print('Signed matrices 32768, direct determinant checks 65536')
    print('a b count all four roots, exact terminating decimal enclosures')
    for (a,b),count in sorted(hist.items()):
        print(a,b,count,isolate(a,b))
    assert all(sum((-1)**(B(a,u)+B(a,v)) for a in range(16))==16*(u==v)
               for u in range(16) for v in range(16))
    print('Pauli twirl orthogonality passed')

if __name__=='__main__':
    if not __debug__: raise SystemExit('Use python without -O')
    q=[2,1,6,8,4]
    total=0
    for mask in range(32):
        for probe in range(1,16):
            M=[v for j,v in enumerate(q) if (mask>>j)&1]
            total+=len(list(layers(probe,M)))
    print('480 probe/menu combinations, horizon checks',total)
    paths=[path(q),path([2,1,10,4,40,16,160,64,128])]
    audit()
    Path(__file__).with_name('paths.json').write_text(json.dumps(paths,indent=2)+'\n')
