import numpy as np, itertools, collections, time, sys
from link import W,sg,T,links,go,width,sq
from bodies import body,moved,cells,anyorder
t0=time.time()
def run(s,N):
    for n in range(N): s=go(links(s))
    return s
def one(s,N=24):          # is it one body, or groups that never touch each other?
    L=sorted(s); full=[s]; 
    for n in range(N): full.append(go(links(full[-1])))
    for m in range(1,1<<(len(L)-1)):
        A={L[i] for i in range(len(L)) if m>>i&1}; B=s-A; ok=True
        for n in range(N):
            A=go(links(A)); B=go(links(B))
            if A|B!=full[n+1] or len(A|B)<len(L): ok=False; break
        if ok: return False
    return True
for n in (3,4,5):
    c=collections.Counter(); ex={}; tot=0; seen=set()
    for q in itertools.combinations(cells,n):
        if len({z[2] for z in q})==1: continue
        s=set(q); t=body(s,links,40)
        if t is None or not one(s): continue
        v=(sum(W[z[2]][0] for z in q),sum(W[z[2]][1] for z in q)); sp=round(sq(*v)**.5/n,3); c[sp]+=1; ex.setdefault(sp,q); tot+=1
    print(n,'things: starts that are one body',tot,'by speed (links a beat):',dict(sorted(c.items())),'slowest e.g.',ex[min(ex)] if ex else None,'%.0fs'%(time.time()-t0),flush=True)
    if time.time()-t0>200: break
