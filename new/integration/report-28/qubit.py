"""Rational matrices. The rate is enclosed from the actual aggregate spectrum."""
from math import isqrt
import json,sys
sys.path.insert(0,'inputs')
from bloch import s,Q,S,term,add,mul,ln2
I=s.eye(2);X=s.Matrix([[0,1],[1,0]]);Y=s.Matrix([[0,-s.I],[s.I,0]]);Z=s.diag(1,-1)
b=Q(3,5);t=Q(4,5);p=Q(4,5);q=1-p
def state(a,u,r):
    return (I+b*Z+u*r*a)/2
def trE(m):
    return s.Matrix(2,2,lambda i,j:m[2*i,2*j]+m[2*i+1,2*j+1])
def words(phi):
    return s.Matrix([[0,phi.conjugate()],[phi,0]])
def pair(A):
    return [s.kronecker_product(state(A,u,t),(I+u*A)/2)for u in [1,-1]]
def mean(xs):return sum(xs,s.zeros(4))/len(xs)
def grid(bound):
    return [int(s.floor(bound[0]*10**17)),int(s.ceiling(bound[1]*10**17))]
def run():
    for A in [X,Y,words(Q(3,5)+s.I*Q(4,5))]:
        x,y=pair(A)
        assert all(s.simplify(r)==s.zeros(4)for r in (x*x-x,y*y-y,x*y))
        assert trE(x)==state(A,1,t) and trE(y)==state(A,-1,t)
        assert trE(mean([x,y]))==(I+b*Z)/2
        a=s.diag(1,s.sqrt(1-b));l=s.Matrix([[0,s.sqrt(b)],[0,0]])
        assert a.H*a+l.H*l==I
        for u in [1,-1]:
            w=(I+u*A)/2
            assert s.simplify(a*w*a.H+l*w*l.H-state(A,u,s.sqrt(1-b)))==s.zeros(2)
    M=mean(pair(X)+pair(Y))
    assert M.eigenvals()=={Q(0):1,Q(1,10):1,Q(2,5):1,Q(1,2):1}
    direct=grid(S(M))
    exact=grid(add((Q(1),Q(1)),mul(Q(1,2),add(term(q,q),term(p,p)))))
    assert direct==exact
    for f,g in [(Q(3,5)+Q(4,5)*s.I,Q(5,13)+Q(12,13)*s.I),(s.I,s.I),(s.I,1),(1,s.I)]:
        L=mean(pair(X)+[s.kronecker_product(state(words(f),u,t),(I+u*words(g))/2)for u in [1,-1]])
        e=s.symbols('e');poly=1
        for z in [f*g,f/g]:poly*=((4*e-1)**2-(p+q*z)*(p+q/z))/16
        assert s.simplify(L.charpoly(e).as_expr()-poly)==0
    z=Q(7,10)
    assert state(X,1,z).det()==Q(3,80)
    den=10**32;v=isqrt(2*den*den//5)
    lower=grid(((z-Q(v+1,den))**2/(8*ln2[1]),(z-Q(v,den))**2/(8*ln2[0])))
    assert lower[0]>82*10**12
    return dict(spectrum=['0','1/10','2/5','1/2'],rate=direct,grid=17,faithful_excess_lower=lower)
if __name__=='__main__':print(json.dumps(run(),sort_keys=True))
