from pysat.solvers import Cadical153
import itertools, sys, time
def model(n,right=False,want="oneway",start=True,time_limit=None):
    nv=[0]
    def new(): nv[0]+=1; return nv[0]
    D=[[new() for _ in range(n)] for _ in range(n)]; S=Cadical153(); add=S.add_clause
    if start: add([-D[0][0]]); add([-D[1][1]]); add([D[0][1]]); add([D[1][0]])
    for i in range(n): add([-D[i][i]])   # forced (step 196)
    lit=lambda l,v: l if v else -l
    for u in range(n):
        for v in range(n):
            if u==v: continue
            Ms=[]
            for c in range(n):
                M=new(); Ms.append(M)
                for side in ((0,1) if right else (0,)):
                    E=(lambda a,w:D[a][w]) if side==0 else (lambda a,w:D[w][a])
                    g={r:new() for r in itertools.product((0,1),repeat=2)}
                    for w in range(n):
                        for r in g:
                            pre=[-M,-lit(E(u,w),r[0]),-lit(E(v,w),r[1])]; add(pre+[-E(c,w),g[r]]); add(pre+[E(c,w),-g[r]])
                add([-M,D[c][u],D[c][v]])
                for s in (u,v):
                    for a,b in itertools.product((0,1),repeat=2): add([-M,-lit(D[c][u],a),-lit(D[s][u],a),-lit(D[c][v],b),-lit(D[s][v],b)])
            add([-D[u][v]]+Ms)
    if want=="oneway": 
        bad=[]
        for i in range(n):
            for j in range(n):
                if i!=j: b=new(); add([-b,D[i][j]]); add([-b,-D[j][i]]); bad.append(b)
        add(bad)
    r=S.solve_limited(expect_interrupt=False) if False else S.solve()
    m=set(S.get_model()) if r else None; S.delete()
    return [[int(D[i][j] in m) for j in range(n)] for i in range(n)] if r else None
if __name__=="__main__":
    right=sys.argv[1]=="both"
    for n in map(int,sys.argv[2:]):
        t=time.time(); m=model(n,right); print(("both sides" if right else "left side only"),n,"things, two-way start, one way somewhere:", "NONE" if m is None else m,round(time.time()-t,1),flush=True)
        if m: break
