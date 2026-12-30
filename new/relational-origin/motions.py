"""Search comparison-preserving maps by backtracking, erase the table, recover it."""
from collections import Counter
from itertools import product

def preserving(table):
    n=len(table)
    def grow(images):
        i=len(images)
        if i==n:
            yield images
            return
        for v in range(n):
            if table[v][v]==table[i][i] and all(table[i][j]==table[v][w] for j,w in enumerate(images)):
                yield from grow(images+(v,))
    return list(grow(()))

def extract(maps):
    support={g:frozenset(i for i,v in enumerate(g) if i!=v) for g in maps}
    nonempty=set(support.values())-{frozenset()}
    minimal={s for s in nonempty if not any(t<s for t in nonempty)}
    return [g for g,s in support.items() if s in minimal]

def invert(moves):
    # Only the action on an unlabelled set is supplied here.
    X=range(len(moves[0]))
    row=[frozenset(i for i,g in enumerate(moves) if g[x]!=x) for x in X]
    assert len(set(row))==len(X)
    add=[[row.index(row[x]^row[y]) for y in X] for x in X]
    names={row.index(frozenset()):tuple(X)}
    for g in moves:
        labels={add[x][g[x]] for x in X if g[x]!=x}
        assert len(labels)==1
        label,=labels
        assert label not in names
        names[label]=g
    assert set(names)==set(X)
    compare=[[int(names[x][y]!=y) for y in X] for x in X]
    for x,y in product(X,repeat=2):
        f,g=names[x],names[y]
        assert compare[x][y]==any(f[g[u]]!=g[f[u]] for u in X)
    return add,compare,names

for n in [4,16]:
    # Scramble the point labels including zero before search.
    values=[(5*i+3)%n for i in range(n)]
    B=lambda x,y: (((x&5)<<1 | (x&10)>>1)&y).bit_count()%2
    table=[[B(x,y) for y in values] for x in values]
    maps=preserving(table)
    moves=extract(maps)
    plus,original,names=invert(moves)
    assert len(maps)=={4:6,16:720}[n] and len(moves)==n-1
    assert original==table
    assert all(values[plus[x][y]]==values[x]^values[y] for x,y in product(range(n),repeat=2))
    counts=Counter(sum(v!=i for i,v in enumerate(g)) for g in maps)
    print(n,'points,',len(maps),'maps by moved size',sorted(counts.items()),'minimal',len(moves))
    for x,y in product(range(n),repeat=2):
        if not table[x][y]:continue
        q=plus[x][y]
        A=[a for a in range(n) if table[x][a]==table[y][a]]
        group=[f for f in maps if all(f[a]==a for a in A)]
        assert len(group)==2 and names[q] in group and names[q][x]==y
    print('all positive pairs checked, every agreement space has two pointwise fixers')
# Raw separated triangle before adding zero. Closed fusion fails.
raw=[[int(x!=y) for y in range(3)] for x in range(3)]
m=extract(preserving(raw))
assert len(m)==3 and not any(all(g[x]==x for g in m) for x in range(3))
print('triangle counterexample: no point fixed by every minimal motion')
