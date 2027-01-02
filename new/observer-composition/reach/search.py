from shapes import *
from itertools import combinations
pairs=list(combinations(R,2))
pair=lambda e:tuple(sorted(e))
def dist(M,e):
    i,j=e;q=[i];d={i:0}
    for u in q:
        if u==j:return d[u]
        for v in R:
            if v not in d and M[u]>>v&1:d[v]=d[u]+1;q.append(v)
    assert False
def find():
    keys=set(good);marks={}
    for v,M in enumerate(V):
        marks[v]=[p for p in pairs if all(move(a,p)==p for a in A[v])]
    G=defaultdict(list);J=defaultdict(list)
    for v,S in marks.items():
        if not S:continue
        for k in D[v]:
            e=O[k][1][0]
            t,r=idx(change(V[v],*e))
            for p in S:
                h=pair(move(r,p))
                assert h in marks[t]
                G[v,p].append((k,(t,h)))
                J[t,h].append(((v,p),k))
    goals=[(v,p)for v in range(len(V))for p in marks[v] if dist(V[v],p)==6]
    print("goals",goals,flush=True)
    q=goals[:];d={a:0 for a in q}
    for n in q:
        for z,k in J[n]:
            if z not in d:d[z]=d[n]+1;q.append(z)
    for u in roots:
        for k in D[u]:
            _,_,t,e=O[k]
            source=t,pair(e)
            print("opening",u,k,d.get(source))
            def visit(n,b,w,s):
                if d.get(n,999)>b:return
                if n in goals:yield w;return
                for a,m in G[n]:
                    if m[0] not in s:
                        yield from visit(m,b-1,w+[a],s|{m[0]})
            for L in range(d.get(source,12),14):
                paths=list(visit(source,L,[k],{u,t}))
                print(L+1,len(paths),flush=True)
                if paths:
                    for w in paths[:2]:
                        print(w,pretty(E if not u else U,w),flush=True)
                    break
def pretty(g,w):
    T=[];dt=[]
    for a in w:
        u,p=idx(gram(g))
        e=next(e for e in positive(gram(g))if P[u][move(p,e)]==a)
        T.append(e);g=hit(g,*e);dt.append(dist(gram(g),T[0]))
    return fmt(T),dt,g
if __name__=='__main__':find()
