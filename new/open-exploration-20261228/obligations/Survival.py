"""Finite controls for the joint survival law, including optimal display counts."""
from itertools import product, combinations
from pathlib import Path
from collections import Counter

def B(x,y):
    return ((x & 5 & (y>>1)).bit_count() + (y & 5 & (x>>1)).bit_count())%2

def display(n,history):
    pop=list(range(n))+list(history)
    return frozenset(y for y in range(1,n) if 2*sum(B(x,y) for x in pop)>len(pop))

def powerset(X):
    for k in range(len(X)+1):
        yield from combinations(X,k)

def span(Y):
    W={0}
    for y in Y:
        W|={v^y for v in W}
    return W

def checks(n):
    V=tuple(range(1,n))
    D=n//2
    H={x:frozenset(y for y in V if not B(x,y)) for x in V}
    P={y:tuple(x for x in V if B(x,y)) for y in V}
    # Generate batch products with the historical turn rule itself.
    batches={y:tuple(x^y for x in range(n) if B(y,x)) for y in V}
    assert all(sorted(batches[y])==list(P[y]) for y in V)
    assert all(display(n,batches[y])=={y} for y in V)
    assert {u^v for u,v in product(range(n),repeat=2) if B(u,v)}==set(V)
    for x in V:
        actual={y for y in V if display(n,(x,))!=display(n,(x,)+batches[y])}
        assert actual==H[x] and len(actual)==D-1
    bydim=Counter()
    for Y in powerset(V):
        W=span(Y)
        first=sum(h.issuperset(Y) for h in H.values())
        assert first==n//len(W)-1
        bydim[len(W).bit_length()-1]+=1
    # Enumerate displays by the subspace of products that cannot reach them.
    blank=Counter(frozenset(x for x in V if all(not B(x,y) for y in Y)) for Y in powerset(V))
    def options(S):
        return sum(k for zeros,k in blank.items() if zeros.isdisjoint(S))

    # Optimize over all minimal transversals. Adding any type x strictly
    # reduces attainable displays by deleting the test display H[x].
    for x in V:
        fibers=[(x,)]+[(v,v^x) for v in V if v<v^x]
        assert len(fibers)==D
        winners=[]
        best=0
        for cycle in product(*fibers):
            assert cycle[0]==x
            setup=(x,)*(D//2-1)
            steps=setup+cycle
            for y in H[x]:
                m=0
                for j,v in enumerate(steps,1):
                    m+=2*B(v,y)-1
                    assert 1-D<=m<=0
                assert m==-len(setup)
            score=options(set(cycle))
            if score>best:
                winners=[]
                best=score
            if score==best:
                winners.append(frozenset(cycle))
        assert set(winners)=={frozenset(P[y]) for y in V if B(x,y)}
        assert len(winners)==D
    print('size',n,'families by dimension',sorted(bydim.items()))
    print('transversals tested',(n-1)*2**(D-1),'optimal supports per first product',D,
          'displays retained',best,'of',2**(n-1))
    return batches

def native(batches):
    columns={}
    def bits(S):
        return sum(1<<(y-1) for y in S)
    V=(1,2,3)
    columns['productid']=list(V)
    now=[display(4,(x,)) for x in V]
    columns['now']=[bits(t) for t in now]
    for y in V:
        after=[display(4,(x,)+batches[y]) for x in V]
        columns['batch'+str(y)]=[bits(t) for t in after]
        columns['kept'+str(y)]=[int(t!=u) for t,u in zip(after,now)]
    lines=Path('Choice.obl').read_text().splitlines()
    assert ['read '+k+' = ['+','.join(map(str,v))+']' for k,v in columns.items()]==[
        l for l in lines if l.startswith('read ') and ' = [' in l], columns

if __name__=='__main__':
    native(checks(4))
    checks(16)
