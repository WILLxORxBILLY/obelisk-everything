from form17 import *
from itertools import count
def clauses(shape,detail=False):
 cs=[];c=count(1)
 prev=[[next(c)]];vs=[]
 cs.append(prev[0])
 def one(x):
    cs.extend([[-i,-j] for i,j in combinations(x,2)])
 for i,d in enumerate(shape):
    e,gs=parts[i]
    n=len(prev[0])
    new=[[next(c) for _ in range(d)] for _ in e]
    for row in new:one(row);cs.append(row)
    for g in set(tuple(sorted(g)) for g in gs):
        for x in zip(*(new[u] for u in g)):one(x)
    if gs:
        for j,u in enumerate(sorted(max(gs,key=len))):cs.append([new[u][j]])
    T={}
    for j,(u,x) in enumerate(e):
        if x not in T:
            t=T[x]=[[next(c) for _ in range(d)] for _ in range(n)]
            for r in t:one(r)
            for r in zip(*t):one(r)
        for a,h in enumerate(prev[u]):
            for b,k in enumerate(new[j]):
                z=T[x][a][b]
                cs.extend([[-h,-k,z],[-h,k,-z]])
    vs.append(new);prev=new
 return (cs,vs,c) if detail else cs
def generate(cs):
 from pysat.solvers import Solver
 with Solver(name='glucose4',bootstrap_with=cs,with_proof=True) as s:
    assert s.solve() is False
    return [list(map(int,r.split()[:-1])) for r in s.get_proof() if not r.startswith('d')]

def verify(cs,proof):
    # Two watched literals. Only clauses already proved are available.
    watches=defaultdict(list);units=[]
    def install(c):
        assert all(type(x)==int and x for x in c)
        c=list(dict.fromkeys(c))
        if len(c)==1:units.append(c[0])
        elif c:
            watches[c[0]].append(c);watches[c[1]].append(c)
    for row in cs:install(row)
    def conflict(c):
        todo=units+[-v for v in c];fixed=set()
        while todo:
            x=todo.pop()
            if -x in fixed:return True
            if x in fixed:continue
            fixed.add(x);ws=watches[-x]
            for i in range(len(ws)-1,-1,-1):
                row=ws[i]
                if row[1]==-x:row[0],row[1]=row[1],row[0]
                assert row[0]==-x
                if row[1] in fixed:continue
                for j in range(2,len(row)):
                    if -row[j] not in fixed:
                        row[0],row[j]=row[j],row[0]
                        ws[i]=ws[-1];ws.pop();watches[row[0]].append(row)
                        break
                else:
                    if -row[1] in fixed:return True
                    todo.append(row[1])
        return False
    for i,row in enumerate(proof):
        assert conflict(row),i
        install(row)
    assert proof[-1]==[]

if __name__=='__main__':
 for shape in json.load(open('certificates/orthogonal.json'))['survivors']:
    cs=clauses(shape);name='rup'+''.join(map(str,shape))
    if '--generate' in sys.argv:exact(name,generate(cs))
    proof=json.loads(gzip.decompress(Path('certificates/'+name+'.json.gz').read_bytes()))
    verify(cs,proof)
    print(shape,len(cs),'clauses',len(proof),'reverse unit propagation steps ending in contradiction')
