"""Six probes fail. Build a reply tree and audit its leaves by the physical walk alone."""
from fold import L,run,exact
from collections import defaultdict
import gzip,json,sys
from functools import lru_cache

rows=run(L)[1].tolist()
ports=tuple(range(12))
def after(c,i):
    return tuple(j for j in c if j!=i and j//3>=i//3)
@lru_cache(None)
def oppose(tables,c,k):
    if len(tables)<2:return None
    if not k:return list(tables[:2])
    found={}
    for a in tables:
        u=tuple(rows[a][j] for j in c)
        if u in found:return [found[u],a]
        found[u]=a
    tree={}
    for i in c:
        pools=defaultdict(list)
        for a in tables:pools[rows[a][i]].append(a)
        for x,group in sorted(pools.items(),key=lambda v:-len(v[1])):
            if len(group)<2:break
            subtree=oppose(tuple(group),after(c,i),k-1)
            if subtree is not None:
                tree[str(i)]=[x,subtree]
                break
        if str(i) not in tree:return None
    return tree

if '--write' in sys.argv:
    t=oppose(tuple(range(len(rows))),ports,6)
    assert t is not None
    exact('adversary',t)

# No optimality recurrence or cell-volume estimates in this verifier.
def check(tree,history):
    tick=history[-1][0]//3 if history else 0
    menu={i for i in range(3*tick,12) if i not in dict(history)}
    if isinstance(tree,list):
        a,b=tree
        assert 0<=a<len(rows) and 0<=b<len(rows) and a!=b
        assert all(rows[a][i]==x==rows[b][i] for i,x in history)
        assert len(history)==6 or all(rows[a][i]==rows[b][i] for i in menu)
        return 1
    assert len(history)<6 and menu and set(tree)==set(map(str,menu))
    return sum(check(tree[str(i)][1],history+[(i,tree[str(i)][0])]) for i in menu)
print('Physical six-read adversary, certified pairs at leaves',
      check(json.loads(gzip.decompress(open('certificates/adversary.json.gz','rb').read())),[]))
