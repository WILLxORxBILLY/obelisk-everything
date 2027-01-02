import itertools
def B(u,v,m): return sum(((u>>2*i)&1)&((v>>2*i+1)&1) ^ ((u>>2*i+1)&1)&((v>>2*i)&1) for i in range(m))&1
def indep(vs):
    rows=[]
    for v in vs:
        for r in rows: v=min(v,v^r)
        if v==0: return False
        rows.append(v)
    return True
def chart(m):   # backtracking: 2m independent vectors, pairwise other
    V=range(1,1<<2*m)
    def go(c):
        if len(c)==2*m: return c
        for v in V:
            if (not c or v>c[-1]) and all(B(v,x,m) for x in c) and indep(c+[v]):
                r=go(c+[v])
                if r: return r
    return go([])
for m in (2,3): print(f"linked world, m={m}: a chart of {2*m} independent things, pairwise other:",chart(m))
# literal group of the six edge lifts on a chart of 4 anticommuting generators (all-positive K4), exact arithmetic
N=4
def mul(a,b):
    na,ca=a; nb,cb=b; out=[0]*16
    for s in range(16):
        if not ca[s]: continue
        for t in range(16):
            if not cb[t]: continue
            sg=0
            for i in range(N):
                if t>>i&1:
                    for j in range(i+1,N):
                        if s>>j&1: sg^=1
            out[s^t]+=(-1 if sg else 1)*ca[s]*cb[t]
    n=na+nb
    while n>=2 and all(c%2==0 for c in out): out=[c//2 for c in out]; n-=2
    return (n,tuple(out))
gen=lambda s: (0,tuple(1 if k==s else 0 for k in range(16)))
lifts=[(1,tuple(1 if k in (1<<i,1<<j) else 0 for k in range(16))) for i,j in itertools.combinations(range(N),2)]
one=(0,tuple(1 if k==0 else 0 for k in range(16)))
G={one}; fr=[one]
while fr:
    nx=[]
    for x in fr:
        for u in lifts:
            y=mul(x,u)
            if y not in G: G.add(y); nx.append(y)
    fr=nx
def inv_conj(x,g):  # x g x^-1, with x^-1 = reverse = x* for products of the self-inverse lifts: compute x^-1 by search in G
    return None
# inverses: find y with x*y = 1
Gl=list(G); inv={x:next(y for y in Gl if mul(x,y)==one) for x in Gl}
acts=set(tuple(mul(mul(x,gen(1<<k)),inv[x]) for k in range(N)) for x in Gl)
print(f"chart of 4 (all six contacts): literal effects {len(G)}, signed actions {len(acts)}; kernel size {len(G)//len(acts)}")
