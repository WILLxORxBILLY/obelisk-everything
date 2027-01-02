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
    for k in [4]:
        stats=Counter();traces=[]
        def rec(V,j,m,w):
            M=V[-1]
            if w and not fixed(M):return
            if j==6:
                assert not m
                # Every permutation at a proper interior cut must fix the last directed pair.
                stats["simple"]+=1
                for a in range(2,8):
                    if not (M[0]>>a&1) or any(Z[0]>>a&1 for Z in V[:-1]):continue
                    stats["last"]+=1
                    u=apply(BANKS["E"],[e for e in w if e[1]>=2])
                    if not B(u[0],u[a]):traces.append((w,a))
                return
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
        assert stats['simple']==2174 and stats['last']==22
if __name__=='__main__':lower()
