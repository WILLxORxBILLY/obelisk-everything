"""Independent exact audit for Observer 53. Python standard library, no saved graph input."""
from collections import Counter, defaultdict
from itertools import combinations
from math import factorial, comb

R = range(8)
E = tuple(1 << i for i in R)
U = (14,13,11,7,16,32,64,128)
ROWS = (22,41,73,134,97,146,148,104)
def B(x,y):
    return sum((row & y).bit_count() for i,row in enumerate(ROWS) if x >> i & 1) % 2
def gram(v):
    return tuple(sum(B(x,y)<<j for j,y in enumerate(v)) for x in v)
def turn(v,i,j):
    assert B(v[i],v[j])
    return v[:j]+(v[i]^v[j],)+v[j+1:]
def play(v,w):
    for i,j in w:
        v=turn(v,i,j)
    return v
def parse(s):return tuple(tuple(map(int,e)) for e in s.split())
def show(w):return ' '.join(str(x)+str(y) for x,y in w)
def hits(m):
    return [(i,j) for i,a in enumerate(m) for j in range(len(m)) if a>>j&1]
def write(m,i,j):
    assert m[i]>>j&1
    z=m[i]^(1<<j)
    return tuple(a^(z if k==j else 1<<j if z>>k&1 else 0) for k,a in enumerate(m))
def distances(m):
    def row(x):
        q=[x]
        d={x:0}
        for k in q:
            for y in R:
                if m[k]>>y&1 and y not in d:
                    d[y]=d[k]+1
                    q.append(y)
        return tuple(d[i] for i in R)
    return tuple(row(x) for x in R)
def profile(m):
    a=[1]*8
    vectors=[]
    for _ in R:
        a=[sum(a[k] for k in R if t>>k&1) for t in m]
        vectors.append(a)
    return tuple(zip(*vectors))
def matches(m,t,colors,labels):
    candidates=[[i for i in R if labels[i]==c] for c in colors]
    def rec(p):
        k=len(p)
        if k==8:
            yield p
            return
        for j in candidates[k]:
            if j not in p and all(((m[k]>>i)^(t[j]>>r))&1==0 for i,r in enumerate(p)):
                yield from rec(p+(j,))
    yield from rec(())
def invert(p):return tuple(p.index(i) for i in R)

# Each arc stores the permutation from the new literal table to its representative.
# We enumerate abstract positive successors only to bound every possible actual trace.
def census():
    reps,labels,arcs=[],[],[]
    bucket=defaultdict(list)
    def place(m):
        c=profile(m)
        k=tuple(sorted(c))
        for i in bucket[k]:
            p=next(matches(m,reps[i],c,labels[i]),None)
            if p is not None:return i,p
        i=len(reps)
        bucket[k].append(i)
        reps.append(m);labels.append(c)
        return i,tuple(R)
    for m in [gram(E),gram(U)]:place(m)
    for m in reps:
        arcs.append([(a,b,*place(write(m,a,b))) for a,b in hits(m)])
    assert len(reps)==1242
    dist=[distances(m) for m in reps]
    diam=[max(map(max,a)) for a in dist]
    counts=Counter(diam)
    assert counts=={2:258,3:722,4:228,5:32,6:2}
    print('diameters',sorted(counts.items()))
    for i,edges in enumerate(arcs):
        for a,b,j,p in edges:
            assert all(abs(dist[i][x][y]-dist[j][p[x]][p[y]])<=1 for x,y in combinations(R,2))
            assert write(write(reps[i],a,b),a,b)==reps[i]
    far=[i for i,d in enumerate(diam) if d==6]
    shapes={}
    for i in far:
        m=reps[i];d=dist[i]
        pairs=[(x,y) for x,y in combinations(R,2) if d[x][y]==6]
        assert len(pairs)==1
        a,b=pairs[0]
        branch=[v for v in R if m[v].bit_count()>=3]
        long,short=sorted((a,b),key=lambda k:-min(d[k][y] for y in branch))
        degree=lambda x:m[x].bit_count()
        assert degree(long)==degree(short)==1
        near=(m[long]).bit_length()-1
        n=sum(map(int.bit_count,m))//2
        arm=tuple(min(d[k][y] for y in branch) for k in (long,short))
        tree=n==7
        assert (n,arm) in [(7,(4,2)),(9,(3,1))]
        sym=list(matches(m,m,labels[i],labels[i]))
        assert len(sym)==(1 if tree else 2)
        assert all((p[long],p[short])==(long,short) for p in sym)
        shapes[i]=(tree,long,short,near,sym)
        print('shape', 'tree' if tree else 'diamond',m,'long/short',long,short,'symmetries',len(sym))
    assert len(set(h[0] for h in shapes.values()))==2
    # Raw graph is undirected up to transported relabelling by involutivity.
    to_goal={k:0 for k in far}
    q=far.copy()
    for i in q:
        for a,b,j,p in arcs[i]:
            if j not in to_goal:
                q.append(j);to_goal[j]=to_goal[i]+1
    assert (len(q),to_goal[0],to_goal[1])==(1242,8,7)
    for launch,v in enumerate((E,U)):
        nwords=Counter()
        fgraphs=defaultdict(set);fgrades=defaultdict(set);words=set()
        mapped=defaultdict(set)
        def visit(i,actual,w):
            if i in shapes:
                tree,long,short,near,syms=shapes[i]
                assert len(w)==to_goal[launch]
                nwords[tree]+=1
                assert w not in words
                words.add(w)
                z=play(v,w)
                m=gram(z)
                for x in R:
                    for y in R:
                        assert ((m[actual[x]]>>actual[y])^(reps[i][x]>>y))&1==0
                assert B(v[actual[long]],v[actual[short]])==1
                fgraphs[tree,m].add(w);fgrades[tree,z].add(w)
                for p in syms:
                    t=tuple(p[actual.index(x)] for x in R)
                    r=tuple((t[j],t[k]) for j,k in w)
                    assert r[0]==((near,long) if launch else (long,short))
                    mapped[tree].add(r)
                return
            for a,b,j,p in arcs[i]:
                if to_goal[j]==to_goal[i]-1:
                    visit(j,tuple(actual[r] for r in invert(p)),w+((actual[a],actual[b]),))
        visit(launch,tuple(R),())
        assert nwords==({False:144} if not launch else {False:256,True:128})
        expected={(False,3):48} if not launch else {(False,2):128,(True,1):128}
        for data in (fgraphs,fgrades):
            assert Counter((k,len(s)) for (k,m),s in data.items())==expected
        print('EU'[launch], 'shortest length',to_goal[launch],'words by tree flag',sorted(nwords.items()))
        for tree,S in sorted(mapped.items()):
            assert len(S)==(1 if tree else 4 if launch else 6)
            for w in sorted(S):print('tree' if tree else 'diamond',show(w))
    return [reps[k] for k in far]

def examples():
    e=parse('01 12 41 64 76 36 57 25')
    u=parse('07 10 30 63 46 26 52')
    alt=parse('13 07 30 13 63 46 26 52')
    for g,w,a,b in ((E,e,0,1),(U,u,7,1),(U,alt,7,1)):
        path=[gram(play(g,w[:t])) for t in range(len(w)+1)]
        assert len(set(tuple(sorted(profile(m))) for m in path))==len(path)
        ds=[distances(m)[a][b] for m in path]
        assert ds[0]==1 and ds[-1]==6
        print(show(w),'grades',play(g,w),'pair',a,b,'distances',ds)
    z=play(U,u)
    assert z==play(U,alt)==(4,13,43,71,16,32,91,142)
    more=parse('07 67 27 57 47 71')
    assert [distances(gram(play(z,more[:t])))[7][1] for t in range(7)]==[6,5,4,3,2,1,1]
    print('five intervening hits then use',show(more),play(z,more))

def contractions(p):
    if len(p)==2:
        yield ();return
    for k in range(1,len(p)-1):
        for j in (k-1,k+1):
            for tail in contractions(p[:k]+p[k+1:]):
                yield ((p[k],p[j]),)+tail
def counts(d):
    # Path coordinates are formal binary supports of independent grades.
    root=tuple(1<<i for i in range(d+1))
    path=tuple((1<<(i+1) if i<d else 0)|(1<<(i-1) if i else 0) for i in range(d+1))
    outputs=defaultdict(set)
    for w in contractions(tuple(range(d+1))):
        m=path;z=list(root)
        for i,j in w:
            assert not m[0]>>d&1
            m=write(m,i,j)
            z[j]^=z[i]
        assert m[0]>>d&1
        outputs[tuple(z)].add(w)
    for z,ws in outputs.items():
        parent={}
        for i in range(1,d):
            others=[j for j,jval in enumerate(z) if j!=i and jval>>i&1]
            parent[i]=min(others,key=lambda j:z[j].bit_count())
        assert all(dict(w)==parent for w in ws)
        # All linear extensions of the dependencies recovered from final supports.
        def ext(prefix,rem):
            if not rem:
                yield prefix;return
            for i in rem:
                j=parent[i]
                a,b=sorted((i,j))
                if any((a<k<b or parent[k]==i) for k in rem):continue
                yield from ext(prefix+((i,j),),rem-{i})
        assert ws==set(ext((),set(parent)))
    m=d-1
    count=sum(map(len,outputs.values()))
    unique=sum(len(a)==1 for a in outputs.values())
    assert (count,len(outputs),unique)==(2**m*factorial(m),2*comb(3*m+2,m)//(3*m+2),2*3**(m-1) if m else 1)
    print('distance',d,'words',count,'ordered results',len(outputs),'unique',unique)

if __name__=='__main__':
    assert gram(E)==ROWS
    census()
    examples()
    for d in range(1,7): counts(d)
