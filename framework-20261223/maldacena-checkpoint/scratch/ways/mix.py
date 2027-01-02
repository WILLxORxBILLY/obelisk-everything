# may one-way and two-way differences stand in one world? every start of 3 and 4 items, every table for one way, no maker preferred, table on both sides
from core import *
import itertools
T1=[G for G in tables(1) if G[0,1]==G[1,0]]; tot=0; res={}
for k in (3,4):
    it='uvwt'[:k]; prs=list(itertools.combinations(it,2))
    for ans in itertools.product(((0,0),(1,0),(0,1),(1,1)),repeat=len(prs)):
        s={(p,p):0 for p in it}
        for (p,q),(a,b) in zip(prs,ans): s[p,q]=a; s[q,p]=b
        if not any(a or b for a,b in ans): continue
        for G in T1:
            tot+=1; w=world(G,s,list(it),2,False,40)
            if not w: continue
            T,D=w; made=[c for c in T if isinstance(c,tuple)]
            if not any(D(c,d) or D(d,c) for c in made for d in T): continue
            two=any(D(c,d) and D(d,c) for c in T for d in T); one=any(D(c,d) and not D(d,c) for c in T for d in T)
            key=(k,tuple(sorted(G.items())),'both kinds' if two and one else 'two-way' if two else 'one-way'); res[key]=res.get(key,0)+1
print(tot,"cases")
for (k,G,t),v in sorted(res.items(),key=str): print(k,"items",{a:b for a,b in G if a!=(1,0)},t,v)
