"""Paired-coordinate F18 and field-of-64 audit. All indexing starts at site 1."""
import sys,json,math,itertools
from pathlib import Path
from collections import Counter
from functools import reduce
from operator import xor
def save(k,obj):
    path=Path('certificates/'+k+'.json')
    data=json.dumps(obj,sort_keys=True,indent=1)+'\n'
    if '--write' in sys.argv:path.write_text(data)
    assert path.read_text()==data,k
def B(u,v):return ((((u&85)<<1)|((u&170)>>1))&v).bit_count()&1
def split(a):return tuple(sum(((a>>(2*k+b))&1)<<k for k in range(4)) for b in (0,1))
def q(a):
    x,y=split(a);return (x&y).bit_count()&1
def turn(u,v):return v^(u*B(u,v))
def mul(x,y):
    r=0
    while y:
        if y&1:r^=x
        y>>=1;x<<=1
        if x>=64:x^=67
    return r
def times(x,y):
    p=reduce(xor,[x<<i for i in range(6) if y>>i&1],0)
    for i in range(10,5,-1):
        if p>>i&1:p^=67<<(i-6)
    return p
def code(i,y):return y|(mul(i,y)<<4)
def receipt(i,a):return code(i,split(a)[1])
def moments(i,y,r=4):
    out=[]
    for _ in range(r):
        out.append(y);y=mul(i,y)
    return out
def axes(u):return [1<<j for j in range(8) if u>>j&1]
def route(t,w):
    if t==w:return []
    if B(t,w):return [t^w]
    h=next(i for i in range(1,256) if B(t,i) and B(i,w))
    return [t^h,h^w]
def go(x,path):
    for a in path:x=turn(a,x)
    return x
actors=[a for a in range(256) if q(a)]
sites=range(1,64)
def installation():
    # Actual Blueprint 13 header, p1 is coordinate 128.
    pairs=json.loads(Path('Header.txt').read_text().split('compare = ')[1].split('}')[0])
    tags=[128]+[i+64*pairs[0][i] for i in sites]
    assert len(pairs)==64 and reduce(xor,tags[1:8])==64
    assert all(B(x,y)==pairs[i][j] for i,x in enumerate(tags) for j,y in enumerate(tags))
    return tags
def pulse(i):
    return next(a for a in actors if a<64 and B(i,a))
def main():
    assert len(actors)==120
    assert all(times(x,y)==mul(x,y) for x in range(64) for y in range(64))
    inv=[0]+[next(j for j in sites if mul(i,j)==1) for i in sites]
    assert len(set(inv))==64
    tags=installation()
    pos={};hit=[];old=[];routed=0;paths=[]
    for i in sites:
        g=next(1<<k for k in range(6) if B(i,1<<k))
        assert not q(g)
        old.append(g)
        h=[a for a in actors if B(tags[i],a)]
        hit.append(len(h))
        assert pulse(i) in h
        path=[route(tags[i],1<<(2*k)) for k in range(4)]
        paths.append(path)
        for a in actors:
            x,y=split(a)
            z=receipt(i,a)
            assert y and mul(z>>4,inv[z&15])==i
            pos.setdefault(z,[]).append((i,a))
            k=(y&-y).bit_length()-1
            u=go(tags[i],path[k]);assert u==1<<(2*k)
            v=turn(a,u)
            assert v^u==a and go(turn(a,v),reversed(path[k]))==tags[i]
            routed+=1
            for j in range(4):
                w=1<<(2*j)
                r=turn(w,v^u)^(v^u)
                if j<3:r=turn(64^(w<<1),r)^turn(w<<1,r)
                assert r==64*((y>>j)&1)
    assert len(pos)==945 and Counter(map(len,pos.values()))=={8:945}
    assert {a^b for a in actors for b in actors}==set(range(256))
    assert all(q(a^b)==(q(a)^q(b)^B(a,b)) for a in range(256) for b in range(256))
    assert routed==7560
    save('panel',dict(polynomial=67,inv=inv,tags=tags,old=old,actors=actors,hit=hit,paths=paths,
         pulses=[pulse(i) for i in sites],words=[[code(i,y) for y in range(1,16)] for i in sites]))
    print('7560 positive contacts, 945 words, 8 actors each. Original fixed tags',sum(hit),'hits',sorted(Counter(hit).items()))
    print('Original 63 pulses, positives 0, zero words',sum(not receipt(i,g) for i,g in zip(sites,old)),
          'routed full menu',routed,'path lengths',sorted(Counter(len(r) for paths0 in paths for r in paths0).items()))
    vals=[(i,y,moments(i,y)) for i in sites for y in range(1,16)]
    seen=set();short=Counter()
    def pack(v):return sum(a<<(6*j) for j,a in enumerate(v))
    for v in [0]+[pack(x) for i,y,x in vals]:
        seen.add(v);short[v%4096]+=1
    for (i,u,x),(j,v,y) in itertools.combinations(vals,2):
        if i==j:continue
        s=pack(x)^pack(y)
        assert s not in seen
        seen.add(s);short[s%4096]+=1
    assert len(seen)==1+945+math.comb(63,2)*225
    assert len(short)==1024
    samples=[]
    for k in (1,2,4,8,16):
        S=list(range(2*k,4*k))
        def sig(I):return [reduce(xor,c) for c in zip(*(moments(i,1,2*k) for i in I))]
        L,H=sig(S[:k]),sig(S[k:])
        assert L[:-1]==H[:-1] and L[-1]!=H[-1]
        samples.append([k,L,H])
    save('moments',dict(two=len(seen),cells=sorted(Counter(short.values()).items()),sharp=samples))
    print('Moment trials',len(seen),'distinct with four moments, two-moment fibre histogram',sorted(Counter(short.values()).items()))
if __name__=='__main__':main()
