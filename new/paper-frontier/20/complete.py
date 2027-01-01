"""Completion by rotations. All 55 coordinates are evaluated in parallel as bits."""
from rotate import *
def signature(A):
    v=[sum(((y>>i)&1)<<j for j,y in enumerate(population())) for i in range(11)]
    x=[0]*11;sg=0
    for i in A:
        on=v[i];hi=0
        for j in range(11):
            if G[i]>>j&1:
                on^=x[j]
                if j>i:hi^=x[j]
        sg^=on&hi;x[i]^=on
    assert not any(x)
    return sg
def orbit(A):return [signature(A[i:]+A[:i])for i in range(len(A))]
def grow(A):
    A=A[:];initial=orbit(A);R=rank(initial);history=[]
    while R<55:
        cols=orbit(A)
        for i in range(len(A)):
            mid=A[i:]+A[:i]
            for b in range(11):
                c=signature([b]+mid+[b])
                if rank(cols+[c])>R:break
            else:continue
            history.append([i,b]);A[i:i]=[b,b];R+=1;break
        else:raise AssertionError(R)
    assert rank(orbit(A))==55 and signature(A)==initial[0]
    check(G,r,A)
    return dict(startRank=rank(initial),finalRank=R,length=len(A),steps=history,word=A)
if __name__=='__main__':
    for A in [W,c['W']]:
        assert all(signature(A[i:]+A[:i])==sum(run(G,h,A[i:]+A[:i])[1]<<j for j,h in enumerate(population())) for i in range(len(A)))
    print(json.dumps([grow(A) for A in [W,c['W']]],separators=(',',':')))

