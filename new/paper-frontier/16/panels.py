"""All minimum trace panels and shortest independent preparation costs."""
from frontier import *
from scan import generators
G,r,w=json.load(open('frontier.json'))['seven']
Q,S=generators(G,1);Y=guards(G,1)
A={sum(((x&g).bit_count()%2)<<i for i,g in enumerate(G)):x for x in range(128)}
Z=squares(7)
def cross(i,j):return (A[i]&j).bit_count()%2
def cliques(xs,P=()):
    if len(P)==7:
        assert reduce(xor,[Z[y] for y in P])==trace(G)
        yield P
        return
    for i,x in enumerate(xs):
        yield from cliques([j for j in xs[i+1:] if cross(x,j)],P+(x,))
if __name__=='__main__':
    panels=list(cliques(sorted(Y)))
    assert len(panels)==288
    paths={0:''}
    for i in range(63):
        for j,s in enumerate(S):
            k=s[i]>>1
            if k not in paths:paths[k]=paths[i]+str(j)
    assert len(paths)==63
    price={Y[i]:len(t) for i,t in paths.items()}
    scores=[(sum(price[y] for y in P),P) for P in panels]
    cost,P=min(scores);hist=Counter(c for c,p in scores)
    print(json.dumps(dict(count=len(panels),price=cost,prices=[v for v,p in scores],best=P,paths=[paths[Y.index(y)] for y in P],
        bits=[run(G,y,w)[1] for y in P],hist=dict(sorted(hist.items())),panels=panels),separators=(',',':')))

    # On a single recipient, revisit the junction before calling the last leaf.
    # Append the reversed route from that leaf to the root. One final sign.
    L=['','0','4','1','2','5','56']
    path='';seen=[]
    for block in L:
        path+=block
        x,_,_=run(G,1,path)
        seen.append(Y[Q.index(x)])
    assert sorted(seen)==list(P)
    for word,mask in (s.split() for s in open('full.txt')):
        combined=''.join(b+word for b in L)+'62140'
        assert len(combined)==7*len(word)+12
        x,z,_=run(G,1,combined)
        assert x==0 and z==int(len(word)==55)
