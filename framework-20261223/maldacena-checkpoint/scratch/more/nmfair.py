from pysat.solvers import Cadical153
import itertools, sys, time
# own rule for each pair and side; each rule stays the same when the ways change places. new to both; a thing with itself makes too. start: 0 and 1 other to each other in way 1, both ways, silent to themselves
def world(n,q,need=(1,2),start=True,pin=None,selfmake=True,give=False,new_=True,forbid=None,uneven=False):
    nv=[0]
    def new(): nv[0]+=1; return nv[0]
    S=Cadical153(); add=S.add_clause; D=[[[new() for _ in range(q)] for _ in range(n)] for _ in range(n)]
    for i in range(n):
        for j in range(n): add(D[i][j]); [add([-a,-b]) for a,b in itertools.combinations(D[i][j],2)]
    if start: add([D[0][0][0]]); add([D[1][1][0]]); add([D[0][1][1]]); add([D[1][0][1]])
    ways=range(1,q); other=lambda a:3-a; third=lambda a,b:6-a-b
    def outs(s,t):   # what a rule without names may give
        if s==0 and t==0: return {'o':0} if q>2 else {'o':0,'x':1}
        if s==0 or t==0:
            a=s or t; r={'o':0,'a':a}; 
            if q==3: r['y']=other(a)
            return r
        if s==t:
            r={'o':0,'a':s}
            if q==3: r['y']=other(s)
            return r
        r={'o':0,'s':s,'t':t}
        if q==4: r['z']=third(s,t)
        return r
    orb=lambda s,t:'00' if s==t==0 else '0a' if s==0 else 'a0' if t==0 else 'aa' if s==t else 'ab'
    for u in range(n):
        for v in range(n):
            if u==v and not selfmake: continue
            Ms=[]
            for c in range(n):
                M=new(); Ms.append(M)
                for side in (0,1):
                    E=(lambda a,w:D[a][w]) if side==0 else (lambda a,w:D[w][a]); R={}
                    for s,t in itertools.product(range(q),repeat=2):
                        o=orb(s,t); out=outs(s,t)
                        if o=='ab': out={k:z for k,z in out.items() if k in 'oz'}
                        if o=='a0': o='0a'
                        if o not in R: R[o]={k:new() for k in out}; add(list(R[o].values()))
                        for k,z in out.items():
                            for w in range(n): add([-M,-R[o][k],-E(u,w)[s],-E(v,w)[t],E(c,w)[z]])
                add([-M,-D[c][u][0],-D[c][v][0]])
                if new_:
                    for x in (u,v):
                        for a,b in itertools.product(range(q),repeat=2): add([-M,-D[c][u][a],-D[x][u][a],-D[c][v][b],-D[x][v][b]])
            add([D[u][v][0]]+Ms)
    for z in need: add([D[i][j][z] for i in range(n) for j in range(n)])
    for i in range(1,n): add([D[i][j][z] for j in range(i) for z in ways]+[D[j][i][z] for j in range(i) for z in ways])
    if uneven: add([l for l in []]) if False else None
    if uneven:
        bad=[]
        for i in range(n):
            for j in range(n):
                for a in range(q): b=new(); add([-b,D[i][j][a]]); add([-b,-D[j][i][a]]); bad.append(b)
        add(bad)
    r=S.solve(); m=set(S.get_model()) if r else None; S.delete()
    return [[next(z for z in range(q) if D[i][j][z] in m) for j in range(n)] for i in range(n)] if r else None
if __name__=="__main__":
    q=int(sys.argv[1])
    for n in map(int,sys.argv[2:]):
        t=time.time(); m=world(n,q); print(q-1,"ways allowed,",n,"linked things, two of them used:", "none" if m is None else m,round(time.time()-t,1),flush=True)
        if m: break
