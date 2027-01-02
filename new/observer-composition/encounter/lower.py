"""All unmarked current-incidence policies. No supplied intermediate permission table."""
from walk import *
@lru_cache(None)
def same(A,B):
    return next(maps(A,B),None) is not None
@lru_cache(None)
def fixed(A):
    return all(p[0]==0 and p[1]==1 for p in maps(A,A))
def lower():
    root=gram(BANKS['E'])
    assert {p[:2]for p in maps(root,root)}==set(legal(root))
    for k in range(4):
        stats=Counter();traces=[]
        def rec(V,j,m,w):
            M=V[-1]
            if j==6:
                assert not m
                # Every permutation at a proper interior cut must fix the last directed pair.
                stats['simple']+=1
                bad=next((i for i,Z in enumerate(V[1:-1],1)if not fixed(Z)),None)
                if bad is not None:
                    stats['moves-last']+=1;return
                traces.append(w);return
            choices=[(j%2,1-j%2)] if j<5 or not m else []
            if j and m:choices.extend((i,r) for i,r in OFFERS if r>=2 and M[i]>>r&1)
            for a,b in choices:
                assert M[a]>>b&1;N=act(M,a,b)
                if any(same(Z,N)for Z in V):
                    stats['repeated-prefix']+=1;continue
                rec(V+[N],j+int(b<2),m-int(b>=2),w+((a,b),))
        rec([root],0,k,())
        print('E',6+k,'hits',sorted(stats.items()),'survivors',len(traces))
        assert not traces
        if k==3:assert stats['simple']==5388
if __name__=='__main__':lower()
