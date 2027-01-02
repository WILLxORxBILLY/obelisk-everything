"""Generate every signed context and the optimal classical certificate from the native bank."""
import itertools as it,json,functools,operator,sys
from pathlib import Path
from collections import Counter
import numpy as np
from native import bil,q,fmt,run,logs,put,J
A=json.loads(Path('data/native.json').read_text())['roster']
V=range(256)
def eta(x,y):
    return ((x&y).bit_count()+sum((m&y&((1<<i)-1)).bit_count() for i,m in enumerate(J)if x>>i&1))%2
def span(X):return sorted({functools.reduce(operator.xor,t,0)for t in it.product(*((0,x)for x in X))})
def perp(X):return [x for x in V if not any(bil(x,a) for a in X)]
def singular(X):return [x for x in X if x and not q(x)]
def sign(x):return (-1)**int(x)
def scalar(x,y,z):
    assert x^y==z and not bil(x,y) and not q(z)
    return sign(eta(x,y))
def matrix_search():
    # Conditional on two rows, the third is optimized coordinatewise.
    s=np.zeros((1024,5,5),dtype=np.int64)
    for i,(a,b) in enumerate(edges):
        s[:,a,b]=1-2*((np.arange(1024)>>i)%2)
        s[:,b,a]=-s[:,a,b]
    def bracket(x,y):return s[x]@s[y]-s[y]@s[x]
    W=np.array([abs(bracket(x,slice(None))).sum((1,2))//2 for x in range(1024)])
    assert W.max()==36
    def cliques(part,opts):
        if len(part)==4:yield part;return
        for x in opts:yield from cliques(part+[x],[y for y in opts if y>x and W[x,y]==36])
    def scores(x,y):return -(s*bracket(x,y)).sum((1,2))//2
    for star in cliques([],range(512)):
        rest=[np.flatnonzero(scores(x,y)==36) for x,y in it.combinations(star,2)]
        for t in it.product(*rest):
            rows=star+list(map(int,t))
            if all(scores(rows[i],rows[j])[rows[k]]==36 for i,j,k in triples):
                return rows,dict(sorted(Counter(W.ravel().tolist()).items()))
    raise AssertionError
edges=list(it.combinations(range(5),2))
triples=[[edges.index(e) for e in it.combinations(t,2)]for t in it.combinations(range(5),3)]
P=next(t for t in it.combinations(A,2) if bil(*t))
pair=next(t for t in it.combinations(singular(perp(P)),2) if bil(*t))
U=span(P+pair);W=perp(U)
L,R=map(singular,[U,W])
assert len(L)==len(R)==5 and set(U)&set(W)=={0}
for points in (L,R):
    assert all(bil(points[i],points[j]) for i,j in edges)
local={u^v for u,v in it.product([0]+L,[0]+R)}
def e(p,i):a,b=edges[i];return p[a]^p[b]
grid=[[e(L,i)^e(R,j) for j in range(10)] for i in range(10)]
def twist(p,i):a,b=edges[i];return eta(p[a],p[b])
gauge={grid[i][j]:sign(twist(L,i)^twist(R,j)^eta(e(L,i),e(R,j)))for i,j in it.product(range(10),repeat=2)}
assert len(gauge)==100 and set(gauge)==set(singular(V))-local
rows,hist=matrix_search()
bob={g:gauge[g]*sign((rows[i]>>j)&1)for i,row in enumerate(grid)for j,g in enumerate(row)}
lines=[]
for i,t in enumerate(triples):
    for j,u in enumerate(triples):
        square=[]
        for perm in it.permutations(range(3)):
            gs=[grid[x][u[y]]for x,y in zip(t,perm)]
            phase=scalar(*gs)
            orientation=sign(sum(a>b for a,b in it.combinations(perm,2)))
            assert phase==orientation*functools.reduce(operator.mul,map(gauge.get,gs))
            alice=list(map(bob.get,gs))
            bad=functools.reduce(operator.mul,alice)!=phase
            if bad:alice[0]*=-1
            assert functools.reduce(operator.mul,alice)==phase
            square.append(dict(left=i,right=j,g=gs,phase=phase,perm=perm,alice=alice,loss=int(bad)))
        assert sum(l['loss'] for l in square) in (1,3)
        lines+=square
assert len({tuple(sorted(l['g']))for l in lines})==600
assert {sum(l['loss']for l in lines if l[k]==i)for k in ('left','right')for i in range(10)}=={12}
assert sum(a!=bob[g] for l in lines for a,g in zip(l['alice'],l['g']))==120
# Find the lexicographically first pair of triangles by sorted actor masks.
def first(p):return min(sorted(e(p,i)for i in t)for t in triples)
a,c=first(L),first(R)
pin=[[a[(i+j)%3]^c[(i+2*j)%3] for j in range(3)]for i in range(3)]
pinIDs=[next(i for i,l in enumerate(lines)if set(l['g'])==set(t))for t in pin+list(zip(*pin))]
print('cells',L,R,'first',a,c,pin,pinIDs,'bad',sum(l['loss']for l in lines))
# Exact localization. Signed action of (1+J_a)/sqrt(2).
F=np.array([[x^a if bil(a,x) else x for x in V]for a in A],dtype=np.int64)
sg=np.array([[sign(bil(a,x)*eta(a,x))for x in V]for a in A])
loc=np.array([x in local for x in V])
one=loc[F]
assert {int(one[:,x].sum())for x in gauge}=={16}
duos=F[None,:,:].take(F,axis=2)[0].transpose(1,0,2).reshape((-1,256))
counts=Counter()
settings={}
for idx,l in enumerate(lines):
    g=l['g']
    assert not one[:,g].all(axis=1).any()
    good=np.flatnonzero(loc[duos[:,g]].all(axis=1))
    assert len(good)==72
    for val in good:counts[int(val)]+=1
    a,b=divmod(int(good[0]),len(A))
    y=F[a,g];z=F[b,y]
    h=sg[a,g]*sg[b,y]
    assert np.array_equal(z,duos[good[0],g]) and set(z)&set(L) and set(z)&set(R)
    assert scalar(*map(int,z))*h.prod()==l['phase']
    l.update(word=[A[a],A[b]],dest=z.tolist(),corr=h.tolist())
for x in sorted(gauge):
    a=int(np.flatnonzero(one[:,x])[0])
    settings[x]=[A[a],int(F[a,x]),int(sg[a,x])]
print('winning',rows,'words',Counter(counts.values()),'pin phases',[lines[i]['phase'] for i in pinIDs])
# Minimal collision repair for the common decision table. Given line, can we forget slot?
inc=[(i,k,l['g'][k],int(l['alice'][k]<0),int(bob[l['g'][k]]<0))for i,l in enumerate(lines)for k in range(3)]
def check():
    code=['model Incidence { case '+str(len(inc))+' }']
    for j,n in enumerate(['lid','slot','grade','local','common']):
        code.append('read '+n+' = '+fmt(r[j]for r in inc))
    code+=['read mismatch = other(local,common)','refute covers(grade,local)','prove covers(grade,common)',
        'refute covers(grade,mismatch)','prove covers([grade,mismatch],local)','prove derive([common,mismatch],local)',
        'prove covers([lid,slot],grade)','refute covers(lid,grade)']
    g=next(x for x in sorted(gauge)if len({a for _,_,y,a,_ in inc if x==y})>1)
    code+=[f'prove force(grade,{g},local,"free")']
    run('Incidence',code)
    return g
g=check()
out=dict(L=L,R=R,edges=edges,triples=triples,grid=grid,gauge=gauge,pin=pin,pinIDs=pinIDs,
    hist=hist,rows=rows,bob=bob,single=settings,wordCoverage=sorted(Counter(counts.values()).items()),
    lines=lines,split=g,logs=logs)
put('data/atlas.json',json.dumps(out,sort_keys=True,separators=(',',':'))+'\n')
