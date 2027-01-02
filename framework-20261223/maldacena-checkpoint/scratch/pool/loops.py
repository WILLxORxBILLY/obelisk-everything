"""Gluing 1: pieces on the edges of a graph, joined at vertices by the loop rule (product of the z's at a vertex = +1).
Each piece is the four-cell code: end = (copy of z, chi cell). On the used states an end has 3 levels:
z=empty: chi=0 ; z=line: chi=0 or 1. State of a line: (3|00>+4|11>)/5. Empty: 5|00>/5."""
import sys,time; from glue import *
A0=H([9/25,16/25])
G={"triangle":(3,[(0,1),(1,2),(2,0)]),"square":(4,[(0,1),(1,2),(2,3),(3,0)]),
   "square+diagonal":(4,[(0,1),(1,2),(2,3),(3,0),(0,2)]),"K4":(4,[(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)])}
def loops(nv,E):
    return [c for c in itertools.product((0,1),repeat=len(E)) if all(sum(c[i] for i,e in enumerate(E) if v in e)%2==0 for v in range(nv))]
def tensor(nv,E,A,cfg,gate=None):
    """V as DA x DB x k for the vertex set A"""
    slots=[(i,s) for i in range(len(E)) for s in(0,1)]
    a=[x for x in slots if E[x[0]][x[1]] in A]; b=[x for x in slots if x not in a]
    pa={x:3**i for i,x in enumerate(a)}; pb={x:3**i for i,x in enumerate(b)}
    T=np.zeros((3**len(a),3**len(b),len(cfg)))
    for k,c in enumerate(cfg):
        opts=[[(0,1.0)] if not on else [(1,.6),(2,.8)] for on in c]
        for ch in itertools.product(*opts):
            ia=ib=0; amp=1
            for i,(lev,w) in enumerate(ch):
                amp*=w
                for s in(0,1):
                    if (i,s) in pa: ia+=lev*pa[(i,s)]
                    else: ib+=lev*pb[(i,s)]
            T[ia,ib,k]+=amp
    return T
rng=np.random.default_rng(1)
if __name__=="__main__":
    for nm in sys.argv[1:]:
        nv,E=G[nm]; cfg=loops(nv,E); ok=True; worst=0; rows=[]; nb=0; t=time.time()
        for r in range(1,nv//2+1):
            for A in itertools.combinations(range(nv),r):
                if 2*r==nv and 0 not in A: continue
                T=tensor(nv,E,A,cfg); T=T[abs(T).sum((1,2))>0][:,abs(T).sum((0,2))>0]; cut=[i for i,e in enumerate(E) if (e[0] in A)!=(e[1] in A)]
                assert np.allclose(np.einsum('abk,abl->kl',T,T),np.eye(len(cfg)))
                res=analyse(T.astype(complex),rng)
                if res is None: ok=False; rows.append((A,"no two-sided recovery")); continue
                bl,err=res; worst=max(worst,err); vals=[]
                for Q,da,db,ar in bl:
                    # number of lines crossing the cut in this block (must be sharp)
                    wt=(abs(Q)**2).sum(1); ns={sum(cfg[k][i] for i in cut) for k in range(len(cfg)) if wt[k]>1e-8}
                    assert len(ns)==1; m=ns.pop(); vals.append((m,round(ar/A0,6))); nb+=1; ok&=abs(ar-m*A0)<1e-6
                rows.append((A,len(cut),sorted(set(vals))))
        print(f"{nm}: vertices {nv}, pieces {len(E)} ({4*len(E)} cells), loop states {len(cfg)}; every vertex cut: two-sided recovery and area = 0.9427 x lines crossing: {ok}; Harlow error {worst:.0e}; blocks {nb}; {time.time()-t:.0f}s")
        for x in rows: print("    cut",x[0],"pieces crossed",x[1],"(lines crossing, area/0.9427):",x[2] if len(x)>2 else "")
