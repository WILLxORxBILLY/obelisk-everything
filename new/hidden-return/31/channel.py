"""Exact Gram, probability and positivity controls for the two addressed stages."""
from fractions import Fraction as Q
from solver import *
def certified(t,u):
    return t<=Q(1,15) and u<=Q(1,15) and t*(14+9170000*u)<=Q(223,225)*(1-Q(2240,171)*u)
def gap(t,u):
    return Q(100,9)*t+385*Q(2976,16220)*t*u
def main():
    W=(210*U+75*P-1068*I).reshape(120,1225)
    r=P.reshape(120,1225)
    assert (r@r.T==768*np.eye(120,dtype=np.int64)+16).all()
    # span test by the orthogonal projection formula
    def in_span(X):
        a=X@r.T
        return (((168*a-a.sum(axis=1,keepdims=True))@r)==168*768*X).all()
    assert in_span(W) and in_span(d)
    G=W@W.T;J=np.eye(120,dtype=np.int64)
    a,b=62380800,91411200
    assert not G.sum(0).any()
    assert ((G-a*J)@(G-b*J)==(a*b)//120).all()
    assert a>7*2800**2 and 115*24<400*7
    assert not W.sum(0).any()
    assert (W@d.T==14592*(15*signs[O]+1)).all()
    assert Q(14592*15,128*7*2800)==Q(171,1960)
    assert (P@U==8*P).all()
    assert not (d.T@R).any()
    assert (d@d.T*540==128**2*(9*(540*np.eye(135,dtype=int)-4-5*R)+756)).all()
    # two comparison classes for fixed detector 1.
    s=signs[1]
    for sig,table in [(1,[3456,1152,1664]),(-1,[0,2304,1792])]:
        Z=d[s==sig].sum(0).reshape(35,35)
        for proj,x in zip([4*P[0],7*(8*I-U[0]),112*I-4*P[0]-7*(8*I-U[0])],table):
            assert (Z@proj==x*proj).all()
    cap=Q(3,49)+Q(33,1176)
    assert cap<Q(9,100)
    assert Q(45,13000)<Q(1,280) and 35*135 < (3*Q(7,8)*49)**2
    assert Q(3*1960*8,171*7)+Q(1,15)*6<40
    assert Q(9815,10000)+Q(1,225)<Q(223,225)
    m,ids,meta,den=allrows()
    assert int(m[0,1225+35*13+11])==-2976 and den[0,1]==16220
    # Check every parent, including a true shortest path to the fixed read.
    for f,(seed,w) in parents.items():
        y=seed
        for j in w:y=turn(j,y)
        assert y==f and h[seed]+len(w)==h[f]
    assert len([a for a in O if len(rootpaths[a])<=6])==115
    tests=[(3200,3200),(15,20000000),(6000000,15),(15,15)]
    for i,j in tests:
        t,u=Q(1,i),Q(1,j)
        assert certified(t,u)==((i,j)!=(15,15))
        assert (gap(t,u)>1)==((i,j)==(15,15))
        for x in [-1,1]:
            for y in [-1,1]:
                def prob(v,a):
                    return [Q(1,225),(1+v*a)/2-Q(1,225),(1-v*a)/2]
                out=[v*w for v in prob(t,x)for w in prob(u,y)]
                assert min(out)>0 and sum(out)==1
                assert sum(v*e for v,e in zip(out,[1,1,-1,1,1,-1,-1,-1,1]))==t*u*x*y
    print('Frame, terminal Gram, class means, 115 second questions and all 58 suffix assignments checked.')
    print('Sufficient pairs by denominators',tests[:-1], 'excluded at (15,15), ratio',gap(Q(1,15),Q(1,15)))
if __name__=='__main__':main()
