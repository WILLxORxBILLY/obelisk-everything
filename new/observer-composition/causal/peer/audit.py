"""Ordered labels versus equations on the mixed 28-call strategy.

Only public decision tables are loaded. No reported probabilities,
target words, trial records, chart codes, or stored law lists enter.
Run with one argument, the extracted obelisk-internal directory.
"""
from pathlib import Path
from collections import Counter,defaultdict
from functools import cache
import json,sys
from itertools import combinations
root=Path(sys.argv[1])/'new/observer-composition/internal/mixed'
def read(k):return json.loads((root/(k+'.json')).read_bytes())
branch=read('tree'),read('other')
patch={(int(s=='minus'),tuple(sorted(map(tuple,u)))):tuple(map(tuple,v))
       for s,_,u,v in read('patches')}
assert len(patch)==90
axes=[1,2,4,8,16,32]
edges=list(combinations(axes,2))
V=range(64)
tri=[sum((1<<j) for j,(a,b) in enumerate(edges) if x&a and x&b) for x in V]
par=[i.bit_count()&1 for i in range(32768)]
linear=[sum(par[x&q]<<x for x in V) for q in V]
messages=defaultdict(list)
hist=Counter()
allh=set()
for h in range(32768):
    poly=[par[h&t] for t in tri]
    terms=sum(y<<x for x,y in enumerate(poly))
    signed=[(q,terms^t) for q,t in enumerate(linear) if (terms^t).bit_count()==28]
    if not signed:continue
    assert len(signed)==36
    allh.add(h)
    def B(a,b):return poly[a]^poly[b]^poly[a^b]
    c=next(y for y in axes[1:] if B(1,y))
    basis=[y^(B(1,y)*c)^B(c,y) for y in axes[1:] if y!=c]+[1,c]
    address=[0]
    for e in basis:address+=list(map(lambda z:z^e,address))
    assert len(set(address))==64
    for q,truth in signed:
        a=truth>>1&1
        d=truth>>(c^address[1])&1
        hits=[]
        p=0
        cost=18
        while p>=0:
            assert cost<28
            i,j,l,r=branch[a*d][p]
            if j>0:
                b=B(address[i],address[j])
                if b:hits.append((i,j))
            else:
                k=a^int(j<0)
                point=address[i^a]^(k*c)
                b=(truth>>point&1)^(k*d)
            p=r if b else l
            cost+=1
        assert p==-1 and len(hits)==4
        tail=patch[a*d,tuple(sorted(hits))]
        assert len(tail)==7
        msg=((1,c),)+tuple((address[x],address[y]) for x,y in (*hits,*tail))
        assert all(B(x,y) for x,y in msg)
        messages[msg].append((h,q))
        hist[cost]+=1
assert len(allh)==13888 and len(messages)==57040
assert sum(hist.values())==499968 and max(hist)==28
prior=sum(1<<h for h in allh)
@cache
def eq(x,y):
    v=tri[x]^tri[y]^tri[x^y]
    high=0
    for j in range(15):
        if v>>j&1:
            k=1<<j
            high^=((1<<32768)-1)//((1<<k)+1)<<k
    return high
def audit(name,key):
    groups=defaultdict(list)
    for msg,worlds in messages.items():groups[key(msg)].extend(worlds)
    miss=0
    profiles=Counter()
    lawonly=full=0
    answer=Counter()
    for label,worlds in groups.items():
        raw=prior
        for x,y in label:raw&=eq(x,y)
        H=set(h for h,q in worlds)
        assert all(raw>>h&1 for h in H)
        if len(label)==12:assert raw.bit_count()==1
        elif len(label)<12:assert raw.bit_count()>1
        miss+=int(raw.bit_count()==1)
        profiles[len(worlds)]+=1
        if len(H)==1:lawonly+=1
        if len(worlds)==1:full+=1
        answer[raw.bit_count()]+=1
    print(name,'messages',len(groups),'unique law by equations',miss,'unique law via policy',lawonly,
          'unique pair via policy',full,'equation law range',min(answer),max(answer),'policy pair range',min(profiles),max(profiles))
    if name=='full':
        print('Full lists by policy fibre size',sorted(profiles.items()))
        assert sum(n*f for n,f in profiles.items())==499968
print('Actual attempted calls',sorted(hist.items()))
audit('full',lambda x:x)
audit('unordered',lambda x:tuple(sorted(x)))
audit('pivot plus four',lambda x:x[:5])
audit('last seven',lambda x:x[-7:])
audit('first eleven',lambda x:x[:11])
print('These five views are analytical projections. No label is a free input to the acquisition algorithm.')
