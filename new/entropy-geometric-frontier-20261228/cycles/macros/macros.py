"""Signed autonomous words and arbitrary switching. Only exact finite operations."""
from collections import Counter
from itertools import combinations, product
from pathlib import Path
from hashlib import sha256
import json, sys

assert __debug__
source = Path('../../fibres/native/tests.json')
digest = sha256(source.read_bytes()).hexdigest()
assert digest == '59bde4f00becc99e99c0844d42b45a4f59de27427fbcdfe29c76ae8c13bac781'
d = json.loads(source.read_bytes())[1]
assert (d['N'], d['p'], d['initial']) == (5,2,5)
G, masks, sets = d['steps'], d['masks'], d['subsets']
actors = 'ABCD'
I = tuple(range(20))
def sign(x):
    return 1 - 2*(x%2)
def turn(x,j):
    s = sets[x//2]
    m = masks[x//2]
    assert m^5^(m.bit_count()%2 << 4)==s
    if ((s>>4) ^ (s>>j)) & 1:
        return 2*masks.index(m ^ (1<<j)) + ((x^(m>>(j+1)).bit_count())&1)
    return x
for j,g in enumerate(G):
    assert g == [turn(x,j) for x in I]
    assert all(g[g[x]] == x and g[x]^1 == g[x^1] for x in I)

def step(g, letter):
    h = G[actors.index(letter)]
    return tuple(h[x] for x in g)
def product_map(w):
    g = I
    for letter in w:
        g = step(g,letter)
    return g
def power(g,t):
    h = I
    for _ in range(t):
        h = tuple(g[x] for x in h)
    return h
def cycles(g):
    assert sorted(g)==list(I)
    seen=set()
    for i in I:
        row=[]
        while i not in seen:
            seen.add(i)
            row.append(i)
            i=g[i]
        if row:
            assert row[0]==i
            yield row
def classify(rows):
    """2 per grade, 1 scalar only, 0 neither. Exclude empty schedules."""
    if not rows or not rows[0]:
        return None
    scalar = all(sum(sign(x) for x in c)==0 for c in rows)
    grade = all(Counter(x^1 for x in c)==Counter(c) for c in rows)
    assert not grade or scalar
    return int(scalar) + int(grade)
def inside(rows,w):
    history=[]
    for c in rows:
        path=[]
        for x,y in zip(c,c[1:]+c[:1]):
            for a in w:
                path.append(x)
                x=G[actors.index(a)][x]
            assert x==y
        history.append(path)
    return history
def order(w):
    pi=list(range(5))
    for a in w:
        i=actors.index(a)
        pi[i],pi[4]=pi[4],pi[i]
    h=list(range(5))
    for t in range(1,7):
        h=[pi[i] for i in h]
        if h==list(range(5)):
            return t
    raise AssertionError
dist={I:''}
queue=[I]
for g in queue:
    for a in actors:
        h=step(g,a)
        if h not in dist:
            queue.append(h)
            dist[h]=dist[g]+a
assert len(queue)==3840 and max(map(len,dist.values()))==12
flip=tuple(x^1 for x in I)
rows=[]
for g,w in dist.items():
    t=order(w)
    C=list(cycles(g))
    end=classify(C)
    issue=classify(inside(C,w))
    assert (end==2)==(power(g,t)==flip)
    assert end!=2 or issue==2
    rows.append(dict(w=w,perm=g,cycles=C,end=end,issue=issue,order=t))
print('Endpoint, issue type counts on canonical shortest representatives',sorted(Counter((r['end'],r['issue']) for r in rows).items(),key=str))
print('All wind, vertex order totals',sorted(Counter(r['order'] for r in rows if r['end']==2).items()))
assert len([r for r in rows if r['end']==2])==705
assert len([r for r in rows if r['end']])==996
assert dist[flip]=='ABCABDCBDACD'

# Count all words through the first per-grade success. Colliding terminal actions are retained.
short=[]
for length in range(1,7):
    tally=Counter()
    for letters in product(actors,repeat=length):
        w=''.join(letters)
        g=product_map(w)
        C=list(cycles(g))
        tally[classify(C),classify(inside(C,w))]+=1
    assert sum(tally.values())==4**length
    short.append([[a,b,n] for (a,b),n in sorted(tally.items())])
print("All words length 1..6 as [end,issue,count]",short)
assert short[-1]==[[0,0,3856],[0,1,48],[2,2,192]]
assert all(all(b<2 for a,b,_ in s)for s in short[:-1])
assert sum(n for a,b,n in short[3] if b==1)==8
assert all(all(not b for a,b,_ in s)for s in short[:3])
for w in ['ABACAD','ABACAD'*2,'ABACBAD','ABDC','ABDC'+ 'AA']:
    g=product_map(w)
    C=list(cycles(g))
    print('Witness',w,'canonical',dist[g],'end',classify(C),'issue',classify(inside(C,w)))

# Common endpoint potentials. All listed permutations are total, hence every edge is recurrent.
def potential(ids):
    gs=[queue[i] for i in ids]
    v={}
    for root in I:
        if root in v:
            continue
        v[root]=0
        visit=[root]
        for x in visit:
            a=v[x]+sign(x)
            for g in gs:
                y=g[x]
                if y in v:
                    if v[y]!=a:
                        return None
                else:
                    v[y]=a
                    visit.append(y)
    z=[v[x]-v[x^1]for x in I]
    assert all(z[g[x]]-z[x]==2*sign(x) for g in gs for x in I)
    return z[::2]
P=[i for i,r in enumerate(rows) if r['end']]
adj={i:set() for i in P}
for i,j in combinations(P,2):
    if potential([i,j]) is not None:
        adj[i].add(j)
        adj[j].add(i)
def cliques(path,rem):
    if path:
        yield path
    for i in sorted(rem):
        rem.remove(i)
        yield from cliques(path+[i],rem&adj[i])
valid=Counter()
failed=Counter()
cost={}
widest=[]
bad=[]
allmenus=[]
for path in cliques([],set(P)):
    k=len(path)
    potential2=potential(path)
    lengths=[len(rows[i]['w']) for i in path]
    score=(max(lengths),sum(lengths),path)
    if potential2 is None:
        failed[k]+=1
        if k==3:
            bad.append(score)
        continue
    valid[k]+=1
    allmenus.append(path)
    if k==12:
        widest.append(path)
    if k not in cost or score<cost[k]:
        cost[k]=score
assert sum(valid.values())==47547
assert valid[2]==2670 and max(valid)==12 and failed=={3:144,4:192,5:48}
assert len(widest)==7
frontier=[]
for k in sorted(valid):
    cap,total,ids=cost[k]
    frontier.append(dict(width=k,count=valid[k],cap=cap,ids=ids,potential=potential(ids)))
print('Scalar-only goal, valid endpoint menus by width',sorted(valid.items()))
print('Pairwise compatible but inconsistent',sorted(failed.items()))
print('Sharp maximum program length per width', [r['cap']for r in frontier])
print('Shortest incompatible triple', [rows[i]['w']for i in min(bad)[-1]])
print('Potentials on seven largest menus', [potential(x)for x in widest])
assert [r['cap'] for r in frontier]==[6,7,7,7,8,8,9,9,9,9,10,11]

# Direct failure certificates for the grade and scalar obstructions.
def badwalk(words,grade):
    ids=[queue.index(product_map(w)) for w in words]
    for n in range(1,10):
        for p in product(ids,repeat=n):
            if set(p)!=set(ids):
                continue
            for x in I:
                L=[x]
                for i in p:
                    L.append(queue[i][L[-1]])
                if x!=L.pop() or len(set(L))<n:
                    continue
                if classify([L]) < (2 if grade else 1):
                    return dict(ids=list(p),states=L)
    raise AssertionError
two=badwalk(['ABACBD','ADBACBAD'],True)
assert all(rows[i]['end']==2 for i in two['ids'])
assert potential(set(two['ids'])) is not None
three=badwalk([rows[i]['w'] for i in min(bad)[-1]],False)
print("Two all-winding actions, grade failure",two)
print("Scalar failure requiring three",three)

# Nonempty hit-only grade menus, independent of current sign.
can=[[g[i] for g in G if g[i]!=i]for i in I[::2]]
def subs(L):
    return [x for j in range(1,len(L)+1) for x in combinations(L,j)]
def balanced(Y):
    arcs={2*i+b:[z^b for z in group]for i,group in enumerate(Y)for b in (0,1)}
    reach=[]
    for i in I:
        walk=[i]
        for x in walk:
            walk.extend(y for y in arcs[x] if y not in walk)
        reach.append(set(walk))
    def checks(k):
        v={}
        for i in I:
            if i in v:
                continue
            v[i]=0
            walk=[i]
            for x in walk:
                a=v[x]+(sign(x) if k is None or x//2==k else 0)
                for y in arcs[x]:
                    if i not in reach[y]:
                        continue
                    if y in v:
                        if v[y]!=a:
                            return False
                    else:
                        v[y]=a
                        walk.append(y)
        return True
    s=checks(None)
    q=all(checks(k)for k in range(10))
    assert not q or s
    recurrent=sum(any(i in reach[y] for y in arcs[i])for i in I)//2
    if q:
        assert recurrent==6
    return int(s)+int(q),recurrent
# Generate only menus without a sign-preserving two-edge obstruction.
filtered=[]
for left in product(*[subs(K) for K in can[:6]]):
    blocked={(y//2,x)for x,Y in enumerate(left)for y in Y if y%2==0}
    right=[[y for y in can[x]if (x,y//2)not in blocked]for x in range(6,10)]
    for rest in product(*map(subs,right)):
        M=left+rest
        quality,recurrent=balanced(M)
        filtered.append(dict(arcs=M,answer=quality,recurrent=recurrent))
det=[x for x in filtered if sum(map(len,x['arcs']))==10]
for X in [det,filtered]:
    print('Grade-local counts after pruning, grade passes, scalar passes',len(X),
          sum(x['answer']==2 for x in X),sum(x['answer']>0 for x in X))
assert len(filtered)==4377 and sum(x['answer']==2 for x in filtered)==296
assert sum(x['answer']==2 for x in det)==96
assert max(sum(map(len,x['arcs']))for x in filtered if x['answer']==2)==12

lifted=[]
for blind,w in [(False,'BADDCBDDACDACDAABCAADBAD'),(True,'BAABCABBDCBBAD')]:
    x=12
    s=[]
    for a in w*(1+blind):
        s.append(x)
        x0=x
        x=G[actors.index(a)][x]
        assert x!=x0
    assert x==12 and set(s)==set(I) and classify([s])==2
    assert max(Counter(s).values())==2
    if blind:
        assert all(s[i]^1==s[i+14]for i in range(14))
    lifted.append(dict(word=w,states=s,blind=blind))
    print('Lift',len(s),'blind',blind,'script',w,'max local multiplicity',max(Counter(s).values()))

from runpy import run_path
engine=run_path("coverage.py")
coverage,precision=engine["coverage"](G)
engine["test_sizes"]()
out=dict(source=digest,masks=masks,subsets=sets,steps=G,rows=rows,short=short,
         frontier=frontier,widest=widest,two=two,three=three,lifted=lifted,coverage=coverage,precision=precision)
def emit(name,value):
    f=Path(name+'.json')
    data=json.dumps(value,separators=(',',':'))+'\n'
    if '--build' in sys.argv:
        f.write_text(data)
    assert f.read_text()==data
emit('catalog',out)
emit('menus',dict(valid=allmenus,local=filtered))
