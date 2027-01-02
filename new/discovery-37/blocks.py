from bank import *
import itertools,os,random
from collections import Counter
x=min(A)
inside=frozenset.union(*(g for g in L if x in g))
outer=sorted(A.keys()-inside)
def blocks(seed):
    P=set(seed);D={}
    for i,g in enumerate(L):
        h=g&P
        if x in g or len(h)<2:continue
        # Difference sets of signs indistinguishable on the internal readings.
        ids=G[g];u=ids[0]
        for j in ids[1:]:
            diff={v for v in g if A[v][j]!=A[v][u]}
            if h&diff:continue
            b=diff-inside
            if len(b)==(8 if len(h)==3 else 4):
                D.setdefault(sum(1<<outer.index(v) for v in b),(i,u,j))
    return D
def feasible(B):
    cover=[sum(1<<i for i,b in enumerate(B) if b>>j&1) for j in range(64)]
    options=[[c for j,c in enumerate(cover) if b>>j&1] for b in B]
    def go(s):
        if not s:return True
        r=s;best=None
        while r:
            t=r&-r;r^=t
            w=[c for c in options[t.bit_length()-1] if c&s==c]
            if not w:return False
            if best is None or len(w)<len(best):best=w
            if len(best)==1:break
        return any(go(s^c) for c in best)
    return go((1<<len(B))-1)
def compress(D):
    K=list(D)
    print('all blocks',Counter(v.bit_count() for v in K),flush=True)
    assert not feasible(K)
    for v in sorted(K,key=lambda u:u.bit_count()):
        J=[b for b in K if b!=v]
        if not feasible(J):K=J
    assert not feasible(K) and all(feasible([b for b in K if b!=v]) for v in K)
    print('core',len(K),Counter(v.bit_count() for v in K))
    return [(v,*D[v]) for v in K]
if __name__=='__main__':
    R=[compress(blocks(seed)) for seed in json.load(open('seeds.json'))]
    Path(os.environ['OUT'],'blocks.json').write_text(json.dumps(R)+'\n')
