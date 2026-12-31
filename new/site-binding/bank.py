"""Independent chart arithmetic, calibration and detector embedded in Blueprint 13."""
from core import *
from source import consumer as bp
from functools import reduce
sites=range(1,64)
R=(9,36,66,144)
def partner(x):return ((x&85)<<1)|((x&170)>>1)
def b(x,y):return (partner(x)&y).bit_count()&1
def q(x):return ((x&85&(x>>1)).bit_count()^(x>>6))&1
def tag(i):return i|((1^q(i))<<6)
def signature(x):return sum(b(chart[r],x)<<k for k,r in enumerate(R))
def mul(a,b):
    r=0
    while b:
        if b&1:r^=a
        b>>=1
        a=(a<<1)^(67 if a&32 else 0)
    return r
def encode(i,y):return y|(mul(i,y)<<4)
def T(a,x):return x^(b(a,x)*a)
def gf8(a,b):
    r=0
    while b:
        if b&1:r^=a
        b>>=1
        a=(a<<1)^(11 if a&4 else 0)
    return r
def locator(i,y):
    # Compress along the missing signature of the known odd target.
    z=signature(tag(i));p=z.bit_length()-1
    u=y^(z if y>>p&1 else 0)
    t=(u&((1<<p)-1))|((u>>(p+1))<<p)
    return t|(gf8(i&7,t)<<3)|(gf8(i>>3,t)<<6)
def verify():
    assert rank(R)==4 and set(table(R)).isdisjoint(S)
    assert len(set(chart))==256 and chart[30]==128 and chart[97]==tag(16)
    assert {chart[s] for s in S if chart[s]<128}=={tag(i) for i in range(64)}
    assert sum2(tag(i) for i in range(1,8))==64 and rank([tag(i) for i in sites])==7
    for x in range(256):
        assert Q[x]==q(chart[x])
        for a in range(256):
            assert polar(A,a,x)==b(chart[a],chart[x])
            assert chart[turn(A,a,x)]==T(chart[a],chart[x])
    assert len({x^y for x in S for y in S})==256
    assert Counter(signature(chart[x]) for x in S)==Counter({i:8 for i in range(1,16)})
    odd=[chart[x] for x in S]
    for v in odd:
        assert Counter(signature(a) for a in odd if b(a,v))==Counter({i:4 for i in range(1,16) if i!=signature(v)})
    # Six q=1 rows spanning the perp of the first two singular kernel generators.
    rows=[]
    for x in sorted(S):
        if all(not polar(A,x,k) for k in R[:2]) and rank(rows+[x])>len(rows):rows.append(x)
    assert len(rows)==6 and all(any(polar(A,x,r) for r in rows) for x in S)
    assert all({mul(i,j) for j in sites}==set(sites) for i in sites)
    words=[encode(i,y) for i in sites for y in range(1,16)]
    assert len(set(words+[0]))==946
    assert encode(1,1)^encode(2,2)==encode(3,3)
    found=set()
    for i in sites:
        v=signature(tag(i))
        Z={locator(i,y) for y in range(1,16) if y!=v}
        assert len(Z)==7 and not found.intersection(Z) and 0 not in Z
        assert all(locator(i,y^z)==locator(i,y)^locator(i,z) for y in range(16) for z in range(16))
        found.update(Z)
    assert len(found)==441
    print('Location only from fourteen possible hits: 441 nonzero words, 9 linear bits.')
    pulses=[signature(i) for i in axes(6)]
    assert pulses==[3,7,5,14,9,13]
    # Count all superpositions of calibrated single BP13 pulses of weight two and three.
    one={encode(i,signature(bp.axis(i))) for i in sites}
    bad=Counter()
    for k in [2,3]:
        for combo in combinations(sorted(one),k):
            w=sum2(combo)
            bad[(k,'silent' if not w else 'single' if w in one else 'other')]+=1
    print('Isometry 256 charges, 65536 pairings and turns. Detector',R,'odd-only rows',rows)
    print('BP13 axis outputs',pulses,'GF64 division table checked. 946 sparse states, 883 with odd targets.')
    print('BP13 simultaneous calibrated faults',sorted(bad.items()))
    return rows
if __name__=='__main__':verify()
