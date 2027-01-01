"""Independent direct word, code, rank and finite lower-bound audits. Uses data as certificates."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter,defaultdict
from functools import reduce
from operator import xor
import json
def read(name):
    return json.loads(Path('data/'+name+'.json').read_text())
R=[22,41,73,134,97,146,148,104]
H=[36,96,67,99,100]
def B(x,y):
    return (reduce(xor,[r for i,r in enumerate(R)if y>>i&1],0)&x).bit_count()%2
raw=[]
def visit(w,x,v):
    if len(w)==9:
        assert x==128
        raw.append((w,v))
        return
    for a,y in enumerate(H):
        c='ABCDE'[a];m=B(y,x)
        if (len(w)==4)==(c=='E') and (c=='E')!=m and w.count(c)<2:
            u=x^(m*y)
            visit(w+c,u,v+[u])
visit('',128,[128])
assert len(raw)==44
def stale(w,g):
    for j in [0]+[i for i in range(1,10) if g[i]in g[:i]]:
        yield w if not j else w[:j-1]+w[j-1].lower()+w[j:]
def effect(w,z):
    V=[]
    for k in range(8):
        x=1<<k
        for c in w:
            y=H[ord(c)-65]^z
            x^=B(x,y)*y
        V.append(x)
    return tuple(V)
Z=[x for x in range(256)if not any(B(x,h)for h in H+[128])]
F=read('front')
def xsum(vals):return reduce(xor,vals,0)
for i,P in enumerate(F['plans']):
    root=P[0]['grades']
    for z in Z:
        v=[x^z if x in H else x for x in root]
        u,t,b,c=[B(H[j]^z,v[k])for j,k in [(0,0),(0,4),(1,3),(3,2)]]
        assert bool(t and not (b if u else c))==(z==0)
        assert (u^(1 if b*c else c),1^t,b*c)==tuple(B(z,r)for r in [1,16,8])
    for p in P:
        k=p['k'];V=p['grades'];s=p['slots'];C=p['rows'];T=p['mark']
        assert V[:9]==root and s==[j for j,a in enumerate(T)if a]
        for j,(a,b)in enumerate(p['pairs']):
            assert a<j+9 and b<j+9 and B(V[a],V[b])and V[j+9]==V[a]^V[b]
        assert all(xsum(V[j]for j in c)==0 for c in C)
        # Expand arbitrary characters on the root span. Verify compressed temporal information
        # and direct raw-product responses for all terminal errors, without the emitter's locator.
        words={sum(((chi&g).bit_count()%2)<<j for j,g in enumerate(V))for chi in range(256)}
        assert len(words)==256
        def key(x):return xsum(T[j]for j in s if x>>j&1)
        assert len({key(x) for x in words})==p['h']
        seen={}
        for x in words:
            for sign,j in product((0,1),[-1]+[j for j in range(len(V))if j!=7]):
                e=(sign<<7)^(0 if j==-1 else 1<<j);y=x^e
                col=tuple((y&sum(1<<l for l in c)).bit_count()%2 for c in C)
                a=col,key(x)^key(y)
                assert seen.setdefault(a,(sign,j))==(sign,j)
        assert len(seen)==2*len(V)
# Rebuild reachability and derivative equality by bottom-up minimization.
for n,U in read('stream').items():
    sub=[(w,g)for w,g in raw if n=='44' or n=='16'and len(set(w[:4]))==4 or
         n=='2'and w in ['ABCDEDCBA','ABCDE DABC'.replace(' ','')]]
    assert len(sub)==int(n)
    for mode in ['old','new']:
        t=U[mode];Q=t['q']
        pref={};slots=defaultdict(set)
        for w,g in sub:
            for a in stale(w,g)if mode=='new'else [w]:
                j=r=0
                for i in range(10):
                    if i:
                        j,b=Q[j]['next'][a[i-1]];r+=b
                    assert Q[j]['g']==g[i]and Q[j]['depth']==i
                    assert pref.setdefault(a[:i],(j,r))==(j,r)
                    slots[j].add(r)
        assert len(pref)==t['prefix'] and len(slots)==len(Q)
        types={};inverse={}
        for a,(j,b) in sorted(pref.items(),key=lambda v:-len(v[0])):
            r=Q[j]
            assert slots[j]==set(range(r['count']))
            inv=sum(x>y for i,x in enumerate(a.upper())for y in a.upper()[i+1:]if 'E'not in (x,y))%2
            sig=(r['g'],a!=a.upper(),inv if len(a)==9 else -1,tuple((x,pref[a+x][0]) for x in 'ABCDEabcde' if a+x in pref))
            assert types.setdefault(sig,j)==j and inverse.setdefault(j,sig)==sig
            if a:
                p,l=pref[a[:-1]]
                assert [(x,c,b-y) for x,c,y,z in r['in']if y<=b<z]==[(p,a[-1],l)]
    for d in U['stress']:
        vals=[]
        for w,g in sub:
            wf=w if d['map']==2 else w.replace('E','')
            A={(z==0,effect(wf,z) if d['map']else ()) for z in Z}
            assert len(A)in (2,8)
            vals.extend([len(A)*2]*len(list(stale(w,g))))
        assert sum(vals)==d['receipt']-(2 if int(n)>2 and not d['k']else 1)
    for d in U['prices']:
        k,h=d['k'],d['h'];X=U['new']['live']
        states=list(range(7+k))
        total=len(states)+sum(h*x for x in X[:-1])
        total+=X[-1]*sum(8+k+v+(i!=7)for v in (0,1)for i in range(9+k))
        assert total==d['D']
# Largest color class of the four-cube with all distances >=3.
assert not any(all((x^y).bit_count()>=3 for x,y in combinations(C,2))for C in combinations(range(16),3))
print('PASS independent grade DFS, bottom-up classes, all 256 characters, syndrome decoding, stress maps and bills')
