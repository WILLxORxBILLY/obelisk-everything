"""Same record, different memory.  States of the bosonic string and of the rival, seen by two waves and by three waves (D=4 momenta)."""
from six import *
import sympy as sp
x=sp.symbols('x')
def geg(poly,d):
    P=sp.Poly(poly,x); out={}; lam=sp.Rational(d-3,2)
    while not P.is_zero: J=P.degree(); g_=sp.Poly(sp.gegenbauer(J,lam,x),x); c=P.LC()/g_.LC(); out[J]=c; P=P-c*g_
    return out
def res(n):                                       # two waves in, two out: string part and rival part at level n
    X=sp.Rational(n+3,2)*(1-x)-1; a=sp.Integer((-1)**n)/sp.factorial(n); b=sp.Integer((-1)**(n-1))/sp.factorial(n-1)
    for k in range(1,n+1): a*=(X-k)
    for k in range(0,n-1): b*=(X-k)
    return sp.expand(a),sp.expand(b)
def interval(d,N):
    lo,hi=-sp.oo,sp.oo
    for n in range(2,N+1):
        a,b=res(n); ca,cb=geg(a,d),geg(b,d)
        for J in set(ca)|set(cb):
            p_,q_=ca.get(J,0),cb.get(J,0)
            if q_>0: hi=min(hi,p_/q_)
            elif q_<0: lo=max(lo,p_/q_)
    return lo,hi
print('two waves: the rival stays positive for e in')
for d in (4,10,25,26):
    print('   D=%2d:'%d,'   '.join('levels 2-%d: [%.5f, %.5f]'%((N,)+tuple(float(v) for v in interval(d,N))) for N in (4,8,16,24)))
dim=lambda J:2*J+1
print('level   seen by      string: states (bits)     rival e=-0.01: states (bits), negative ones')
for n,m in ((2,30),(3,66)):
    a,b=res(n); ca=geg(a,4); cr=geg(a-sp.Rational(-1,100)*b,4); c1=sum(dim(J) for J,v in ca.items() if v!=0); c2=sum(dim(J) for J,v in cr.items() if v!=0)
    print('  %d     two waves      %3d  (%.2f)              %3d  (%.2f)   negative %d'%(n,c1,np.log2(c1),c2,np.log2(c2),sum(dim(J) for J,v in cr.items() if v<0)))
    C=configs(4,n,np.random.default_rng(11),m); o=[]
    for e in (0.,-.01): ev=spectrum(table(n,C,F(e))); mx=ev[-1]; o.append(((abs(ev)>1e-10*mx).sum(),(ev<-1e-10*mx).sum()))
    print('  %d     three waves    %3d  (%.2f)              %3d  (%.2f)   negative %d'%(n,o[0][0],np.log2(o[0][0]),o[1][0],np.log2(o[1][0]),o[1][1]))
print('known string states at these levels that three momenta can reach (D=4): level 2: spin 2 + spin 0 = 6 ; level 3: spins 3, 1 and the two-index part = 7+3+3 = 13')
