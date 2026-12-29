"""Independent finite checks of positive reach, minimum leaves and the native examples."""
from itertools import combinations
from collections import Counter,deque
from pathlib import Path
import ast,json
here=Path(__file__).resolve().parent
def table(n,k):
    D=[0]*n
    for t,(i,j) in enumerate(combinations(range(n),2)):
        if k>>t&1:
            D[i]|=1<<j
            D[j]|=1<<i
    return D
def row(D,x):
    return sum(((m&x).bit_count()%2)<<i for i,m in enumerate(D))
def closure(D,S):
    cost={a:1 for a in S}
    while True:
        old=cost.copy()
        for a,b in combinations(old,2):
            if (row(D,a)&b).bit_count()%2:
                cost[a^b]=min(cost.get(a^b,10**9),old[a]+old[b])
        if cost==old:return cost
def orbit(D,S,start,hit=0):
    # The mask records XOR of the actors added. 'hit' encodes the
    # target's initial pairing against each coordinate input.
    dist={v:0 for v in start}
    todo=deque(start)
    while todo:
        v=todo.popleft()
        for a in S:
            if ((row(D,v)^hit)&a).bit_count()%2 and v^a not in dist:
                dist[v^a]=dist[v]+1
                todo.append(v^a)
    return dist
def exhaustive(n):
    N=1<<n
    stats=Counter()
    for k in range(1<<(n*(n-1)//2)):
        D=table(n,k)
        for mask in range(N):
            S=[1<<i for i in range(n) if mask>>i&1]
            C=closure(D,S)
            assert set(C)==set(orbit(D,S,S))
            stats['tables_with_menu']+=1
            for x in range(N):
                reach=orbit(D,S,[0],x)
                assert set(reach)==set(orbit(D,C,[0],x))
                stats['endpoint_sets']+=1
                for r in range(N):
                    steps=min((k for v,k in reach.items() if (v&r).bit_count()%2),default=None)
                    leaves=min((k for v,k in C.items() if (v&r).bit_count()%2 and (v&x).bit_count()%2),default=None)
                    assert steps==leaves,(D,S,x,r,steps,leaves)
                    stats['thresholds']+=1
                    stats['reachable' if steps else 'blocked']+=1
    return dict(n=n,**stats)
def read(name):
    src=(here/(name+'.obl')).read_text()
    bits=ast.literal_eval(src.split('compare = ')[1].split('}')[0].strip())
    return [sum(a<<j for j,a in enumerate(r)) for r in bits]
def run(D,w,x):
    for a in w:
        if (row(D,a)&x).bit_count()%2:x^=a
    return x
def classes(D,S):
    labels=[row(D,i)&1 for i in range(16)]
    while True:
        keys=[(labels[x],*(labels[run(D,[a],x)] for a in S)) for x in range(16)]
        nxt=[keys.index(k) for k in keys]
        if labels==nxt:return len(set(nxt))
        labels=nxt
def special():
    D=read('Islands')
    S=[1,2,4,8]
    C=closure(D,S)
    assert set(C)=={1,2,3,4,8,12}
    sizes=[classes(D,S),classes(D,C),classes(D,S+[10])]
    assert sizes==[4,4,16]
    K=read('Clique')
    assert set(closure(K,S))=={i for i in range(16) if i.bit_count() in (1,2)}
    T=read('ChainAccess')
    assert all(run(T,[4,8,16,8,4],i)==run(T,[28],i) for i in range(256))
    G=read('OrderAccess')
    for w in ([4,2,8],[2,4,8]):
        x=1
        for a in w:
            assert run(G,[a],x)!=x
            x^=a
        assert x==run(G,[14],1)
    assert row(G,2)!=row(G,4)
    # Restricted-menu exception. The last three coordinates are dual
    # targets. The six actors lie in the first three coordinates.
    U=[8,16,32,1,2,4]
    six=[1,2,4,3,5,6]
    assert set(closure(U,six))==set(six)
    assert all(run(U,six,i)==run(U,[7],i) for i in range(64))
    return dict(island_classes=sizes,clique_closure=10,chain_targets=256,
                distinct_expansions=2,silent_example_targets=64)
if __name__=='__main__':
    assert __debug__
    print(json.dumps(dict(exhaustive=[exhaustive(n) for n in range(1,5)],native_and_exception=special()),indent=2))
