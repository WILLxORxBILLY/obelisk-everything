from finite import *
from pysat.solvers import Solver
from itertools import count
C=json.load(open('certificates/clique.json'))[0]
A=raw(6)
def prepare(sol,shape,n):
 k,h=shape[-2:]
 cs,vs,c=clauses(shape[:-1],True);v=vs[-1]
 sol.append_formula(cs)
 group={}
 for j,g in enumerate(C):
    group[g]=[next(c)for t in range(h)]
    sol.add_clause([group[g][j]])
    for i,z in enumerate(group[g]):
        if i!=j:sol.add_clause([-z])
 sym=defaultdict(dict)
 order=C+sorted((x for x in range(len(A)) if x not in C),key=lambda x:-A[x].bit_count())[:n]
 def am(l):
    if len(l)<10:
        for a,b in combinations(l,2):sol.add_clause([-a,-b])
        return
    z=l[0]
    for a in l[1:]:
        sol.add_clause([-z,-a]);b=next(c);sol.add_clause([-z,b]);sol.add_clause([-a,b]);z=b
 for j in order:
    u,x=parts[6][0][j]
    if not sym[x]:
        sym[x]=[[next(c)for _ in range(h)] for _ in range(k)]
        for r in sym[x]:am(r)
        for r in zip(*sym[x]):am(r)
    if j not in group:
        g=group[j]=[next(c) for _ in range(h)]
        sol.add_clause(g);am(g)
    for w,f in enumerate(v[u]):
        for y,z in enumerate(group[j]):
            b=sym[x][w][y]
            sol.add_clause([-f,-z,b]);sol.add_clause([-f,z,-b])
    for a in [i for i in group if j!=i and A[j]>>i&1]:
        for x,y in zip(group[a],group[j]):sol.add_clause([-x,-y])
 return vs,group,sym
caps=[[1,2,4,5,4,7],[1,6,5,6,4,6],[1,4,3,5,4,7],[2,5,4,4,3,7],[4,3,4,5,4,5],[3,4,3,3,3,6],[1,3,3,3,3,8,55]]
def test(cap):
    def build(s):
        if len(cap)==6:s.append_formula(clauses(cap))
        else:prepare(s,cap,630)
    f=Path('certificates/block'+''.join(map(str,cap))+'.json.gz')
    if '--generate' in sys.argv:
        with Solver(name='glucose4',with_proof=True) as sol:
            build(sol)
            assert not sol.solve()
            data=[list(map(int,t.split()[:-1])) for t in sol.get_proof() if not t.startswith('d')]
            f.write_bytes(gzip.compress(json.dumps(data,separators=(',',':')).encode(),mtime=0))
    data=json.loads(gzip.decompress(f.read_bytes()))
    assert data[-1]==[]
    # Independent checker, no search, no reliance on the generating solver.
    with Solver(name='minisat22') as check:
        build(check)
        for i,c in enumerate(data):
            assert all(type(x)==int and x!=0 for x in c)
            assert check.propagate(assumptions=[-x for x in c])[0] is False,(cap,i,c[:7])
            check.add_clause(c)
    print(cap,len(data),'RUP clauses verified by independent propagation',flush=True)
if __name__=='__main__':
    num=0
    for u in product(range(5),repeat=7):
        if sum(i*j for i,j in zip(u,[1,1,2,1,2,1,1]))!=4:continue
        d=[x+y for x,y in zip(u,[1,2,3,3,3,5,55])]
        if d[1:3]==[2,3]:continue
        assert any(all(x<=y for x,y in zip(d,cap)) for cap in caps),d
        num+=1
    print(num,'vectors covered')
    for i in range(len(caps)):
        if any(s.isdigit() for s in sys.argv[1:]) and str(i) not in sys.argv:continue
        test(caps[i])
