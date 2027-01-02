# own check of the "Forced Plane" claim: invariant laws L(x,y) on positive ordered pairs, d=2,4,6
import sys
from itertools import product
def run(d):
    n=1<<d
    def B(a,b):
        r=0
        for i in range(0,d,2):
            r^=((a>>i)&1)&((b>>(i+1))&1); r^=((a>>(i+1))&1)&((b>>i)&1)
        return r
    P=[(x,y) for x in range(n) for y in range(n) if B(x,y)]
    idx={p:i for i,p in enumerate(P)}
    gens=[]
    for q in range(1,n):
        T=[x^(q if B(x,q) else 0) for x in range(n)]
        gens.append([idx[(T[x],T[y])] for x,y in P])
    N=len(P)
    def close(parent,pairs):
        def f(a):
            while parent[a]!=a:
                parent[a]=parent[parent[a]]; a=parent[a]
            return a
        st=list(pairs)
        while st:
            a,b=st.pop(); ra,rb=f(a),f(b)
            if ra==rb: continue
            parent[ra]=rb
            for g in gens: 
                if f(g[a])!=f(g[b]): st.append((g[a],g[b]))
        return tuple(canon(parent,f))
    def canon(parent,f):
        m={};o=[]
        for i in range(N):
            r=f(i); m.setdefault(r,i); o.append(m[r])
        return o
    # seeds up to stabiliser orbit of base
    base=0
    # orbits of stabiliser: use pair orbits (base,i) under group via BFS on pairs from base
    seen={base:True}; reps=[]
    # compute stabiliser generators via Schreier
    tr={0:list(range(N))}; q=[0]
    sg=[]
    for u in q:
        for g in gens:
            v=g[u]; t=[g[tr[u][i]] for i in range(N)] if v not in tr or len(sg)<400 else None
            if v not in tr: tr[v]=t; q.append(v)
            elif t is not None:
                inv=[0]*N
                for i,k in enumerate(tr[v]): inv[k]=i
                s=[inv[t[i]] for i in range(N)]
                sg.append(s)
    lab=[-1]*N
    for i in range(N):
        if lab[i]<0:
            reps.append(i); lab[i]=i; st=[i]
            while st:
                a=st.pop()
                for s in sg:
                    if lab[s[a]]<0: lab[s[a]]=i; st.append(s[a])
    prin=set()
    for r in reps:
        prin.add(close(list(range(N)),[(0,r)]))
    allp=set(prin); ch=True
    while ch:
        ch=False
        for a in list(allp):
            for b in prin:
                c=close(list(a),[(i,b[i]) for i in range(N)])
                if c not in allp: allp.add(c); ch=True
    rev=[idx[(y,x)] for x,y in P]
    res=[]
    for L in allp:
        # genuine: both args essential
        e1=any(L[idx[(P[0][0],y)]]!=L[0] for y in range(n) if B(P[0][0],y))
        e2=any(L[idx[(x,P[0][1])]]!=L[0] for x in range(n) if B(x,P[0][1]))
        # common: graph on classes joining L(i) (side1) with L(rev i) (side2)
        par={}
        def f(a):
            par.setdefault(a,a)
            while par[a]!=a: par[a]=par[par[a]]; a=par[a]
            return a
        for i in range(N):
            a,b=f(('u',L[i])),f(('w',L[rev[i]]))
            if a!=b: par[a]=b
        comp=len({f(('u',L[i])) for i in range(N)})
        sumonly=all((L[i]==L[j])==((P[i][0]^P[i][1])==(P[j][0]^P[j][1])) for i in range(0,N,7) for j in range(0,N,11))
        res.append((e1 and e2,len(set(L)),comp,sumonly))
    print('d',d,'pairs',N,'invariant laws',len(allp))
    for r in sorted(res): print('  genuine',r[0],'local states',r[1],'common values',r[2],'sum-law',r[3])
for d in (2,4,6): run(d)
