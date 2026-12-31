"""Stand-alone verification of the 28 bound from the frozen JSON only.

No Obelisk imports, solver or change-of-coordinates certificate test.
Compute and intersect polar receipts at the *actual* six-bit addresses.
"""
from collections import Counter
from itertools import combinations
from functools import cache
from pathlib import Path
import json

def load(f):
    return json.loads((root/(f+'.json')).read_bytes())

root=Path(__file__).parent
tables=load('tree'),load('other')
patch={}
for sign,ignored,labels,extras in load('patches'):
    key=(int(sign=='minus'),tuple(sorted(map(tuple,labels))))
    assert key not in patch and len(extras)==7
    patch[key]=extras
assert len(patch)>=28

# All raw polar coefficient vectors, indexed by the number they represent.
bits=[1<<i for i in range(6)]
pairs=list(combinations(bits,2))
V=range(64)
P=(1<<32768)-1
C=[(P//((1<<(1<<j))+1))<<(1<<j) for j in range(15)]
tri=[sum(1<<i for i,(a,b) in enumerate(pairs) if x&a and x&b) for x in V]

@cache
def test(x,y):
    t=tri[x]^tri[y]^tri[x^y]
    ans=0
    for j in range(15):
        if t>>j&1:ans^=C[j]
    return ans

def laws():
    live=P
    for v in range(1,64):
        outside=0
        for e in bits:outside|=test(e,v)
        live&=outside
    return live

def indices(m):
    while m:
        i=m&-m
        yield i.bit_length()-1
        m-=i

L=laws()
assert L.bit_count()==13888
lin=[sum(((x&q).bit_count()%2)<<q for q in V) for x in V]
stats=Counter()
frames=set()
proofs=Counter()
tested=set()
example={}
deletions=0
for h in indices(L):
    base=[(h&m).bit_count()%2 for m in tri]
    # Q(q,x) is the x-th bit of baseWord XOR the linear truth table of q.
    baseWord=sum(b<<x for x,b in enumerate(base))
    Q=[baseWord^p for p in lin]
    valid=sum(1<<q for q in V if Q[q].bit_count()==28)
    assert valid.bit_count()==36
    def b(u,v):return base[u]^base[v]^base[u^v]
    for v in range(1,64):
        assert sum(((Q[q]>>v)&1)==0 for q in indices(valid))==20
    # Request the entire first row, then four partner entries.
    first=[b(1,w) for w in bits[1:]]
    c=bits[1+first.index(1)]
    frame=[w^(1*b(c,w))^(c*b(1,w)) for w in bits[1:] if w!=c]+[1,c]
    frames.add(tuple(frame))
    image=[0]
    for x in frame:image.extend([u^x for u in image])
    assert len(set(image))==64
    for q in indices(valid):
        chart=Q[q]
        def role(x):return chart>>x&1
        w=frame[0]
        t=role(1)
        beta=role(c^w)
        asks=[1,c^w]
        sign=t&beta
        table=tables[sign]
        path=[(1,e,b(1,e)) for e in bits[1:]] + [(c,e,b(c,e)) for e in bits[1:] if e!=c] + [(1,0,t),(c^w,0,beta)]
        pc=0
        count=11
        labels=[]
        # Addresses are determined only by the measured frame and
        # the two role answers, then by transitions in the public table.
        while pc>=0:
            assert count<21
            x,y,left,right=table[pc]
            assert 0<x<16 and -1<=y<16
            if y>0:
                ans=b(image[x],image[y])
                path.append((image[x],image[y],ans))
                if ans:labels.append((x,y))
            else:
                use_c=t^int(y<0)
                u=image[x^t]^(use_c*c)
                assert u
                asks.append(u)
                path.append((u,0,role(u)))
                ans=role(u)^(use_c*beta)
                assert ans==role(image[x])^(t*b(w,image[x]))^((y<0)*role(w))
            pc=right if ans else left
            count+=1
        assert pc==-1 and len(labels)==4
        key=sign,tuple(sorted(labels))
        tested.add(key)
        # No inferred success in the outgoing proof. The first hit
        # was directly measured, as were all four local successes.
        hits=((1,c),)+tuple((image[x],image[y]) for x,y in labels+patch[key])
        path.extend((u,v,1) for u,v in hits[-7:])
        assert len(path)==count+7
        if (sign,count) not in example:example[sign,count]=dict(h=h,q=q,sign=sign,run=path)
        if hits not in proofs:
            keep=L
            for u,v in hits:
                assert b(u,v)
                keep&=test(u,v)
            assert keep==1<<h
            proofs[hits]=h
            for i in range(12):
                reduced=L
                for j,(u,v) in enumerate(hits):
                    if i!=j:reduced&=test(u,v)
                assert reduced.bit_count()>1
                deletions+=1
        assert proofs[hits]==h
        # Intersect only actual role answers on the proven law.
        rivals=valid
        for u in asks:
            mask=lin[u]
            rivals&=mask if role(u)^base[u] else ~mask
        assert rivals==1<<q
        stats[count+7,len(asks)]+=1
assert len(frames)==496 and set(patch)==tested
assert sum(stats.values())==499968 and max(stats)[0]==28

print('Original-coordinate verification from frozen tables')
print('Laws',L.bit_count(),'pairs',sum(stats.values()),'first frames',len(frames),'patch keys',len(tested))
print('Ordered proofs',len(proofs),'single deletions admitting rivals',deletions)
print('Calls and role counts',sorted(stats.items()))
print('PASS. Every polar proof settles the law alone. Actual role replies then settle the chart.')
(root/'examples.json').write_text(json.dumps(list(example.values()),separators=(',',':'))+'\n')
