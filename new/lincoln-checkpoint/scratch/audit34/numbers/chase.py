# one-way world, u->v, u->w, v->w (nobody else known). t=(1,0,0,t11). Types: (row as function of (Du?,Dv?,Dw?), column (Du.,Dv.,Dw.)). Look for the shortest contradiction.
import itertools,sys
V=list(itertools.product((0,1),repeat=3)); idx={v:i for i,v in enumerate(V)}
def fun(k): return tuple(v[k] for v in V)
def D(X,Y): return X[0][idx[Y[1]]]
def run(t11,start,maxmk):
    t=lambda a,b: 1 if (a,b)==(0,0) else (t11 if (a,b)==(1,1) else 0)
    def ok(S):
        for i,(n,X) in enumerate(S):
            if D(X,X): return False
            for m,Y in S[:i]:
                if D(X,Y) and D(Y,X): return False
        return True
    def dfs(S,depth,trace):
        # returns proof tree or None
        if not ok(S): return 'x'
        if depth==0: return None
        for (a,X),(b,Y) in itertools.product(S,S):
            if D(X,Y):
                f=tuple(t(p,q) for p,q in zip(X[0],Y[0]))
                if any(Z[0]==f for _,Z in S): continue
                name='[%s,%s]'%(a,b)
                kids=[]; good=True; live=[c for c in V if ok(S+[(name,(f,c))])]
                if len(live)>2 : continue
                for c in live:
                    r=dfs(S+[(name,(f,c))],depth-1,trace)
                    if r is None: good=False;break
                    kids.append((c,r))
                if good: return (name,kids)
        return None
    for d in range(1,maxmk+1):
        r=dfs(start,d,[])
        if r: return d,r
    return None
u=(fun(0),(0,0,0)); v=(fun(1),(1,0,0)); w=(fun(2),(1,1,0))
for t11 in (0,1): print('t11 =',t11,run(t11,[('u',u),('v',v),('w',w)],4))
