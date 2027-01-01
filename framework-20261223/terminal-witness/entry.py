"""Entry from the original eight: how few actions? All orders, one or two positive births with both parents kept, one silent addition into a thing that stands in a relation. Goal: five distinct true axes held at once, and a target with exactly two of them hitting it; in the ten-role case the target must stand in a relation."""
import sys, collections, time
from multiprocessing import Pool
J=[22,41,73,134,97,146,148,104]; L=[0]*256
for x in range(1,256): k=(x&-x).bit_length()-1; L[x]=L[x&(x-1)]^J[k]
B=[[(L[x]&y).bit_count()&1 for y in range(256)] for x in range(256)]
H=(36,67,96,99,100); HS=frozenset(H); BANK={'E':(1,2,4,8,16,32,64,128),'U':(14,13,11,7,16,32,64,128)}
def rels(v):
    """relations as masks, a basis"""
    base={}; r=[]
    for i,x in enumerate(v):
        m=1<<i
        while x:
            t=x.bit_length()
            if t in base: y,q=base[t]; x^=y; m^=q
            else: base[t]=(x,m); break
        if not x: r.append(m)
    return r
def support(v):
    s=0
    for m in rels(v): s|=m
    return s
def goal(v,kind):
    if len(HS&set(v))<5: return ()
    seen=set(); free=[]
    for i,x in enumerate(v):
        if x in HS and x not in seen: seen.add(x)
        else: free.append(i)
    T=[i for i in free if v[i] and sum(B[v[i]][h] for h in H)==2]
    if kind=='nine': return T
    s=support(v); T=[i for i in T if s>>i&1]
    return [i for i in T if v[i]==128] if kind=='pinned' else T
def moves(v,births,silent,only_new):
    """actions; only_new: only those that make an axis that is not held yet"""
    n=len(v); have=set(v); want=HS-have; s=support(v) if silent else 0
    for i in range(n):
        for j in range(n):
            if i==j: continue
            z=v[i]^v[j]
            if only_new and z not in want: continue
            if B[v[i]][v[j]]:
                yield ('hit',i,j),v[:j]+(z,)+v[j+1:],births,silent
                if births and i<j: yield ('birth',i,j),v+(z,),births-1,silent
            elif silent and z and s>>j&1: yield ('silent',i,j),v[:j]+(z,)+v[j+1:],births,silent-1
def search(a):
    tag,total,births,kind=a; found=[]; seen={}; nodes=0
    def go(v,left,b,s,path):
        nonlocal nodes
        need=5-len(HS&set(v)); nodes+=1
        if need==0 and goal(v,kind): found.append((path,v))
        if left<max(need,1): return
        key=(tuple(v),b,s); 
        if seen.get(key,-1)>=left: return
        seen[key]=left
        for act,w,b2,s2 in moves(v,b,s,need==left): go(w,left-1,b2,s2,path+(act,))
    go(BANK[tag],total,births,1,()); best=min((len(p) for p,_ in found),default=None); return tag,total,births,kind,nodes,best,sum(len(p)==best for p,_ in found) if best else 0,[f for f in found if len(f[0])==best][:2]
if __name__=='__main__':
    t=time.time(); jobs=[(g,6,1,'nine') for g in 'EU']+[(g,7,1,'nine') for g in 'EU']+[(g,6,2,k) for g in 'EU' for k in ('ten','pinned')]+[(g,7,2,k) for g in 'EU' for k in ('ten','pinned')]
    with Pool(4) as P:
        for r in P.imap(search,jobs): print(*r[:7],[ (p,v) for p,v in r[7]][:1],round(time.time()-t,1),flush=True)
