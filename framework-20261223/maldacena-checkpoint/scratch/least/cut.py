from pysat.solvers import Cadical153
import itertools, sys, time
# step 204's demands, each can be left out. q-1 = 4 ways allowed. looks for a world of n things where the end of 204 fails
ALL=("left","right","nothing","first","second","itself","names","one")
def world(n,drop=(),q=5,start=True):
    use=[x for x in ALL if x not in drop]; nv=[0]
    def new(): nv[0]+=1; return nv[0]
    S=Cadical153(); add=S.add_clause; D=[[[new() for _ in range(q)] for _ in range(n)] for _ in range(n)]
    for i in range(n):
        for j in range(n): add(D[i][j]); [add([-a,-b]) for a,b in itertools.combinations(D[i][j],2)]
    orb=lambda s,t:'00' if s==t==0 else '0a' if s==0 else 'a0' if t==0 else 'aa' if s==t else 'ab'
    outs=lambda s,t:{'o':0} if s==t==0 else {'o':0,'a':s or t} if (s==0 or t==0 or s==t) else {'o':0,'s':s,'t':t}
    bad=[]
    for u in range(n):
        for v in range(n):
            if u==v and "itself" not in use: continue
            if n==1 and u!=v: continue
            Ms=[]
            for c in range(n):
                M=new(); Ms.append(M)
                for side,nm in ((0,"left"),(1,"right")):
                    if nm not in use: continue
                    E=(lambda a,w:D[a][w]) if side==0 else (lambda a,w:D[w][a]); R={}
                    for s,t in itertools.product(range(q),repeat=2):
                        if "names" in use:
                            o=orb(s,t); out=outs(s,t)
                            if o not in R: R[o]={k:new() for k in out}; add(list(R[o].values()))
                            for k,z in out.items():
                                for w in range(n): add([-M,-R[o][k],-E(u,w)[s],-E(v,w)[t],E(c,w)[z]])
                        else:
                            g=[new() for _ in range(q)]; add(g); [add([-a,-b]) for a,b in itertools.combinations(g,2)]
                            for z in range(q):
                                for w in range(n): add([-M,-g[z],-E(u,w)[s],-E(v,w)[t],E(c,w)[z]])
                if "nothing" in use: add([-M,-D[c][u][0],-D[c][v][0]])
                for x,nm in ((u,"first"),(v,"second")):
                    if nm in use:
                        for a,b in itertools.product(range(q),repeat=2): add([-M,-D[c][u][a],-D[x][u][a],-D[c][v][b],-D[x][v][b]])
                # chosen c is not the sum somewhere
                for w in range(n):
                    b=new(); add([-b,M]); add([-b,-D[u][v][0]]); bad.append(b)
                    for s,t in itertools.product(range(q),repeat=2):
                        want=(s or t) if (s==0 or t==0) else 0
                        add([-b,-D[u][w][s],-D[v][w][t],-D[c][w][want]])
            if "one" in use: add([D[u][v][0]]+Ms)
            else: add([D[u][v][0],D[v][u][0]]+Ms)
    if start: add([l for i in range(n) for j in range(n) for l in D[i][j][1:]])
    for i in range(n): b=new(); add([-b,-D[i][i][0]]); bad.append(b)
    for i in range(n):
        for j in range(n):
            for a in range(q): b=new(); add([-b,D[i][j][a]]); add([-b,-D[j][i][a]]); bad.append(b)
    for u,v,w in itertools.product(range(n),repeat=3):
        for a,c in itertools.permutations(range(1,q),2): b=new(); add([-b,D[u][w][a]]); add([-b,D[v][w][c]]); bad.append(b)
    add(bad); r=S.solve(); m=set(S.get_model()) if r else None; S.delete()
    return [[next(z for z in range(q) if D[i][j][z] in m) for j in range(n)] for i in range(n)] if r else None
def least(drop,nmax,limit):
    t0=time.time()
    for n in range(1,nmax+1):
        m=world(n,drop)
        if m: return f"FAILS with {n} things: {m}"
        if time.time()-t0>limit: return f"nothing found up to {n} things"
    return f"nothing found up to {nmax} things"
if __name__=="__main__":
    print("all asked:",least((),7,9),flush=True)
    for x in ALL: print("without",x,":",least((x,),7,9),flush=True)
