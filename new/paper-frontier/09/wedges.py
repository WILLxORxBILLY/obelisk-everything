"""A family of signed cycles built from cut-space commutators."""
import sys,json
from pathlib import Path
from collections import Counter
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'08'))
from orders import test,order,four
assert __debug__
def trade(terms):
    w=Counter()
    for a,b,s in terms:
        assert a>b>0 and (a-b)%2==0
        for i,j,d in [(a+1,b,s),(a-1,b,s),(a,b+1,-s),(a,b-1,-s)]:
            if not j:continue
            for x,y in [(i,j),(i-1,j-1)]:w[x,y]+=d
            for x,y in [(i-1,j),(i,j-1)]:w[x,y]-=d
    return [(i,j,k)for (i,j),k in sorted(w.items())if k]
def inspect(terms):
    D=trade(terms)
    assert all(i>=j>=0 for i,j,w in D)
    for d in (0,1):
        assert not any(sum(w for i,j,w in D if (i,j)[d]==t) for t in {z[d] for z in D})
    k=order(D)
    m=sum(max(w,0) for i,j,w in D)
    tests=[[i,j,test(D,i,j)] for i in range(1,k//2+1)
           for j in range(i,k,2) if i+j+2*(i%2)<=k]
    assert any(x[2]for x in tests)
    return dict(Q=m,K=k,D=D,terms=terms,tests=tests)
if __name__=='__main__':
    cases=[[(3,1,1)],[(6,2,1),(7,1,1),(9,1,-1)],[(5,1,1),(7,5,1),(8,2,-1)]]
    assert trade(cases[0])==sorted(four())
    R=list(map(inspect,cases))
    assert [(r['Q'],r['K']) for r in R]==[(4,8),(6,10),(10,12)]
    print(json.dumps(R,separators=(',',':')))
