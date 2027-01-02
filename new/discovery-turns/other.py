from local import *
from pathlib import Path
# Indistinguishable signs on each supporting family, by actual native outputs.
print(*outside)
for g in I:
    partition=[h for h in F if len(h&g)==7]
    assert len(partition)==8
    assert set.union(*(set(h)-inside for h in partition))==set(outside)
    for h in partition:
        i=G[h][0]
        print(*sorted(h-inside),*sorted(h&inside))
        for v in [*sorted(h-inside),*sorted(h&inside)]:
            print(sum(1<<j for j,k in enumerate(G[h]) if A[v][k]!=A[v][i]))
