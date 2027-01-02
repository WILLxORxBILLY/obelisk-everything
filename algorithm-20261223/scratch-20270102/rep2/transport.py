import itertools
def setup(m):
    n=2*m; V=list(range(1,2**n))
    B=lambda x,y:sum(((x>>(2*i))&1)*((y>>(2*i+1))&1)^((x>>(2*i+1))&1)*((y>>(2*i))&1) for i in range(m))%2
    T={a:{x:(x^a if B(x,a) else x) for x in V} for a in V}
    return V,B,T
def dichotomy(m):
    V,B,T=setup(m); allone=True
    for x,y in itertools.combinations(V,2):
        par={v:v for v in V}
        def f(a):
            while par[a]!=a: par[a]=par[par[a]]; a=par[a]
            return a
        par[f(x)]=f(y); changed=True
        while changed:
            changed=False
            blocks={}
            for v in V: blocks.setdefault(f(v),[]).append(v)
            for blk in blocks.values():
                for a in V:
                    imgs={f(T[a][v]) for v in blk}
                    if len(imgs)>1:
                        it=iter(imgs); r=next(it)
                        for o in it: par[f(o)]=f(r)
                        changed=True
        allone&= len({f(v) for v in V})==1
    return allone
def one_bit(m,full=True):
    V,B,T=setup(m)
    pos=[(a,b) for a in V for b in V if a<b and B(a,b)]; com=[(a,b) for a in V for b in V if a<b and not B(a,b)]
    def detects(M):
        for a,b in pos:
            if not any((T[b][T[a][x]] in M)!=(T[a][T[b][x]] in M) for x in V): return False
        return True
    def never_false(M):   # commuting pairs never give different bits
        return all((T[b][T[a][x]] in M)==(T[a][T[b][x]] in M) for a,b in com for x in V)
    construct={1<<(2*i) for i in range(m)}       # one basis direction from each coordinate pair, mutually perpendicular
    res={"positive":len(pos),"commuting":len(com),"construction works":detects(construct) and never_false(construct)}
    if full:
        res["any set of m-1 marks works"]=any(detects(set(M)) for M in itertools.combinations(V,m-1)) if m>1 else False
    return res
for m in (1,2,3): print("m =",m,"merging any pair under all turns merges everything:",dichotomy(m))
for m in (1,2): print("m =",m,one_bit(m))
print("m = 3",one_bit(3,full=False))
