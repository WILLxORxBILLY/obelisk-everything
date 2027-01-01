import json
from pathlib import Path
from itertools import permutations,product,combinations
from collections import Counter,deque
from functools import reduce
from operator import xor
X8=[22,41,73,134,97,146,148,104]
Bcols=[reduce(xor,(v for i,v in enumerate(X8) if x>>i&1),0) for x in range(256)]
def b(x,y):return (Bcols[x]&y).bit_count()&1
def turn(x,y):return y^x if b(x,y) else y
H=[36,96,67,99,100]
banks=json.loads(Path('simultaneous-axis-replay.json').read_text())['simultaneous']
allpaths=json.loads(Path('all-seeds-shortest-replay.json').read_text())
def act(t,i):
 a,x=t[i:i+2]
 return t[:i]+(turn(a,x),a)+t[i+2:]
def braid(t,w):
 for i in w:t=act(t,i)
 return t
def words(v=128,h=H):
 def go(x,w,g,s):
    if len(w)==4 and b(x,h[4]):return
    if len(w)==8:
        assert x==v
        yield w,g,s
    for j,a in enumerate(h[:4]):
        if w.count(j)<2 and b(x,a):yield from go(x^a,w+[j],g+[x^a],s^(sum(l>j for l in w)&1))
 return list(go(v,[],[v],0))
def fibre(v=128,h=H):return [k for k in words(v,h) if len(set(k[0][:4]))==4]
def q(v):
 return (v.bit_count()+sum(b(1<<i,1<<j) for i,j in combinations(range(8),2) if v>>i&1 and v>>j&1))%2
def fixtures():
 for tag in ['E','U']:
    for p in allpaths[tag]['paths']:
        V=p['final'][:]
        targets=[(int(i!=7),i,x) for i,x in enumerate(V) if x not in H]
        wt=lambda x:sum(b(x,y) for y in H)
        prep=None
        T=[t for t in targets if wt(t[-1])==2]
        if T:_,i,x=min(T)
        else:
            _,i,x=next(t for t in targets if wt(t[-1])==4)
            prep=next(y for y in sorted(H) if b(x,y))
            x^=prep;V[i]=x
        a,c=[y for y in sorted(H) if b(x,y)]
        d,e,f=[y for y in sorted(H) if not b(x,y)]
        yield tag,p,i,prep,V,[a,d,c,e,f]
tags={'E':[1,2,4,8,16,32,64,128],'U':[14,13,11,7,16,32,64,128]}
def rank(V):
 D={}
 for x in V:
    while x:
        k=x.bit_length()
        if k not in D:D[k]=x;break
        x^=D[k]
 return len(D)
def lift(x):return x|((1-q(x))<<8)
def inst(tag,p):
 V=tags[tag]+[p.get('h',p.get('seed'))]
 assert rank(list(map(lift,V)))==9
 for a,c in p.get('ops',p.get('path')):
    assert b(V[a],V[c]);V[c]^=V[a]
    assert rank(list(map(lift,V)))==9
 assert V==p['final']
 return V
def layouts():
 for j,p in enumerate(banks):
    yield 'ten',p['tag'],p,7,None,inst(p['tag'],p),H
 for tag,p,i,prep,V,h in fixtures():
    z=inst(tag,p)
    if prep:z[i]^=prep
    assert z==V
    yield 'all',tag,p,i,prep,V,h
