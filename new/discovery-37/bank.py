"""Read the normalized local source. Middle coefficient is absence."""
import json,re,sys
from pathlib import Path
src=Path(sys.argv[1]).read_text()
A={int(x):bytes(json.loads(y)) for x,y in re.findall(r'read ax(\d+) = (\[.*?\])',src)}
assert len(A)==135 and {len(a) for a in A.values()}=={4320}
G={}
for i in range(4320):
    G.setdefault(frozenset(x for x,v in A.items() if v[i]!=1),[]).append(i)
L=list(G)
def span(S):
    V={0}
    for x in S:V|={y^x for y in V}
    return V
assert len(L)==270
for g,ids in G.items():
    assert len(g)==15 and span(g)==g|{0}
    # Ratios to the reference are exactly all linear characters.
    masks=set()
    for i in ids:
        assert all(A[x][i] in [0,2] for x in g)
        neg=frozenset(x for x in g if A[x][i]!=A[x][ids[0]])
        assert all(((x^y) in neg)==((x in neg)^(y in neg)) for x in g for y in g)
        masks.add(neg)
    assert len(masks)==len(ids)==16
