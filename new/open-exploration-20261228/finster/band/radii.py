"""Allow every radius. Enclose thin, genuinely four-eigenvalue spectra."""
from flint import arb as B, arb_mat,ctx
from math import comb
from functools import lru_cache
from pathlib import Path
from collections import Counter
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'cells'))
from contact import W, read, shift
ctx.prec=112
# eps bounds both xi and |d|; permit a small absolute width even at w=1.
rel=B(2)**-18
tiny=B(2)**-56
eps=rel+tiny
one=B(1)
def radius(r):return B(0,r.abs_upper())
class Aff:
    def __init__(self,c,x=0,y=0,e=0):
        self.c,self.x,self.y,self.e=B(c),B(x),B(y),B(e)
    def val(self):return self.c+radius(abs(self.x)+abs(self.y)+self.e)
    def __add__(a,b):
        if isinstance(b,Aff):return Aff(a.c+b.c,a.x+b.x,a.y+b.y,a.e+b.e)
        return Aff(a.c+b,a.x,a.y,a.e)
    __radd__=__add__
    def __neg__(a):return Aff(-a.c,-a.x,-a.y,a.e)
    def __sub__(a,b):return a+(-b)
    def __rsub__(a,b):return (-a)+b
    def __mul__(a,b):
        if not isinstance(b,Aff):return Aff(a.c*b,a.x*b,a.y*b,a.e*abs(b))
        err=(abs(a.c)*b.e+abs(b.c)*a.e+
             (abs(a.x)+abs(a.y)+a.e)*(abs(b.x)+abs(b.y)+b.e))
        return Aff(a.c*b.c,a.c*b.x+a.x*b.c,a.c*b.y+a.y*b.c,err)
    __rmul__=__mul__

def coefficients(fn):
    C={}
    for n,p in read(fn):
        assert all((v-p.get(k[3:]+k[:3],B(0))).contains(0) for k,v in p.items())
        m=max(max(k[0],k[3]) for k in p)+1
        T=arb_mat(m,m)
        deriv=[arb_mat(m,m) for _ in range(2)]
        err=B(0)
        for (i,a,b,j,c,d),v in p.items():
            degree=a+b+c+d
            if degree==0:T[i,j]=v
            elif degree==1:
                if a+b:deriv[b][i,j]=v
            else:err+=abs(v)*eps**degree*W**(i+j)
        C[n]=T,err,deriv
    return C

@lru_cache(maxsize=512)
def trans(k,n,m):
    h=one/(2*n)
    c=(2*k+1)*h-W
    return arb_mat([[comb(i,j)*h**j*(c**(i-j) if i>j else 1) if j<=i else 0
                     for j in range(m)] for i in range(m)])

def shape(T,err,deriv,i,j,n):
    m=T.nrows()
    L=trans(i,n,m).transpose()
    Z=trans(j,n,m)
    U=L*T*Z
    for D in deriv:
        V=L*D*Z
        err+=eps*sum(abs(x) for x in V.entries())
        V=L*D.transpose()*Z
        err+=eps*sum(abs(x) for x in V.entries())
    if m==1:return Aff(U[0,0],e=err)
    E=err+sum(abs(U[k,l]) for k in range(m) for l in range(m) if k+l>=2)
    return Aff(U[0,0],U[1,0],U[0,1],E)
def chord(i,n,x):
    l=(1-(one*i/n)**2).sqrt()
    r=(1-(one*(i+1)/n)**2).sqrt()
    return Aff((l+r)/2,(r-l)/2 if x else 0,0 if x else (r-l)/2)

def correction(b,tmax,d,f):
    # nonnegative upper bound on b*(b-tau)*(-d-f*tau)
    l=d.lower(); m=f.lower()
    t=b.min(tmax)
    if l>=0 and l+m*t>=0:return B(0)
    u=B(0).max(-l*b*b).max(-b*(b-t)*(l+m*t))
    if m<0:
        vertex=(b-l/m)/2
        if not (vertex<0 or vertex>t):
            u=u.max(-b*(b-vertex)*(l+m*vertex))
    return u

def test(C,i,j,n,delta):
    w=Aff(B(2*i+1)/(2*n),one/(2*n))
    v=Aff(B(2*j+1)/(2*n),0,one/(2*n))
    if abs(w.val()-W)<B('.01') and abs(v.val()-W)<B('.01'):return 'local'
    L=chord(i,n,True)*chord(j,n,False)*(1-80*rel**2)-6*tiny.sqrt()
    H=1+(w*w+v*v)*.5
    A,Y,X,D,E,F,G,R=[shape(*C[k],i,j,n) for k in 'ABCDEFGR']
    T=(1-w*w)*(1-v*v)*.125+Aff(0,e=3*eps**2)
    h=2-D+E
    for sign in (1,-1):
        g=sign*(A-Y+X)
        M=sign*(2*A-Y)
        hmax=H.val().upper()
        lo=h.val()-(M.val()*hmax).max(0)
        if not (lo>0 and lo+g.val().min(0)*hmax/2>0):return 'P'
        loss=abs(g.val())**2*eps**2/(4*lo)+2*eps**2*abs(R.val())
        u3=M*.25-sign*A
        u2=.875+delta-D-h*.25
        u1=(M-g*.5)*T-sign*F
        u0=F*w*v-G-h*T
        tm=(1+sign*w*v).val().upper()
        q=(D+E).val()-abs(g.val())*eps.sqrt()/2
        def price(b):
            return (2*correction(b,tm,D.val(),sign*A.val())).max(
                   correction(b,tm,q,sign*Y.val()))
        def value(t):return ((u3*t+u2)*t+u1)*t+u0
        def gradient(t):return (3*u3*t+2*u2)*t+u1
        def piece(l,r,k):
            penalty=price(r.val().upper())+loss
            f=value(l)
            if f.val()>penalty and value(r).val()>penalty and (
                f+gradient(l)*(r-l)*(one/3)).val()>penalty and (
                value(r)-gradient(r)*(r-l)*(one/3)).val()>penalty:return True
            if k==0:return False
            mid=(l+r)*.5
            return piece(l,mid,k-1) and piece(mid,r,k-1)
        if not piece(L,H,3):return '+' if sign>0 else '-'
    return 'positive'
def run(fn,limit=11):
    C=coefficients(fn)
    delta=shift(fn)
    queue=[(0,0)]
    for k in range(limit+1):
        n=2**k;ns=Counter();nextq=[];first=[]
        for i,j in queue:
            ans=test(C,i,j,n,delta)
            ns[ans]+=1 if i==j else 2
            if ans not in ('positive','local'):
                if len(first)<4:first.append((i,j,ans))
                nextq.extend((2*i+a,2*j+b) for a,b in [(0,0),(0,1),(1,0),(1,1)] if 2*i+a<=2*j+b)
        print(n,sorted(ns.items()),first,flush=True)
        if not nextq:return True
        if len(nextq)>20000:return False
        queue=nextq
    return False
if __name__=='__main__':assert run(sys.argv[1])
