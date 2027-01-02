# Own code for AUDIT48, from the definitions in Happen/Audit46/Own.lean. Things are interned integers, meanings are bit vectors, a net is a matrix.
import sys, itertools, random
from collections import defaultdict
class World:
    def __init__(s, edges, n):
        s.n=n; s.adj=[0]*n
        for i,j in edges: s.adj[i]|=1<<j; s.adj[j]|=1<<i
        s.mk=[None]*n; s.mean=[1<<i for i in range(n)]; s.dep=[0]*n; s.ix={}
        s.row=[s.adj[i] for i in range(n)]
        s.byd=None
    def oth(s,a,b): return bin(s.row[a]&s.mean[b]).count('1')&1==1
    def make(s,a,b):
        k=(a,b)
        if k not in s.ix:
            s.ix[k]=len(s.mk); s.mk.append(k); s.mean.append(s.mean[a]^s.mean[b]); s.row.append(s.row[a]^s.row[b]); s.dep.append(1+max(s.dep[a],s.dep[b]))
        return s.ix[k]
    def upto(s,d):                       # every right thing at most d deep
        L=list(range(s.n))
        for _ in range(d):
            L=list(range(s.n))+[s.make(a,b) for a in L for b in L if s.oth(a,b)]
        return L
    def less_than(s,d,cache={}):
        k=(id(s),d)
        if k not in cache: cache[k]=s.upto(d-1) if d>0 else []
        return cache[k]
def needs(w,rule,u,v):
    du,dv=w.dep[u],w.dep[v]; f=lambda a,d:[(a,z) for z in w.less_than(d) if w.oth(a,z)]
    if rule=='none': return []
    if rule=='own': return f(u,dv)+f(v,du)
    if rule=='less': return f(u,dv) if du<=dv else f(v,du)
    if rule=='strict': return f(u,dv) if du<dv else f(v,du) if dv<du else []
    if rule=='step':
        L=w.less_than(max(du,dv)); return [(a,b) for a in L for b in L if w.oth(a,b)]
def run(w,rule,out,cap,order=None):      # do whatever may be done, never `out`; order: a random generator shuffles
    there=list(range(w.n)); done=set(); go=True
    while go:
        go=False
        P=[(a,b) for a in there for b in there if (a,b)!=out and (a,b) not in done and w.oth(a,b)]
        if order: order.shuffle(P)
        for e in P:
            if all(q in done for q in needs(w,rule,*e)):
                done.add(e); there.append(w.make(*e)); go=True
                if len(done)>=cap: return None
                if order: break
    return len(done),max(w.dep[t] for t in there)
def acts_in(w,t):
    if w.mk[t] is None: return set()
    a,b=w.mk[t]; return {(a,b)}|acts_in(w,a)|acts_in(w,b)
def fewest(w,rule,goal):
    S=set(); st=[e for g in goal for e in acts_in(w,g)]
    while st:
        e=st.pop()
        if e in S: continue
        S.add(e)
        for q in needs(w,rule,*e):
            st.append(q)
        for m in e: st+=list(acts_in(w,m))
    # and it can really be done in some order, each act when its makers are there and what it waits for is done
    done=set(); there=set(range(w.n)); left=set(S)
    while left:
        ok=[e for e in left if e[0] in there and e[1] in there and all(q in done for q in needs(w,rule,*e))]
        assert ok; 
        for e in ok: done.add(e); there.add(w.make(*e)); left.discard(e)
    return len(S)
if __name__=="__main__":
    b=World([(0,1)],2); x,y=0,1; xy=b.make(x,y)
    ow=b.make(b.make(xy,x),xy); ot=b.make(b.make(b.make(x,xy),x),y)
    print('fewest acts with both ways there, u=x v=y:',{r:fewest(b,r,[ow,ot]) for r in('none','less','own','step')})
    print('acts in one way / the other way:',len(acts_in(b,ow)),len(acts_in(b,ot)),'shared:',len(acts_in(b,ow)&acts_in(b,ot)))
    print('fewest acts with [x,y] and [y,x] there (the old minus):',{r:fewest(b,r,[xy,b.make(y,x)]) for r in('none','less','own','step')})
    for r in('own','less','step'):
        print('left out, rule',r,{n:run(b,r,o,10**5) for n,o in {'[y,x]':(y,x),'[x,[x,y]]':(x,xy),'[[x,y],x]':(xy,x)}.items()})
    rg=random.Random(1)
    print('three random orders, own, [y,x] and less, [x,[x,y]]:',[run(b,'own',(y,x),10**5,rg) for _ in range(3)],[run(b,'less',(x,xy),10**5,rg) for _ in range(3)])
    yx=b.make(y,x)
    print('rule as worded (no wait when both are as deep), left out [[y,x],x]:',run(b,'strict',(yx,x),3000))
    print('  the same with the tie clause (Less):',run(b,'less',(yx,x),10**5))
