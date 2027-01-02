from pysat.solvers import Cadical153
import itertools, sys, time
def world(n,q,need=(),linked=True,alike=True,bothsides=True,sym=False,last_only=False,extra=None):
    nv=[0]
    def new(): nv[0]+=1; return nv[0]
    S=Cadical153(); add=S.add_clause; D=[[[new() for _ in range(q)] for _ in range(n)] for _ in range(n)]
    for i in range(n):
        add([D[i][i][0]])
        for j in range(n):
            add(D[i][j]); [add([-a,-b]) for a,b in itertools.combinations(D[i][j],2)]
            if sym and i<j: [add([-D[i][j][a],D[j][i][a]]) for a in range(q)]
    add([D[0][1][1]])
    for u in range(n):
        for v in range(n):
            if u==v: continue
            Ms=[]
            for c in range(n):
                M=new(); Ms.append(M)
                for w in range(n):
                    for z in range(q):
                        add([-M,-D[v][w][0],-D[u][w][z],D[c][w][z]]); add([-M,-D[w][u][0],-D[w][v][z],D[w][c][z]])   # a silent maker changes nothing (two clauses)
                if alike:
                    for side in (0,1):
                        E=(lambda a,w:D[a][w]) if side==0 else (lambda a,w:D[w][a])
                        g={r:[new() for _ in range(q)] for r in itertools.product(range(q),repeat=2)}
                        for w in range(n):
                            for r in g:
                                for z in range(q): add([-M,-E(u,w)[r[0]],-E(v,w)[r[1]],-E(c,w)[z],g[r][z]])
                        for r in g: [add([-a,-b]) for a,b in itertools.combinations(g[r],2)]
            add([D[u][v][0]]+Ms)
    for z in need: add([D[i][j][z] for i in range(n) for j in range(n)])
    if linked:
        for i in range(1,n): add([D[i][j][z] for j in range(i) for z in range(1,q)]+[D[j][i][z] for j in range(i) for z in range(1,q)])
    if extra: extra(S,D,new)
    r=S.solve(); m=set(S.get_model()) if r else None; S.delete()
    return [[next(z for z in range(q) if D[i][j][z] in m) for j in range(n)] for i in range(n)] if r else None
if __name__=="__main__":
    q=int(sys.argv[1]); need=tuple(range(1,q))
    for n in map(int,sys.argv[2:]):
        t=time.time(); m=world(n,q,need,sym="sym" in sys.argv[0]); print(q,"answers,",n,"linked things, all used:", "none" if m is None else m,round(time.time()-t,1),flush=True)
        if m: break
