"""Unlabelled enumeration at a saving threshold. Each row stores parents, savings, excess."""
from fractions import Fraction as F
from collections import Counter

def neighbors13(par):
    adj=[set() for _ in par]
    for i,p in enumerate(par):
        if p>=0:adj[i].add(p);adj[p].add(i)
    return adj

def components13(adj,vertices):
    remaining=set(vertices)
    while remaining:
        x=min(remaining)
        todo=[x];remaining.remove(x)
        for u in todo:
            for y in adj[u]:
                if y in remaining:remaining.remove(y);todo.append(y)
        yield set(todo)

def code13(row):
    """Canonical unrooted colored forest key by rooting at each possible vertex."""
    par,sv,ex=row
    adj=neighbors13(par)
    def encode(v,prev):
        return sv[v],ex[v],tuple(sorted(encode(a,v) for a in adj[v] if a!=prev))
    return tuple(sorted(min(encode(x,-1) for x in c) for c in components13(adj,range(len(par)))))

def structural13(row,r,v):
    par,sv,ex=row
    adj=neighbors13(par)
    for i,(s,h) in enumerate(zip(sv,ex)):
        if len(adj[i])>(r-1)*s+1+h or v*s>1+h:return False
        if h:
            m=sum(ex[x]==0 for x in adj[i])
            if m>5*(1+h):return False
            if h==1:
                if m>{1:5,2:6,3:5}[s]:return False
                if v>F(4,5):
                    b=sum(any(ex[y]==0 for y in adj[x]-{i}) for x in adj[i] if ex[x]==0)
                    if m>3 or (s==2 and (b>1 or (v>F(22,25) and b) or (v>F(9,10) and m>2))):return False
    for piece in components13(adj,[i for i,h in enumerate(ex) if not h]):
        if v>F(4,5) and len(piece)>2:return False
        forks=[]
        for i in piece:
            d=len(adj[i]&piece)
            if d>3:return False
            if d==3:forks.append(i)
        if not forks:continue
        if v>F(2,3):return False
        if len(forks)>1:
            if r!=3 or len(forks)!=2 or forks[0] not in adj[forks[1]] or len(piece)!=6:return False
        else:
            u=forks[0]
            a,b,c=sorted([len(z) for z in components13(adj,piece-{u})],reverse=True)
            if b>2 or a>(2 if r==3 else 10):return False
    return True

def diagrams13(k,j,r,v=F(636,1000)):
    """Necessary list at an optimum >= v. Use .636 for an unconditional list."""
    if r<3 or not 1<=j<=k or not F(636,1000)<=v<=1:raise ValueError
    db=[{} for _ in range(k+1)]
    db[0][()]=((),(),())
    for t in range(k):
        for par,sv,ex in db[t].values():
            unused=j-par.count(-1)-sum(ex)
            for p in range(-1,len(par)):
                for h in range(unused+1-int(p<0)):
                    for s in range(1,min(k-t,int((1+h)/v))+1):
                        row=par+(p,),sv+(s,),ex+(h,)
                        if structural13(row,r,v):db[t+s].setdefault(code13(row),row)
        db[t].clear()
    return db[k]

def compile13(row,r):
    par,sv,ex=row
    adj=neighbors13(par)
    for c in components13(adj,range(len(par))):
        ids=sorted(c)
        d=[(r-1)*sv[v]+1+ex[v] for v in ids]
        yield dict(parents=tuple(ids.index(par[v]) for v in ids[1:]),
                   degree=tuple(d),savings=tuple(sv[v] for v in ids),
                   leaves=tuple(x-len(adj[v]) for v,x in zip(ids,d)))

def search13(k,j,r,p):
    """Exact fallback on the bounded list with the compressed complex solver of 11."""
    import z3
    from price import decision as tree_solver
    v=1/(1-p)-r+1
    for row in diagrams13(k,j,r,max(F(636,1000),v)).values():
        for t in compile13(row,r):
            if len(t['degree'])==1:continue
            state=tree_solver(t,p).check()
            if state==z3.unknown:raise RuntimeError('solver returned unknown')
            if state==z3.unsat:break
        else:return True
    return False
