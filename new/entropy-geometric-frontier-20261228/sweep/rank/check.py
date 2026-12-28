"""F18 lift tests. Exact F2 coordinates, no randomness or numerical tolerances."""
import sys
from itertools import combinations, product
from collections import Counter

if not __debug__:
    raise RuntimeError("Assertions required")
print("Python",sys.version.split()[0])

def matches(vertices):
    if not vertices:
        yield ()
        return
    u,*others=vertices
    for k,v in enumerate(others):
        for rest in matches(others[:k]+others[k+1:]):
            yield ((u,v),)+rest

def small():
    # Every six-point subset of the fifteen nonzero vectors in a
    # four-bit symplectic space, every split into three two-point fibres.
    # A zero vector could never move to a different visible record.
    V = range(16)
    def b(x,y):
        return (((((x&5)<<1)|((x&10)>>1))&y).bit_count()%2)
    T={a:[x^a if b(x,a) else x for x in V] for a in range(1,16)}
    stats=Counter()
    fail=None
    for six in combinations(range(1,16),6):
        S=set(six)
        legal={a:t for a,t in T.items() if {t[x] for x in six}==S}
        for m in matches(six):
            stats["partitions"]+=1
            tag={x:i for i,pair in enumerate(m) for x in pair}
            actors={}
            for a,t in legal.items():
                p=tuple(tag[t[x]] for x,y in m)
                if p!=tuple(tag[t[y]] for x,y in m) or sum(i!=j for i,j in enumerate(p))!=2:
                    continue
                actors[a]=p
            if len(set(actors.values()))<2:
                if fail is None:
                    for a,p in actors.items():
                        if any(p[i]==i and T[a][x]!=x for i,(x,y) in enumerate(m)):
                            fail=(m,a,p,tuple(T[a][x] for x in six))
                continue
            stats["connected visible"]+=1
            for a,p in actors.items():
                assert all(b(a,x)==(p[tag[x]]!=tag[x]) for x in S)
                assert all((b(T[a][x],z)^(p[tag[x]]==tag[z]))==
                           (b(x,z)^(tag[x]==tag[z])) for x,z in product(S,repeat=2))
            todo=[six[0]]
            for x in todo:
                for a in actors:
                    y=T[a][x]
                    if y not in todo:
                        todo.append(y)
            assert len(todo) in (3,6)
            stats["orbit "+str(len(todo))]+=1
            if len(todo)==6:
                assert all(b(x,z)==(tag[x]!=tag[z]) for x,z in product(S,repeat=2))
    assert stats['partitions']==75075 and stats['orbit 6']>0 and fail
    print("Four-dimensional symplectic check",sorted(stats.items()))
    print("Disconnected idle motion: pairs, actor, induced permutation, raw images in sorted-state order",fail)
small()

# Visible 294 directions and nine new symplectic pairs.
n=294
d=9
m=2**d
mask=(1<<n)-1
def B(x,y):
    u,v=x&mask,y&mask
    p,q=x>>n,y>>n
    return (u.bit_count()*v.bit_count() + (u&v).bit_count()
            + ((p>>(d))&q).bit_count() + ((q>>d)&p).bit_count())%2
def turn(a,x):
    return (x^a) if B(a,x) else x
def rank(vectors):
    basis={}
    for x in vectors:
        while x:
            i=x.bit_length()-1
            if i not in basis:
                basis[i]=x
                break
            x^=basis[i]
    return len(basis)

e=[1<<i for i in range(n+2*d)]
def matrix(basis):
    return [sum(B(x,y)<<i for i,y in enumerate(basis)) for x in basis]
assert rank(matrix(e[:n+d]))==n and rank(matrix(e))==n+2*d
tree=[(f,286,0) for f in range(286)]+[(0,c,0) for c in range(287,n)]
chords=[(j+1,287,1<<j) for j in range(d)]
for i,j,delta in tree+chords:
    a=e[i]^e[j]^(delta<<n)
    for k in range(n):
        dest=j if k==i else i if k==j else k
        off=delta if k in (i,j) else 0
        assert turn(a,e[k])==(e[dest]^(off<<n))
    assert all(B(a,t)==0 for t in e[n:n+d])
    for r in range(m):
        assert turn(a,e[i]^(r<<n))==e[j]^((r^delta)<<n)
        assert turn(a,e[j]^(r<<n))==e[i]^((r^delta)<<n)
# Contract the tree at each rank, and independently flood the full lift.
for k in range(10):
    assert m//(2**rank([h for _,_,h in chords[:k]]))==2**(9-k)
adj=[[] for _ in range(n)]
for i,j,delta in tree+chords:
    adj[i].append((j,delta))
    adj[j].append((i,delta))
todo=[(0,0)]
seen=set(todo)
for i,r in todo:
    for j,delta in adj[i]:
        s=(j,r^delta)
        if s not in seen:
            seen.add(s)
            todo.append(s)
assert len(seen)==n*m
print("Ambient dimension",len(e),"legal span",n+d,"restricted rank",n)
print("Edges",len(tree),"+",len(chords),"reachable states",len(seen))
print("PASS")
