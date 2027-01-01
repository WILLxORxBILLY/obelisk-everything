"""Exact quadratic-tower arithmetic for the three-seed counterexample.
No imports from the other computational studies. Reported brackets in 2^-24 units.
"""
from fractions import Fraction as F
import json
assert __debug__

def sign(v):
    if isinstance(v,Rad):
        a,b=sign(v.a),sign(v.b)
        if b==0:return a
        if a==0 or a==b:return b
        return a*sign(v.norm())
    return int(v>0)-int(v<0)

def div(a,b):
    if isinstance(b,Rad):
        n=b.norm()
        assert sign(n)!=0
        return a*Rad(div(b.a,n),div(-b.b,n),b.t)
    return a*F(1,b)

class Rad:
    """a+b sqrt(t), with subexpressions strictly lower in the tower."""
    def __init__(self,a,b,t):
        self.a,self.b,self.t=a,b,t
        self.level=t.level+1 if isinstance(t,Rad) else 1
    def norm(self):return self.a*self.a-self.b*self.b*self.t
    def __neg__(self):return Rad(-self.a,-self.b,self.t)
    def __sub__(self,r):return self+(-r)
    def __rsub__(self,l):return l+(-self)
    def __add__(self,r):
        if isinstance(r,Rad):
            if r.level>self.level:return r+self
            if r.level==self.level:
                assert self.t is r.t
                return Rad(self.a+r.a,self.b+r.b,self.t)
        return Rad(self.a+r,self.b,self.t)
    __radd__=__add__
    def __mul__(self,r):
        if isinstance(r,Rad):
            if r.level>self.level:return r*self
            if r.level==self.level:
                assert self.t is r.t
                return Rad(self.a*r.a+self.b*r.b*self.t,self.a*r.b+self.b*r.a,self.t)
        return Rad(self.a*r,self.b*r,self.t)
    __rmul__=__mul__
    def __truediv__(self,r):return div(self,r)
    def __rtruediv__(self,l):return div(l,self)

def root(r):
    assert sign(r)>0
    return Rad(0,1,r)
def interval(a):
    d=1<<24
    low,high=-128*d,128*d
    while low+1<high:
        t=(low+high)//2
        if sign(a*d-t)>=0:low=t
        else:high=t
    assert sign(a*d-low)>=0 and sign(high-a*d)>0
    return [low,low if sign(a*d-low)==0 else high]
def check(k):
    def K(A,B):
        d,x,z=A;e,u,v=B
        return k*(z*u-x*v),k*(z*e-d*v),k*(d*u-x*e)
    def same(A,B):return all(not sign(a-b)for a,b in zip(A,B,strict=True))
    def mul(a,A):return tuple(a*x for x in A)
    def radius2(P):return P[1]*P[1]+P[2]*P[2]
    def valid(P):
        r=radius2(P)
        return sign(P[0])>0 and sign(r-P[0]*P[0])>=0 and sign(1-r)>=0
    n=2*k*k*k
    w=root(2*n-1)
    f=w-2*k
    h=root(1+8*k*f)
    y=4*k/(1+h)
    assert sign(f)>0 and sign(y)>0 and not sign(f*y*y+y-2*k)
    A=(1,1-1/n,w/n)
    B=(1,1,0)
    C=(1,(1-y*y)/(1+y*y),-2*y/(1+y*y))
    assert all(not sign(radius2(P)-1)for P in [A,B,C])
    D=K(A,B);X=K(D,B);t=1/(2*k)
    assert same(X,mul(t,B)) and same(K(A,D),mul(t,A))
    for P in [A,B,D]:
        for Q in [A,B,D]:
            v=K(P,Q)
            assert same(v,mul(-1,K(Q,P)))
            assert valid(v)==any(P is i and Q is j for i,j in [(A,B),(A,D),(D,B)])
    assert same(K(K(A,D),K(D,B)),mul(t*t,D))
    L,H=K(A,X),K(X,C)
    out=K(L,H)
    assert same(out,X) and same(K(D,K(B,C)),mul(2*k,B))
    assert not valid(K(B,C)) and sign(radius2(K(B,C))-1)>0
    assert not valid(K(H,L)) and not valid(K(C,X))
    assert not same(K(K(A,mul(F(1,2),X)),K(mul(F(1,2),X),C)),mul(F(1,2),X))
    nodes=dict(A=A,B=B,C=C,D=D,X=X,L=L,H=H,illegalBC=K(B,C))
    nodes['return']=out
    result={}
    for name,P in nodes.items():
        assert valid(P)==(name!='illegalBC')
        d,x,z=P
        result[name]=dict(d=interval(d),x=interval(x),z=interval(z),r2=interval(radius2(P)),legal=valid(P))
    return result

print(json.dumps(dict(raw=check(F(4)),counted=check(4*root(3)/3)),separators=(',',':')))
