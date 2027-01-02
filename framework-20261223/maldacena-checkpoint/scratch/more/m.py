from pysat.solvers import Cadical153
import itertools, sys, time
# n things, answers 0..q-1, 0 = what a thing gives itself (nothing other to itself is NOT asked, only for the start). own rule per pair and side.
def world(n,q,need=(2,),start=True,linked=True,sym=False,extra=None,meet=None):
    nv=[0]
    def new(): nv[0]+=1; return nv[0]
    S=Cadical153(); add=S.add_clause; D=[[[new() for _ in range(q)] for _ in range(n)] for _ in range(n)]
    for i in range(n):
        for j in range(n):
            add(D[i][j]); [add([-a,-b]) for a,b in itertools.combinations(D[i][j],2)]
            if sym and i<j: [add([-D[i][j][a],D[j][i][a]]) for a in range(q)]
    if start: add([D[0][0][0]]); add([D[1][1][0]]); add([D[0][1][1]]); add([D[1][0][1]])
    for u in range(n):
        for v in range(n):
            Ms=[]
            for c in range(n):
                M=new(); Ms.append(M)
                for side in (0,1):
                    E=(lambda a,w:D[a][w]) if side==0 else (lambda a,w:D[w][a])
                    g={r:[new() for _ in range(q)] for r in itertools.product(range(q),repeat=2)}
                    for w in range(n):
                        for r in g:
                            for z in range(q): add([-M,-E(u,w)[r[0]],-E(v,w)[r[1]],-E(c,w)[z],g[r][z]])
                    for r in g: [add([-a,-b]) for a,b in itertools.combinations(g[r],2)]
                add([-M,-D[c][u][0],-D[c][v][0]])
                for s in (u,v):
                    for a,b in itertools.product(range(q),repeat=2): add([-M,-D[c][u][a],-D[s][u][a],-D[c][v][b],-D[s][v][b]])
            add([D[u][v][0]]+Ms)
    for z in need: add([D[i][j][z] for i in range(n) for j in range(n)])
    if linked:   # every thing but 0 is linked to an earlier one
        for i in range(1,n): add([-D[i][j][0] for j in range(i)]) if False else add([D[i][j][z] for j in range(i) for z in range(1,q)]+[D[j][i][z] for j in range(i) for z in range(1,q)])
    if extra: extra(S,D,new)
    r=S.solve(); m=set(S.get_model()) if r else None; S.delete()
    return [[next(z for z in range(q) if D[i][j][z] in m) for j in range(n)] for i in range(n)] if r else None
if __name__=="__main__":
    q=int(sys.argv[1]); need=tuple(range(1,q))
    for n in map(int,sys.argv[2:]):
        t=time.time(); m=world(n,q,need); print(q,"answers,",n,"linked things, all answers used:", "none" if m is None else m,round(time.time()-t,1),flush=True)
        if m: break
