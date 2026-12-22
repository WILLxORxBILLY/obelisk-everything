"""Independent fixed-horizon recursion, with no vertex information in cost."""
from itertools import combinations as subsets, product
def renumber(w):
    d={}
    return tuple(d.setdefault(a,len(d)) for a in w)
def cost(H,cmd,T):
    Q=[renumber(H)]
    for _ in range(T):
        q=Q[-1]
        Q.append(renumber(zip(q,*(tuple(q[i] for i in f) for f in cmd))))
        if Q[-1]==q:
            Q += [q]*(T+1-len(Q))
            break
    M=[1]*len(set(Q[-1]))
    for j in range(T,0,-1):
        old,new=Q[j],Q[j-1]
        rep=[old.index(i) for i in range(len(M))]
        m=[0]*len(set(new))
        for f in cmd+[range(len(H))]:
            s=[0]*len(m)
            for i,u in enumerate(rep): s[new[f[u]]]+=M[i]
            m=list(map(max,m,s))
        M=m
    return sum(M)
def labels(H,r,m):
    if len(H)==m: yield H;return
    for a in range(min(r,max(H,default=-1)+2)):
        if len(H)%2 and H[-1]==a:continue
        yield from labels(H+(a,),r,m)
def formula(n,E,r,T):
    def ok(U,k):
        return any(all(a not in U or b not in U or c[U.index(a)]!=c[U.index(b)] for a,b in E)
                   for c in product(range(k),repeat=len(U)))
    V=tuple(range(n))
    for k in range(1,r+1):
        if ok(V,k):return k
    for t in range(1,n):
        if any(ok(U,r) for U in subsets(V,n-t)):return r+t*2**(T+1)
    raise ValueError
def check(n,E,r):
    state=[v for e in E for v in e]
    fibres=[[i for i,u in enumerate(state) if u==v] for v in range(n)]
    cmd=[tuple(s[v] for v in state) for s in product(*fibres)]
    Hs=list(labels((),r,len(state)))
    for T in (1,2,4):
        best=10**9
        for H in Hs:
            sets=[{H[i] for i in I} for I in fibres]
            closed=len({next(iter(s)) for s in sets if len(s)==1})+sum(len(s)**(T+1) for s in sets if len(s)>1)
            actual=cost(H,cmd,T)
            assert actual==closed,(n,E,H,T,actual,closed)
            best=min(best,actual)
        assert best==formula(n,E,r,T),(E,r,T,best)
    return len(Hs)*3
checks=pairs=0
for n in range(2,5):
    edges=list(subsets(range(n),2))
    for size in range(1,len(edges)+1):
        for E in subsets(edges,size):
            if len(set(sum(E,())))!=n: continue
            for r in [2,3]:
                pairs+=1
                checks+=check(n,E,r)
print('graph-cap pairs',pairs,'fixed checks',checks)
for t in [0,1,2,3,4,10,20]:
    print('triangle',t,*[formula(3,tuple(subsets(range(3),2)),r,t) if t else 2 for r in (2,3)])
print('PASS')

