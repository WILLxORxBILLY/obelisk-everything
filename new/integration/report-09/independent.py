"""Three independent checks. Explicit maps & permutations, subspace inversion, analytic leading coefficient."""
import json,sys
from fractions import Fraction as Q
from collections import Counter,defaultdict
from math import factorial,comb
from itertools import product
from pathlib import Path
def test(x,a):
    return sum(((x>>i)&1)*((a>>(i^1))&1) for i in range(6))%2
def load(N):
    return json.loads(Path('certificates/rank%d.json'%N).read_text())
def maps(N,horizon,dated=False):
    n=1<<N
    I=bytes(range(n))
    operators={a:bytes((x^a if test(x,a) else 0) for x in range(n))+bytes(256-n) for a in range(1,n)}
    actions={}; work=[I]; ids={I:0}
    for g in work:
        for a,op in operators.items():
            h=g.translate(op)
            if not any(h):continue
            if h not in ids:ids[h]=len(work);work.append(h)
            actions[ids[g],a]=ids[h]
    # All two-sided tests are packed as bit rows of output hits.
    hit=[sum(1<<a for a in operators if test(x,a)) for x in range(n)]
    def union(it):
        s=0
        for u in it:s|=u
        return s
    def pattern(g):
        return tuple(union(hit[g[x]] for x in range(n) if test(x,a)) for a in operators)
    assert len(set(map(pattern,work+[bytes(n)])))==len(work)+1
    W={0:1}
    # Allocate each demanded image when its argument is first born.
    records=[0]; positions=[[0]]+[[] for _ in work[1:]]
    tables={a:[] for a in operators}
    occ=Counter();head=0
    offsets=[0]*len(work)
    for t in range(1,horizon+1):
        z=load(N)['layers'][t-1]
        nxt=Counter()
        for (u,a),v in actions.items():
            if u in W:nxt[v]+=W[u]
        W=nxt
        assert sum(W.values())==z['words']
        assert Counter(W.values())==sum((Counter({int(x):y for x,y in row['counts'].items()}) for row in z['by_rank']),Counter())
        end=len(records)
        if dated:offsets=list(map(len,positions));occ.clear()
        for i in range(head,end):
            u=records[i]
            for a in operators:
                v=actions.get((u,a))
                if v is None:tables[a].append(-1);continue
                j=occ[a,v]+offsets[v];occ[a,v]+=1
                if len(positions[v])==j:
                    positions[v].append(len(records));records.append(v)
                tables[a].append(positions[v][j])
        head=end
        assert len(records)==z['dated' if dated else 'width']
        if dated:
            assert max(len(row)-offsets[i] for i,row in enumerate(positions))==z["dated_peak"]
            continue
        assert Counter(map(len,positions[1:]))-Counter({0:len(work)})==sum((Counter({int(x):y for x,y in row['slots'].items()}) for row in z['by_rank']),Counter())
    D=len(records)
    for a,p in tables.items():
        raw=[j for j in p if j>=0]
        assert len(raw)==len(set(raw))
        free=iter(sorted(set(range(D))-set(raw)))
        for i in range(len(p)):
            if p[i]<0:p[i]=next(free)
        p.extend(free)
        inv=[-1]*D
        for i,j in enumerate(p):inv[j]=i
        assert len(p)==D and min(inv)>=0
        for i,j in enumerate(p[:head]):
            assert inv[j]==i
            if (records[i],a) in actions:assert records[j]==actions[records[i],a]
    print(N,'literal maps',len(work),'horizon',horizon,'one permutation + checked inverse per actor, dimension',D)
    return tables,records,work
def invert(N):
    # Explicit RREF bases, independent of the join traversal. Sum powers of
    # the unrestricted incidence matrices with the subspace Moebius coefficients.
    from itertools import combinations
    n=1<<N
    T=10 if N==6 else 8
    counts=[[0]*n for _ in range(T)]
    flats=0
    for r in range(N+1):
        c=N-r
        mu=(-1)**c<<comb(c,2)
        for piv in combinations(range(N),r):
            slots=[(i,j) for i,p in enumerate(piv) for j in range(p+1,N) if j not in piv]
            for panel in product([0,1],repeat=len(slots)):
                rows=[1<<p for p in piv]
                for b,(i,j) in zip(panel,slots):rows[i]+=b<<j
                pts=[1]
                for a in rows:pts+=[x^a for x in pts]
                adj=[[x for x in pts if test(x,y)] for y in pts]
                f=[0]*n;f[1]=1
                for t in range(T):
                    nxt=[0]*n
                    for y,neighbors in zip(pts,adj):
                        val=sum(f[x] for x in neighbors)
                        counts[t][y]+=mu*val;nxt[y]=val
                    f=nxt
                flats+=1
    target=load(N)
    assert flats==target['subspaces']
    for row,l in zip(counts,target['layers']):
        assert not row[0]
        for y in range(1,n):
            assert row[y]==l['endpoints']['same' if y==1 else 'hit' if test(y,1) else 'silent']
    print(N,flats,'Mobius summands, all endpoints through',T,'verified')
def predicted(r,k):
    if r==1:return Q(1)
    if r==k:return (2**(r-2))*predicted(r-1,k-2)
    return Q((1<<(r-1))-1,2)*predicted(r-1,k)
def gaussian(n,k):
    s=Q(1)
    for i in range(k):s*=Q(2**n-2**i,2**k-2**i)
    assert s.denominator==1
    return int(s)
def type_count(N,r,k):
    # radical R isotropic; choose a nonsingular k-space of R^perp/R
    h=r-k
    def sp(m):
        s=1
        for i in range(2,m+1,2):s*=(2**i-1)*2**(i-1)
        return s
    iso=Q(1)
    for i in range(h):iso*=Q(2**(N-i)-2**i,2**h-2**i)
    m=N-2*h
    return int(iso)*sp(m)//(sp(k)*sp(m-k))
def sizes(N):
    total=0
    for r in range(1,N+1):
        norm=Counter();spaces=0
        for k in range(0,r+1,2):
            if 2*r-k>N:continue
            sub=type_count(N,r,k);spaces+=sub
            # nonzero lambda on W, excluding displacements with zero end restriction
            norm[str(predicted(r,k))]+=sub*((2**r-1)*2**r-(2**k-1)*2**(r-k))
        total+=sum(norm.values())
        assert spaces==gaussian(N,r)
        if N<=6:assert norm==load(N)['asymptotic'][r-1]['classes']
    print(N,'nonempty effects including identity',total+1,'leading',Q((2**N-1)**2,2*factorial(N))*predicted(N,N))
if __name__=='__main__':
    for N in [2,4,6]:invert(N)
    for N in range(2,13,2):sizes(N)
    maps(2,12)
    maps(4,8)
    maps(4,8,True)
