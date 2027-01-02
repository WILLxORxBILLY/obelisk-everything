"""The slow quotient test. Its inputs have size n or 2n, without the full jet."""
import json
from period import panels,smith,np,slow
from wedge import here
def quotient(S,T,G,r):
    m=2**r
    V=T
    base=[S]
    for _ in range(S.shape[0]):
        V=V@G%m
        if not np.any(V):break
        base.append(V)
    def image(c):
        return sum(r-j for j in smith(np.vstack(base+[c*T]),m))
    a,b=image(1),image(2)
    return [a,b,a-b]

def verify(n,r):
    assert n<=257 and r<=10
    out=quotient(*panels(n,r,True),r)
    if n<=43:
        S,G=slow(n,r+4)
        assert quotient(S%2**r,(S@G//8)%2**r,G%2**r,r)==out
    assert out[2]==n-1
    print('Slow quotient',n,r,out,flush=True)
    return dict(n=n,r=r,logs_and_difference=out)
if __name__=='__main__':
    # Include the two previous failures, a composite and a Fermat prime.
    data=[verify(n,r) for n,r in [(9,6),(41,7),(43,7),(97,8),(257,10)]]
    (here/'quotient.json').write_text(json.dumps(data,indent=1)+'\n')
