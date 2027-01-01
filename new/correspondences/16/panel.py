import sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from core import *
pairs=list(combinations(range(9),2))
def gram(V):return sum(hit(V[i],V[j])<<k for k,(i,j) in enumerate(pairs))
def steps(V):
 g=gram(V)
 for i,j in product(range(9),repeat=2):
    if hit(V[i],V[j]):
        U=V.copy();move(U,i,j)
        yield (i,j),g^gram(U)
def data(w):
 V=w['start'].copy();a=w['a']
 first=dict(steps(V));d=first[a,7];move(V,a,7)
 return d,[first,dict(steps(V))]
def bans(row):
 d,ds=row
 return {d}|{r^s for e in ds for ij,r in e.items() if ij!=next(i for i,v in ds[0].items() if v==d) for s in (0,d)}
def sig(v,M):return sum(((v&m).bit_count()&1)<<j for j,m in enumerate(M))
W=json.load(open(os.path.join(os.path.dirname(__file__),'windows.json')))
rows=list(map(data,W))
if __name__=='__main__':
 from pysat.solvers import Solver
 def solve(vals,k):
    vs=sorted(vals,key=lambda v:(v.bit_count(),v))
    solver=Solver(name='cadical195')
    assert vs[0]
    end=36*k;memo={}
    def parity(v,b):
        nonlocal end
        if not v&(v-1):return v.bit_length()+36*b
        if (v,b) in memo:return memo[v,b]
        x=parity(v&-v,b);y=parity(v&(v-1),b);end+=1
        for a,c in product((1,-1),repeat=2):solver.add_clause([a*x,c*y,-a*c*end])
        memo[v,b]=end
        return end
    for i,v in enumerate(vs):
        t=[parity(v,b) for b in range(k)]
        solver.add_clause(t)
        for x in t[i+1:]:solver.add_clause([-x])
    for i in range(k):
        for b in range(i+1,k):solver.add_clause([-parity(vs[0],b)])
    print(len(vs),k,flush=True)
    if not solver.solve():return
    yes=set(solver.get_model())
    M=[sum(1<<i for i in range(36) if 36*b+i+1 in yes) for b in range(k)]
    assert all(sig(v,M) for v in vs)
    return M
 if len(sys.argv)==1:
    ms=[solve(bans(row),3) for row in rows];print(ms.count(None));json.dump(ms,open('masks.json','w'))
 else:
    print(solve(set.union(*(bans(row)for w,row in zip(W,rows) if w['tag'] in sys.argv[1])),int(sys.argv[2])))
