"""Check the active and flat event masks directly on the original 4,382 inputs."""
from pathlib import Path
from collections import Counter
from fractions import Fraction as Q
from itertools import product
import hashlib,csv

if not __debug__: raise RuntimeError("assertions required")
study=Path(__file__).resolve().parents[2]
samples=("Incidence",)
def load(name,digest):
    raw=(study/name).read_bytes()
    assert hashlib.sha256(raw).hexdigest()==digest
    return raw.decode().strip()
def rows():
    raw=load("signed/atlas/partition1.csv","b69e3d999544d48bc18b202231842afa1ebbffd2150b0ee0c89b5ee078fea5bb")
    data=[tuple(map(int,x[:4]))for x in list(csv.reader(raw.splitlines()))[1:]]
    s=list(map(int,load("cycle/winner.txt","940fa34b84d2bba77faed1aad98008f34def1240d54e73c8dfa8d3f15422b65c")))
    assert len(s)==512 and set(s)=={0,1}
    phases=[sum(s[(i+j)%512]<<j for j in range(9)) for i in range(512)]
    assert sorted(phases)==list(range(512))
    assert len(data)==4382 and sum(r[3]for r in data)==150528
    assert data[:286]==[(i,0,1 if i<269 else -1,512) for i in range(286)]
    for a in range(8):
        for j,t in enumerate(phases):
            assert data[286+512*a+t]==(286+a,t,1-2*s[j],1)
    h=[sum(s[(i+j)%512] for j in (0,4,6,10))%2 for i in range(512)]
    assert sum(h)==256 and all(h!=h[t:]+h[:t] for t in range(1,512))
    return data,phases,h

def span(inputs,old=None):
    pivots={} if old is None else old.copy()
    for col in inputs:
        while col:
            high=col.bit_length()-1
            if high in pivots:col^=pivots[high]
            else:
                pivots[high]=col
                break
    return pivots

def masks(data,phases,h):
    names=[0]*294
    for r,row in enumerate(data):names[row[0]]|=1<<r
    assert [k.bit_count()for k in names]==[1]*286+[512]*8
    def repeat(bits):
        block=sum(1<<phases[i] for i in range(512)if bits(i))
        return sum(block<<(286+512*a)for a in range(8))
    flatminus=sum(names[269:286])
    ys=[flatminus|repeat(lambda i:h[(i+d)%512]) for d in range(512)]
    first=ys[0]
    # Price the displayed coordinate bank before granting any one-hot names.
    code=[sum(names)]+[sum(n for i,n in enumerate(names)if i>>k&1) for k in range(9)]
    assert len(span(code))==10 and len(span(code+[first]))==11
    assert len(span(ys))==259 and len(span(code+ys))==269
    assert len(span(ys+[sum(names[286:])]))==259
    # Positive and negative endpoint counts for each kind of input retention.
    assert (4382-first.bit_count(),first.bit_count())==(2317,2065)
    print("Label-code rank with unit 10 | plus one sign 11 | plus full delay bank 269")
    pos={i:n&~first for i,n in enumerate(names) if n&~first}
    neg={i:n&first for i,n in enumerate(names) if n&first}
    assert (len(pos),len(neg))==(277,25)
    counts=Counter()
    b=span(names+[first])
    assert len(b)==295
    for i,p in pos.items():
        for j,q in neg.items():
            m=p|q
            n=first^q
            assert m==names[i]^((names[i]^names[j])&first)
            assert not m&n and (m|n).bit_count()<4382
            assert first^n==q and m^first^n==p
            extra=len(span([m,n],b))-len(b)
            assert extra==len({idx for idx in [i,j] if idx>=286})
            counts[extra]+=1
    assert counts=={0:4573,1:2296,2:56}
    # All 2^16 sign-specific active selector pairs collapse to 128^2
    # choices modulo complement, implemented by the projected vectors.
    sizes=Counter()
    for u,v in product(range(256),repeat=2):
        i,j=(min(k,k^255) for k in (u,v))
        cost=len({i,j}-{0})
        sizes[cost]+=1
    assert sizes=={0:4,1:1524,2:64008}
    print("302 joint atoms | 277 positive, 25 negative | 6925 opposite pairs | products",sorted(counts.items()))
    assert len(span([n&first for n in names[286:293]],b))==302
    # The installed phase matrices have rank 259 over the binary field. Confirm
    # the exact Pascal span and the independent 258 translates modulo constants.
    ph=[repeat(lambda i:(i&k)==k) for k in range(512)]
    b=span(names+ys)
    assert len(b)==294+258 and len(span(ph[:259],b))==len(b)
    assert len(span(names+ys[:258]))==len(b)
    assert len(span(names+ph[:259]))==len(b)
    c=span((n&y for n in names[286:293]for y in ys[:258]),b)
    assert len(c)==len(b)+7*258==286+8*259
    assert len(span((n&y for n in names[286:] for y in ys),c))==len(c)
    full=span((ph[256]&ph[t] for t in range(3,256)),b)
    assert len(full)==len(b)+253 and len(span(ph,full))==len(full)
    bank=span((n&y for n in names[286:293] for y in ph[1:]),full)
    assert len(bank)==4382
    print("One delay 295 -> 302. All delays 552 -> 2358. Full atom bank 552 -> 805 -> 4382")
    print("Simultaneous shared products above the respective input banks: 7 | 1806 | 3830")
    plus=pos[286]
    minus=neg[287]
    assert (plus|minus).bit_count()==512 and minus.bit_count()==256
    print("Active selector pairs by quotient dimension",sorted(sizes.items()))
    return pos,neg

def perturb(phases,h):
    # Two addresses, two phases. Values below are twice the original count units.
    i=h.index(0)
    j=h.index(1)
    sites=[(0,i),(0,j),(1,i),(1,j)]
    laws=[[2,2,2,2],[3,1,1,3]]
    for weights in laws:
        assert all(sum(w for w,(a,t) in zip(weights,sites) if t==s)==4 for s in (i,j))
        assert all(sum(w for w,(a,t) in zip(weights,sites) if a==b)==4 for b in (0,1))
    den=2*150528
    def disk(weights):
        p,q=(Q(510+weights[t],den)for t in (0,3))
        u=4*p*q/(p+q)
        assert 4/u==1/p+1/q
        return u
    assert list(map(disk,laws))==[Q(512,150528),Q(513,150528)]
    print("Checkerboard at phases",i,j,"raw codes",phases[i],phases[j],"area / pi",*map(disk,laws))

def tables(data,phases,h,native):
    chart={}
    def add(labels,items):
        for k,row in zip(labels.split(),zip(*items),strict=True):
            chart[k]=list(map(int,row))
    # A rank-two alternating pair with a=1, b=2.
    def B(a,b): return (a&1)*(b>>1)^(a>>1)*(b&1)
    def T(a,b): return b^(a*B(a,b))
    turns=[]
    for r,s in product(range(2),repeat=2):
        a,b=r,2*s
        new=T(a,b)
        back=T(a,new)
        assert back==b and new==b^(r*s)
        turns.append((B(2,a),B(1,b),B(2,new),B(1,new),B(1,back),B(2,back),0))
    add("left right written carried old erased blank",turns)
    # Pick actual representatives by the four-slide sign, not the isolated sign.
    indices=[286+512*a+phases[h.index(y)] for a in range(3)for y in range(2)]
    def row(k):
        name,code,sign,_=data[k]
        return name,(sign<0 if name<286 else h[phases.index(code)])
    active=[row(k)for k in indices]
    add("namezero nameone neg pooled outside zeroneg zeropos oneneg empty outzero",
        [(n==286,n==287,b,(n,b)in ((286,0),(287,1)),b and n!=287,
          n==286 and b,n==286 and not b,n==287 and b,0,b and n!=286)for n,b in active])
    hybrid=[row(k)for k in [0,269]+indices[:4]]
    add("flatpos flatneg curved answer onlyflats pureminus hybrid purehybrid",
        [(n==0,n==269,n==286,b,n<286,b and n!=269,n==0 or (n==286 and b),b and n!=286)for n,b in hybrid])
    add("wantplus wantminus result middle remainder none x y",
        [(u,v,b,v if b else u,b and not v,0,u and b,v and b)
         for u,v,b in product(range(2),repeat=3)])
    if native is not None:
        values=native["Incidence"]
        assert chart=={k:v for k,v in values.items() if isinstance(v,list)}
        print("Native columns matched",len(chart))
    print("Rank-two turn, original active rows",indices,"and mixed flat/active table passed")

def replay(native=None):
    data,phases,h=rows()
    masks(data,phases,h)
    perturb(phases,h)
    tables(data,phases,h,native)
    print("PASS")
if __name__=="__main__":replay()
