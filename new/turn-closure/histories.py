"""Extra cross-checks for Sections 6, 12 and 13."""
from words import *

def histories():
    # Four distinct full rank graphs on one support. All four simultaneous
    # projections of the free orbit are tested against the direct product.
    L=[table(4,i)for i in range(64) if rank(table(4,i))==4 and len(active(table(4,i)))==4][:4]
    P=set(itertools.product(*[sorted(x[0] for x in explore([G]))for G in L]))
    assert len(L)==4 and P==set(explore(L))
    print('higher rank four-way product',list(map(mask,L)),len(P))
    for n in range(3,8):
        R=list(itertools.product(range(3),repeat=n-1))
        V={v+((-sum(v))%3,)for v in R}
        for j in range(n):assert {v[:j]+v[j+1:] for v in V}==set(R)
        # A spanning set of active translations and the inversion at zero.
        gens=[(0,)*n]+[tuple(int(i==j)for i in range(n-1))+(2,)for j in range(n-1)]
        q=gens[:];known=set(q)
        for v in q:
            for a in gens:
                w=tuple((2*x-y)%3 for x,y in zip(a,v))
                if w not in known:known.add(w);q.append(w)
        assert V==known
        print('global color constraint',n,len(V),'each omitted-cut projection full')
    # Four rank-two cases with a common support. The two extra colors are binary inputs.
    A=list(itertools.product((0,1),repeat=2))
    X=[(0,1,x,y)for x,y in A]
    states=[(0,)*4]
    for w in states:
        for j in range(4):
            v=tuple((2*x[j]-y)%3 for x,y in zip(X,w))
            if v not in states:states.append(v)
    span={tuple((i+j*x+h*y)%3 for x,y in A)for i,j,h in itertools.product(range(3),repeat=3)}
    assert span==set(states) and (0,0,0,2) not in span
    print('rank two, common support',len(states),'of 81, AND omitted')
histories()
