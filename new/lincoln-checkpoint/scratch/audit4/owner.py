"""A law that looks at where an item came from (its owner), both orders alike. Does one link per round survive? (audit 4)"""
import random
from collections import Counter
from ind import other,prod,base,norm,dist,start,FAR
def go(st,names,n,part,law,rule):
    B0=Counter({(p,names[i]):0 for i,p in enumerate(st)})
    for i,p in enumerate(st): B0[(p,names[i])]+=1
    cur=B0
    for _ in range(n):
        new=Counter(B0)
        for (p,a),k in cur.items():
            for (q,b),c in cur.items():
                if other(p,q) and law[frozenset((a,b))]: new[(prod(p,q,rule),b)]+=k*c
        cur=new
    t=Counter()
    for (p,b),k in cur.items():
        if b==part: t[p[:2]]+=norm(p,rule)*k
    return {m:v for m,v in t.items() if v}
rnd=random.Random(1); bad=Counter(); tot=Counter(); first=None
for t in range(3000):
    k=rnd.randint(4,6); st=start(rnd,3,k,'real',False); D=dist(st,[0]); law={frozenset((a,b)):rnd.random()<.6 for a in range(k) for b in range(k)}
    for n in (2,3):
        keep=[i for i in range(k) if D.get(i,FAR)<=n]
        if not any(n<D.get(i,0) for i in range(k)): continue
        tot[n]+=1; b=go(st,range(k),n,0,law,'real')!=go([st[i] for i in keep],keep,n,0,law,'real'); bad[n]+=b
        if b and (first is None or k<len(first[0])): first=(st,[tuple(x) for x in law if not law[x]],n)
print('law reads the owners of the two items: broken',dict(bad),'of',dict(tot)); print('smallest found: start',first)
