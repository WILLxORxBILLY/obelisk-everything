"""Independent weighted check of both fixed frames. Every count is an exact integer."""
import csv,json
from pathlib import Path
from collections import defaultdict,Counter
from itertools import combinations,permutations,product
from fractions import Fraction as Q
from functools import reduce
from operator import xor
import sys
if not __debug__:raise RuntimeError('Run with assertions enabled.')
peer=Path('../peer')
def rows(f):
    with (peer/f).open() as a:return list(csv.DictReader(a))
def dot(a,b):return (a&b).bit_count()&1
def add(v):return reduce(xor,v,0)
def read(q,x):return sum(dot(a,x)<<i for i,a in enumerate(q))
def apply(q,x):return add(a for i,a in enumerate(q) if x>>i&1)
B=[36,20,11,4,2,1,128,64,512,256]
D=[32,16,8,52,10,9]
F=[3,4,8,48]
R=[8,13,10,11]
J=[2,1,8,4]
standard=[140,538,553,708,884]
def beta(x,y):return dot(apply(B,x),y)
def turn(a,x):return x^a*beta(a,x)
def walk(w,x):
    for a in w:x=turn(a,x)
    return x
def tx(x):return (x&63)|(read(R,x>>6)<<6)
adapted=list(map(tx,standard))
A=range(64)
def tap(bits,i):
    return sum(bits[(i+d)%512]<<j for j,d in enumerate([0,4,2,8,6,10,1,3]))
def load():
    trace=list(map(int,json.loads((peer/'words.json').read_text())['trace']))
    assert len(trace)==512
    octets=[tap(trace,i)for i in range(512)]
    phase=[z&63 for z in octets]
    atlas=rows('partition1.csv')
    words=rows('packet.csv')
    assert len(words)==len(atlas)==4382
    # Start from the original signed addresses, independently read the chronogram.
    book={(int(x['name']),int(x['rank'])):(int(x['sign']),int(x['count']))for x in atlas}
    assert len(book)==len(atlas)
    written=set();leaves=set();active=Counter()
    for row in words:
        def v(k):return int(row[k])
        key=v('name'),v('raw_rank')
        assert key not in written and book[key]==(v('original'),v('weight'))
        written.add(key)
        j,k=key
        if j<286:
            assert not row['phase'] and k==0 and not row['X6'] and v('weight')==512
            assert v('original')==v('four_slide')==1-2*int(j>=269)
            continue
        p=v('leaves');i=v('phase')
        assert 0<=p<4096 and p not in leaves
        leaves.add(p)
        assert ((p^(p>>3)^(p>>6))&7)==j-286
        assert k==(p.bit_count()&1)+2*(p&63)+128*(p>>10)
        assert k==sum(trace[(i+a)%512]<<a for a in range(9))
        x=phase[i]
        assert v('weight')==1 and v('original')==1-2*trace[i] and v('four_slide')==1-2*dot(51,x)
        assert (x,octets[i],read(F,x),dot(15,x),dot(60,x))==tuple(v(q) for q in ('X6','X8','Fx','Dwire_c','lift_c'))
        active[x]+=1
    assert len(leaves)==4096 and sum(m for s,m in book.values())==150528
    assert active==Counter({x:8*phase.count(x) for x in A})
    return phase,[phase.count(x) for x in A]
def packet(C):
    n=sum(sum(a) for a in C.values());assert n==512
    return 1-sum(Q((a-b)**2,(a+b)*n)for a,b in C.values())
def cells(profile,N):
    groups=defaultdict(lambda:[0,0])
    for x,r in enumerate(profile):
        groups[r][dot(x,51)]+=N[x]
    return groups
def brief(profile,N):
    g=cells(profile,N);area=packet(g)
    return dict(cells=[[k,*g[k]] for k in sorted(g)],activeU=str(area),packetU=str(Q(4,147)*area),maxX=max(Counter(profile).values()))
def visible(x,z,fault,rows):
    delivered=z&~(fault<<6)
    ok=walk(rows[::-1],delivered)==x
    assert ok==((z>>6)&fault==0)
    return [x,z>>6,dot(x,1)*ok,dot(x,40)*ok,int(ok)]
def echoes():
    E=[1<<i for i in range(6)]
    for frame in (E,[14,13,11,7,16,32]):
        def echo(i,j,rows):
            x,y=walk(rows,i),walk(rows,j)
            value=turn(i,j)
            mid=[]
            for a in frame:
                t=turn(a,y)
                m=turn(x,t);end=turn(a,m)
                mid.append(beta(x,t))
                assert walk([a,x,a],end)==y
                value^=m^end
            assert value==add(v for v in frame if dot(v,i)&dot(v,j))
            return value,mid
        for word in (standard,adapted):
            for x in A:
                v,hit=echo(x,63,word)
                assert v==x and echo(x,v,word)[0]==v
                for k,a in enumerate(frame):
                    assert (hit[k]^beta(apply(D,x),turn(a,apply(D,63))))==dot(x,51)
                assert all(beta(walk(word,r),v)==dot(r,x) for r in A)
            assert dot(4,echo(1,2,word)[0])==(frame!=E)
def span(a):
    s={0}
    for x in a:s|={v^x for v in s}
    return frozenset(s)
def orientations():
    def pair(a,b):return dot(read(J,a),b)
    return [w for w in permutations(range(1,16),4) if all(pair(w[i],w[j])==int(i^1==j) for i,j in combinations(range(4),2))]
def orientation_price(N):
    # Evaluate correct answer and refusal support over the actual signed measure.
    W=[sum((1-2*dot(x,m^51))*N[x]for x in A) for m in A]
    assert {i for i,a in enumerate(W)if a}=={51}|set(range(2,31,2))
    G=orientations();assert tuple(R) in G and len(G)==720
    # All 2,825 linear public records. A crossing requires every mask safe.
    allrows={frozenset({0})}
    for x in range(1,64):
        allrows|={u|frozenset(v^x for v in u) for u in allrows}
    assert len(allrows)==2825
    fair=[p for p in allrows if all(not W[x] for x in p)]
    assert Counter(map(len,fair))=={1:1,2:47,4:240}
    assert all(packet(cells([read(sorted(p),x) for x in A],N))==1 for p in fair)
    tag=span(F)
    # For a loss of one coordinate q, compare sign mass in each
    # pre-existing cell at its return. The other side is complementary.
    cases={}
    for n in range(3):
        public=[p for p in fair if len(p)==2**n and len(p&tag)==1]
        valid=Counter()
        for p in public:
            valid[tuple(sorted(p))]=sum(all(not W[u^apply(F,j)] for u in p for j in a)for a in G)
        cases[n]=dict(eligible=len(valid),robust=sum(valid.values()),multiplicities=sorted(Counter(valid.values()).items()))
    assert [cases[i]['robust']for i in range(3)]==[224,1152,0]
    # Pair erasures cannot all be fair even with zero prior.
    assert all(any(W[apply(F,a)] or W[apply(F,b)] or W[apply(F,a^b)]for a,b in combinations(g,2)) for g in G)
    assert any(W[j] for j in F)
    return dict(signed=W,orientations=cases)
def robust(N):
    assert all(tx(walk(standard,x))==walk(adapted,x) for x in A)
    assert all(walk(adapted[::-1],walk(adapted,x))==x for x in range(1024))
    def measure(x,j,ops):
        tag=walk(ops,x)>>6
        ok=walk(ops[::-1],walk(ops,x)&~((1<<j)<<6))==x
        return (int(ok),dot(1,x)*ok)
    def code(x):
        t=walk(adapted,x)>>6
        return ((t^(15*dot(1,x)))<<1)|dot(40,x)
    def decode(word,status,bit,j):
        h=bit if status else (word>>(1+j)&1)^1
        t=(word>>1)^(15*h)
        x=next(x for x in A if read(F,x)==next(y for y in range(16)if read(R,y)==t)and dot(1,x)==h and dot(40,x)==word%2)
        return x
    out=[]
    for j in range(4):
        P=[measure(x,j,adapted) for x in A]
        assert all(decode(code(x),*P[x],j)==x for x in A)
        assert all(decode(code(x),1,dot(1,x),j)==x for x in A)
        P0=[measure(x,j,standard)for x in A]
        # Mandatory public mask 1 only when accepted.
        out.append(dict(coordinate=j,mask=apply(F,R[j]),active=brief(P,N),original=brief(P0,N)))
        assert out[-1]['active']['activeU']=='1' and out[-1]['active']['maxX']==32
    assert len({x for j in range(4)for x in A if not measure(x,j,adapted)[0]})==60
    return dict(actors=adapted,transform=R,private=[code(x)for x in A],census=out)
def main():
    phase,N=load();assert min(N)==1 and max(N)==15
    echoes()
    z=[walk(standard,x)for x in A]
    assert all(z[x]==(apply(D,x)|(read(F,x)<<6))for x in A)
    rates={}
    report=dict(weights=N,phase=phase)
    for name,fault in [('clean',0),('damaged',15)]:
        rows=[visible(x,z[x],fault,standard) for x in A]
        report[name]=rows
        status=[r[-1]for r in rows]
        joint=[tuple(r[2:]) for r in rows]
        rates[name]=dict(public=brief(joint,N),zero=brief(status,N),residualX=max(Counter(tuple(r[1:]) for r in rows).values()))
        assert len(set(tuple(r[1:]) for r in rows))==(64 if fault==0 else 19)
    assert rates['clean']['public']['activeU']=='1'
    assert rates['damaged']['public']['activeU']==rates['damaged']['zero']['activeU']=='114/121'
    report.update(rates=rates,robust=robust(N),audit=orientation_price(N))
    text=json.dumps(report,sort_keys=True,separators=(',',':'))+'\n'
    path=Path('packet.json')
    if '--write' in sys.argv:path.write_text(text)
    assert text==path.read_text()
    print('4,382 weighted rows / 150,528 units. Full packet, both frames and both graphs verified.')
    print('Linear release × symplectic recoding.',report['audit']['orientations'])
    print('Joint gated bits and public status.',rates)
if __name__=='__main__':main()
