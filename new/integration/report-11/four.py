"""Exact four-saving test. Input p is rational. The only field needed for the polynomial is Q(sqrt(p))."""
from fractions import Fraction as F
from functools import lru_cache
from math import ceil
from sympy import QQ,ZZ,Rational,sqrt
from sympy.polys.rings import ring
def invariant(A,C,U,v,W,M,x):
    L=M-W
    a=C**2-L*U**2
    b=-4*((x+U)*C+L*U)
    c=2*A*C+4*W*(x+U)**2-4*L*(v+W)
    d=-4*A*(x+U)
    e=A**2
    I=12*a*e-3*b*d*W+c**2
    J=72*a*c*e+9*b*c*d*W-27*a*d**2*W-27*b**2*e*W-2*c**3
    return (4*I**3-J**2).exquo(27*256*A**2*L**2)
def universal():
    R,x,M,v,d,U=ring('x,M,v,d,U',ZZ)
    D=invariant(M+v-d-U*x,1+v-d,U,v,1-v-x*x,M,x)
    assert D.degree(x)==10
    lead=sum(((c*x**0)*M**i*v**j*d**l*U**o for (k,i,j,l,o),c in D.items() if k==10),R.zero)
    assert lead==16*U**2*((M+2*v-2*d+1)**2-2*U**2*(M+1))
    return len(D)
def sg(t):return int(t>0)-int(t<0)
def pair(a,b,c,sign):
    # sign of a+b sqrt(c) in an ordered subfield
    u=sign(a);v=sign(b)
    if not u:return v
    if not v or u==v:return u
    return u*sign(a*a-c*b*b)
def changes(s):
    a=[i for i in s if i]
    return sum(x!=y for x,y in zip(a,a[1:]))

def decic(p):
    """Coefficient field, polynomial in unscaled x, interval upper endpoint squared, exact sign."""
    r=ceil(1/(1-p))
    s=Rational(p.numerator,p.denominator)
    beta=sqrt(s)
    D=QQ if beta.is_rational else QQ.algebraic_field(beta)
    B=D.from_sympy(beta);P=B*B
    q=D.one-P; t=D.one-(r-1)*q; u=D.one-B
    R,x=ring('x',D)
    W=R(q-t)-x*x
    # Restore units by multiplying normalized squared amplitudes by q.
    A=R(B-q)-x*u
    phi=invariant(A,R(B-(r-2)*q),R(u),R(t),W,R((r-2)*q),x)
    assert phi.degree()==10
    def sign(a):
        if D==QQ:return sg(a)
        c=a.to_list()
        return pair(c[-1],c[0],QQ.convert(s),sg) if len(c)==2 else sg(c[0]) if c else 0
    return D,phi,q-t,sign

def sturm(p):
    D,phi,delta,sign=decic(p)
    chain=[phi,phi.diff(0)]
    while True:
        nxt=-chain[-2].rem(chain[-1])
        if not nxt:break
        chain.append(nxt)
    def intervalSigns(f):
        a=b=D.zero
        for (i,),c in f.items():
            if i%2:b+=c*delta**(i//2)
            else:a+=c*delta**(i//2)
        return sign(f.get((0,),D.zero)),pair(a,b,delta,sign)
    left,right=zip(*(intervalSigns(f) for f in chain))
    return (left[0]==0 or right[0]==0 or changes(left)>changes(right)),left,right

def hermite(p):
    D,phi,delta,sign=decic(p)
    # Independent count, by the trace form of a single companion matrix.
    n=10
    c=[-phi.get((i,),D.zero)/phi.LC for i in range(n)]
    def mul(A,B):
        return [[sum((a*b for a,b in zip(r,col)),D.zero) for col in zip(*B)] for r in A]
    def tr(A):return sum((A[i][i] for i in range(n)),D.zero)
    I=[[D.one if i==j else D.zero for j in range(n)] for i in range(n)]
    M=[[I[(j+1)%n][i] if j<n-1 else c[i] for j in range(n)] for i in range(n)]
    V=I;mom=[]
    for i in range(22):
        mom.append(tr(V));V=mul(V,M)
    def signature(a,b):
        H=[[mom[i+j+a] if not b else delta*mom[i+j+a]-mom[i+j+a+2] for j in range(n)] for i in range(n)]
        V=I;sgs=[1]
        for k in range(1,n+1):
            V=mul(V,H);t=-tr(V)/D(k)
            for i in range(n):V[i][i]+=t
            sgs.append(sign(t))
        return changes(sgs)-changes([(-1)**i*x for i,x in enumerate(sgs)])
    return tuple(signature(a,b) for a in [0,1] for b in [0,1])

@lru_cache(None)
def four(p):
    # Can four dimensions be saved on 4(r-1)+1 edges?
    if p==1 or p<=F(1,2):raise ValueError('requires 1/2 < p < 1')
    v=1/(1-p)-(ceil(1/(1-p))-1)
    if v<=F(2,3):return True
    if v>F(4,5):return False
    return sturm(p)[0]
if __name__=='__main__':
    import sys
    p=F(sys.argv[1])
    print(four(p))
