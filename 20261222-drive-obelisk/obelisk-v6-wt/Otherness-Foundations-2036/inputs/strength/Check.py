"""Replay the field, Schmidt, line, mask and numerical arithmetic checks. No third-party packages."""
from itertools import product, combinations
from math import comb, log2, sqrt
from fractions import Fraction as F
from pathlib import Path
import json
from Schedule import CASES
if not __debug__:
    raise RuntimeError("Run with assertions enabled")
here=Path(__file__).resolve().parent
# Build binary fields and check multiplication by every nonzero element.
def field(k):
    mod={1:3,2:7,3:11,4:19,5:37,6:67,7:131,8:285}[k]
    q=1<<k
    def mul(a,b):
        r=0
        while b:
            if b&1:r^=a
            a=(a<<1)^(mod if a&q//2 else 0)
            b>>=1
        return r
    for i in range(1,q):
        assert {mul(i,j) for j in range(q)}==set(range(q))
    return mul
def dot(a,b):return bin(a&b).count("1")%2
def lift(L,t):
    return __import__('functools').reduce(int.__xor__,[x for i,x in enumerate(L) if t>>i&1],0)
def test(r,s,l=2):
    w=r+s; q=1<<s; h=1<<r
    n=r+s*l
    mul=field(s)
    assert n==8
    # Normalize first nonzero coordinate to 1.
    lines=[]
    for key in product(range(q),repeat=l):
        if next((a for a in key if a),0)!=1:continue
        lines.append([sum(mul(a,z)<<(s*i) for i,a in enumerate(key)) for z in range(q)])
    N=len(lines)
    assert N*(q-1)==(1<<(n-r))-1
    assert sorted(v for L in lines for v in L[1:])==list(range(1,1<<(n-r)))
    assert h-1+F(256-h,N)==(1<<w)-1
    for L in lines:
        assert all(L[x^y]==L[x]^L[y] for x,y in product(range(q),repeat=2))
    if l==2:
        # Use least coefficient as a nonzero field functional.
        def omega(a,b):
            return (mul(a%q,b//q)^mul(b%q,a//q))&1
        for L in lines:
            assert all(omega(a,b)==0 for a,b in product(L,repeat=2))
            assert [x for x in range(q*q) if all(omega(x,y)==0 for y in L)]==sorted(L)
        # Every displacement character occurs exactly once.
        assert len({tuple(omega(x,1<<i) for i in range(2*s)) for x in range(q*q)})==q*q
        print('Pauli spread',N,'lines of',q-1,'with',h,'lifts, exact floor',F(1,N))
    if r:
        mm=field(w)
        good=[a for a in range(1,h*q) if all(mm(a,t*h)>=h for t in range(1,q))]
        assert len(good)>=h+q-2>=N
        enc=[]; reads={}
        for i,L in enumerate(lines):
            A={};B={}
            for t,x in enumerate(L):
                for z in range(h):
                    mask=z+x*h
                    left=z+t*h;right=z^mm(good[i],t*h)
                    assert reads.setdefault(mask,(left,right))==(left,right)
                    A[left]=mask;B[right]=mask
            for M in (A,B):
                assert len(M)==q*h
                assert all(M[z]==lift([M[1<<i] for i in range(w)],z) for z in M)
            enc.append((A,B))
        assert len(reads)==256
        for mask,(left,right) in reads.items():
            hits=[A[left] for A,B in enc if A[left]==B[right]]
            assert hits==[mask]*(N if mask<h else 1)
        print('Paired Walsh',r,s,l,'multipliers',good[:N],'all 256 targets verified')
    return lines
spreads=[test(r,4-r//2) for r in [0,2,4,6]]
test(5,1,3)
# Verify every rank including intermediate ranks by literal enumeration of subsets.
for m in [2,4,8,16]:
    counts=[[0]*m for _ in range(m+1)]
    for r in range(1,m+1):
        for subset in combinations(range(m),r):
            support=set(subset)
            for t in range(1,m):
                counts[r][t]+=sum((x^t) in support for x in subset)
        assert all(F(c,r*comb(m,r))==F(r-1,m-1) for c in counts[r][1:])
    print('Schmidt subset averages',m,2**m-1,'nonempty subsets')
def ceil(a):return -((-a)//1)
for b in [F(0), F(1,1000000), F(1,3), F(1,2), F(1)]:
    prices=[]
    for j in range(4,9):
        a=2**(j-4);m=2**(8-j)
        need=1+(m-1)*b
        K=min(k for k in range(1,17) if k//a>=need)
        assert K==a*(1+ceil((m-1)*b))
        prices.append(K)
    print('8 generators, independent demands 4 through 8, floor',b,'ranks',prices)
# Mixture in the Imperfect Basis Theorem. Count hits at the endpoints, interior follows by affinity.
for b in (F(0),F(1,3)):
    for t in range(1,256):
        v=t%128;c=t//128
        beta=(1-2*b)*(1-c)+b*sum((dot(v,1<<i)^c*z)==0 for i,z in product(range(7),range(2)))/7
        assert beta==(b if c else 1-2*b*bin(v).count('1')/7) and beta>=b
print('Seven imperfect demands. All 255 masks verified at both ends.')
for q in (2,4,8,16):
    for low in range(101):
        for high in range(low,101):
            targets=[F(high,100)]+q*[F(low,100)]
            S=sum(targets)
            c=max(0,(S-1)/q)
            if 0<c<1:
                weights=[(v-c)/(1-c) for v in targets]
                assert sum(weights)==1 and min(weights)>=0
                assert [c+(1-c)*p for p in weights]==targets
            assert ceil((1+(q-1)*S)/q)==ceil(1+(q-1)*c)
print('Line allocation verified for 20,604 pairs across four dimensions.')
sizes=range(257)
assert [a for a in sizes if 9*(2*a-a%2) > (a+4)**2] == [4, 6]
assert all(9*(2*a-2) <= (a+4)**2 for a in (4, 6))
assert all(3*u <= a+4 for a,u in ((4,2), (6,3)))
assert all(3*a*a-20*a+81 >= (a+3)**2 for a in range(9,257))
assert all(2*(a+8) <= 3*a+10 for a in range(6,257))
assert all((5*b+6)**2 >= 144*b for b in range(3,257))
assert 3**2*15*255 < 253**2
assert 8192*8 == 256*(253+3)
assert 253 < 255 and 765 == 3*255
print('Classical fibers. All sizes 0 through 256 checked.')
cases=[[c,g,j,lo/1000,float(top)] for c,g,top,row in CASES for j,lo in enumerate(row,2) if lo is not None]
assert len(cases)==23
from Schedule import R,excluded
lam=F(1,127)+F(1,1378); b=F(137,500)
miss=[]; num=0
for g in range(2,16):
    for a in range(1,g//2+1):
        num+=1
        T=(16*R)//g
        if not excluded(min(255,(1<<a)-1),min(255,(1<<(g-a))-1),1/lam,F(R-2,T),b):
            miss.append((a,g-a))
            assert 1-b*(1-63*lam)/2 < F(R-2,T)
assert miss==[(7,8)]
print('Paired difference exclusion for 7+8. All',num,'classical splits covered at cap 7.')
# The earlier Ladder.py array and the nesting use the same binary field.
E=json.loads((here/'Menus.json').read_text())['exp']
mm=field(8)
assert len(E)==255 and sorted(E)==list(range(1,256))
assert all(mm(2,E[i])==E[(i+1)%255] for i in range(255))
cube=[[[E[i+17*j+85*k] for k in range(3)] for j in range(5)] for i in range(17)]
def frob(x,n):
    for _ in range(n):x=mm(x,x)
    return x
def omega(a,b):
    u=mm(a,frob(b,4))^mm(frob(a,4),b)
    return u^frob(u,1)^frob(u,2)^frob(u,3)
for i,band in enumerate(cube):
    h=[0]+sum(band,[])
    assert h[1:] and len(set(h))==16
    assert all(omega(x,y)==0 and x^y in h for x,y in product(h,repeat=2))
    for j,(a,b,c) in enumerate(band):
        assert a^b==c and mm(E[85],a)==b and mm(E[85],b)==c
        assert a==E[i+17*j]
assert all(any(omega(x,1<<i)==1 for i in range(8)) for x in range(1,256))
assert sorted(sum((sum(r,[]) for r in cube),[]))==list(range(1,256))
print('Nested incidence array 17 x 5 x 3. All 85 prior triples, all 17 isotropic classes.')
Path('Data.json').write_text(json.dumps(dict(spreads=spreads,cases=cases,cube=cube),separators=(',',':'))+'\n')
