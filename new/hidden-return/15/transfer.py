"""Detect generic factoring of the surviving cross spectrum by rational linear algebra."""
from phase import *
from modes import S,z,T,components,transfer,classify
from support14 import forced

def test_map(labels,E):
    # Test all components without deletion. A pass still gives a sufficient bound.
    # Over C(z), Hermitian matrices span arbitrary matrices after complexification.
    # Columns correspond to the two cross entries AC*, CA* and the desired BC*.
    comp=list(components(E));cols=[]
    for part in comp:
        edges=[(u,v) for u in part for v in E[u] if v in part]
        D=S.Matrix([[int(v==k)-z*int(u==k) for u,v in edges] for k in part])
        L=S.Matrix([[labels[u][j] for u,v in edges] for j in range(3)])
        a=[list(map(S.cancel,L*v)) for v in D.nullspace()]
        a=[a[i] for i in S.Matrix(a).T.rref()[1]] if a else []
        for x,y in product(a,repeat=2):
            adj=lambda a:S.cancel(a.subs(z,1/z))
            cols.append([S.cancel(x[0]*adj(y[1])),S.cancel(x[1]*adj(y[0])),S.cancel(x[2]*adj(y[1]))])
    if not cols:return dict(status='empty or generically silent')
    M=S.Matrix(cols)
    piv=M.T.rref()[1]
    A=M[:,0:2];rank=A.rank()
    if len(piv)>rank:return dict(status='no factor',ranks=[rank,len(piv)])
    b,c=S.symbols('b c')
    expr=next(iter(S.linsolve((A,M[:,2]),b,c)))
    f,g=[S.cancel(q.subs({b:0,c:0})) for q in expr]
    assert all(S.cancel(a*f+b*g-u)==0 for a,b,u in cols)
    return dict(status='factor',coefficients=list(map(str,[f,g])),vertices=list(map(len,comp)))

def tile(x):
    k,b,c,d,a,e,f,g,j,i=map(F,x)
    assert 2+d-a+j-f==0
    r=(1+e)/2
    return (0<=a<=1 and d==-a and not b and f==1-a and j==-f and g==i==-c
            and abs(k)<=r and abs(c)<=1-r and abs(k)+abs(c)<=a)
def tests():
    d=read('phase');V=dict(enumerate(T))
    # Every edge on the square-zero slice.
    E={v:[w for w,(u,y,r) in V.items() if b+r==a-u] for v,(a,c,b) in V.items()}
    assert classify(V,E)['status']=='unbounded relaxation'
    x=d['tile']; assert tile(x) and not tile(d['impossible'])
    M,G=forced(x)
    f=test_map(V,E);assert f['status']=='factor'
    ctrl=test_map(V,{i:list(V) for i in V});assert ctrl['status']=='no factor'
    assert classify(M,G)['status']=='unbounded relaxation' and test_map(M,G)['status']=='factor'
    # Tile law hull from four constant, four alternating or independent choices.
    tests=[]
    for a in (0,1):
        for e in (-1,1):
            for sig in (-1,1):
                k=a*sig*(e==1);c=a*sig*(e==-1)
                w=[k,0,c,-a,a,e,1-a,-c,a-1,-c]
                assert tile(w) and cap(w,2)['status']=='yes'
                tests.append(w)
    save('transfer',dict(square=f,free=ctrl,forced=test_map(M,G),tiles=tests))
    print('Generic cross-spectrum factors on the tile graph and forced support, free graph rejected, 8 hull controls')
if __name__=='__main__':tests()
