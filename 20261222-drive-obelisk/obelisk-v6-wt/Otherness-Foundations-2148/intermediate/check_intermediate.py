"""Exact algebraic certificates for E_6 and E_7. Standard Python 3.9+."""
from itertools import combinations, product, permutations
from fractions import Fraction as F
from collections import Counter
from math import prod

# Integer polynomials in the active edge weights, root x, and mixture t.
# Tuples of variable indices, with repetitions, encode monomials.
class Poly(dict):
    @staticmethod
    def var(j): return Poly({(j,):1})
    def __neg__(self): return Poly({u:-v for u,v in self.items()})
    def __add__(self,q):
        out=Poly(self)
        for v,k in poly(q).items():
            out[v]=out.get(v,0)+k
            if not out[v]: del out[v]
        return out
    __radd__=__add__
    def __sub__(self,q): return self+(-q)
    def __rsub__(self,q): return -self+q
    def __mul__(self,q):
        out=Poly()
        for u,k in self.items():
            for v,l in poly(q).items():
                t=tuple(sorted(u+v))
                out[t]=out.get(t,0)+k*l
                if not out[t]: del out[t]
        return out
    __rmul__=__mul__
    def __pow__(self,n):
        return prod([self]*n, start=poly(1))
    def d(self,j):
        out=Poly()
        for u,k in self.items():
            if j in u:
                i=u.index(j)
                out[u[:i]+u[i+1:]]=k*u.count(j)
        return out
    def at(self,z):
        return sum((k*prod(z[i] for i in u) for u,k in self.items()), F(0))
    def key(self):
        return tuple(sorted(self.items()))
    # For points of infinity norm <= 5, these bound the first and second
    # total derivative norms via the sum of absolute entries.
    def bound(self,order):
        return sum(abs(k)*prod(range(len(u)-order+1,len(u)+1))*5**(len(u)-order)
                   for u,k in self.items() if len(u)>=order)
def poly(q):
    if isinstance(q,Poly): return q
    assert isinstance(q,int)
    return Poly({():q}) if q else Poly()

def edges(k):
    return tuple((i,j) for i,j in combinations(range(6),2) if i+j<=k+1)
def group(k,i,j):
    if k==6:
        if j<3: return 0
        if i>=3: return 3
        return 1 if j<5 else 2
    return int(j>=4)
def pf(A,I):
    if not I: return 1
    return sum((-1)**(j+1)*A[I[0],I[j]]*pf(A,I[1:j]+I[j+1:]) for j in range(1,len(I)))
def invariants(k,w,bits):
    A={e:w[group(k,*e)]*s for e,s in zip(edges(k),(1,)*5+bits)}
    A.update({e:0 for e in combinations(range(6),2) if e not in A})
    return pf(A,tuple(range(6))),sum(pf(A,I)**2 for I in combinations(range(6),4))

def inverse(M):
    n=len(M)
    A=[row+[F(i==j) for j in range(n)] for i,row in enumerate(M)]
    for j in range(n):
        i=next(i for i in range(j,n) if A[i][j])
        A[i],A[j]=A[j],A[i]
        A[j]=[x/A[j][j] for x in A[j]]
        for i in range(n):
            if i!=j:
                A[i]=[x-y*A[i][j] for x,y in zip(A[i],A[j])]
    B=[row[n:] for row in A]
    for i,j in product(range(n),repeat=2):
        assert sum(B[i][r]*M[r][j] for r in range(n))==int(i==j)
    return B

# Rational centers, in order b,c,d,x,t (k=6) or b,x,t (k=7). Weight a=1.
centers={
6:['0.655625680383169791388308474356364854052578868420284925969527379685519048421',
   '0.294021218058157878153707528310300752548995173228860847146625674389728742573',
   '0.360271020728768458761846818165367937631677385713277150009337827269933554155',
   '3.55972075307142432037046820657476119307044798520556022077296316926536966858',
   '0.379667238543467107548782667211578644373907458099485912976869541650274982958'],
7:['0.484574972112578373661715575850187639759697215616876996653258730685918057544',
   '4.28260657955282544220602928420505715357679793792575675855038116825920268024',
   '0.709754955146686507050073239747574370299999113665485228171420007983686905277']}
R=F(1,10**50)
def positive(p,z):
    return p.at(z)>R*p.bound(1)

def direct_determinant(k,bits):
    # Independent spot test. Use integer orbit weights (1,2,3,4) truncated
    # to the number of classes. Expand det(3I-S) by exact elimination.
    A=[[3*int(i==j) for j in range(6)] for i in range(6)]
    for (i,j),e in zip(edges(k),(1,)*5+bits):
        A[j][i]=e*(1+group(k,i,j))
        A[i][j]=-A[j][i]
    old=1
    for i in range(5):
        for j in range(i+1,6):
            for t in range(i+1,6):
                v=A[j][t]*A[i][i]-A[i][t]*A[j][i]
                assert v%old==0
                A[j][t]=v//old
        old=A[i][i]
    return A[5][5]

def verify_orbits(k):
    E=set(edges(k))
    orbits={e:set() for e in E}
    for pi in permutations(range(6)):
        images={e:tuple(sorted((pi[e[0]],pi[e[1]]))) for e in E}
        if set(images.values())==E:
            for e,v in images.items(): orbits[e].add(v)
    assert all(orbits[e]=={f for f in E if group(k,*e)==group(k,*f)} for e in E)

def check_sextic(z,P,Q):
    b=Poly.var(1)
    u=b**2
    w=2-4*u-u**2
    R6=u**6-2*u**5+18*u**4+24*u**3-100*u**2+56*u-8
    def sub(p,degree):
        # Set a=1, x=w/u, clear u**degree.
        assert all(3 not in term and term.count(2)<=degree for term in p)
        return sum(c*b**term.count(1)*w**term.count(2)*u**(degree-term.count(2))
                   for term,c in p.items())
    assert sub(P-Q,1)==poly(0)
    assert sub(P,4)==(u**2+2*u-2)*R6
    l,h=F(2348,10000),F(2349,10000)
    assert l<(z[1]-R)**2<(z[1]+R)**2<h
    assert h**2+2*h-2<0
    coeff=[-8,56,-100,24,18,-2,1]
    def s(x): return sum(c*x**i for i,c in enumerate(coeff))
    assert s(l)<0<s(h)
    assert sum(i*c*(l if c>0 else h)**(i-1) for i,c in enumerate(coeff) if i)>0
    print('k 7 sextic reduction and unique root 0.2348 < u < 0.2349 verified')

def prove(k):
    z=[F(1)]+[F(s) for s in centers[k]]
    assert all(R<y<5-R for y in z) and z[-1]<1-R
    r=len(z)-2
    m=[sum(group(k,*e)==j for e in edges(k)) for j in range(r)]
    assert m==([3,6,3,1] if k==6 else [6,8])
    W=[Poly.var(j) for j in range(r)]
    x,t=Poly.var(r),Poly.var(r+1)
    A=sum(n*w**2 for n,w in zip(m,W))
    verify_orbits(k)
    sample=[i+1 for i in range(r)]
    classes=Counter()
    witnesses={}
    for bits in product((-1,1), repeat=len(edges(k))-5):
        pf6,B=invariants(k,W,bits)
        assert direct_determinant(k,bits)==3**6+A.at(sample)*3**4+B.at(sample)*9+pf6.at(sample)**2
        if pf6.at(z)<0: pf6=-pf6
        assert not pf6 or positive(pf6,z)
        P=x**4-2*A*x**2-8*pf6*x+A**2-4*B
        classes[P.key()]+=1
        witnesses.setdefault(P.key(),bits)
    assert sum(classes.values())==(256 if k==6 else 512)
    assert len(classes)==(15 if k==6 else 13)
    winners=[]
    print('k',k,'multiplicities',m,'normalized signings',sum(classes.values()),'quartics',len(classes))
    for key,count in classes.items():
        P=Poly(dict(key))
        assert positive(P.d(r),z) and positive(P.d(r).d(r),z)
        if not positive(P,z): winners.append(P)
    winners.sort(key=lambda P:classes[P.key()],reverse=(k==7))
    assert [classes[P.key()] for P in winners]==([12,24] if k==6 else [24,16])
    for P in winners:
        print('co-maximal sign pattern', ''.join('+' if v>0 else '-' for v in witnesses[P.key()]),
              'class size',classes[P.key()])
    P,Q=winners
    if k==7: check_sextic(z,P,Q)
    # A root of both characteristic polynomials, with mixed derivatives
    # proportional to orbit sizes m. Differentiate BEFORE fixing a=1.
    J=[t*P.d(i)*Q.d(r)+(1-t)*Q.d(i)*P.d(r) for i in range(r)]
    equations=[P,Q]+[m[0]*J[i]-m[i]*J[0] for i in range(1,r)]
    D=[[p.d(j).at(z) for j in range(1,len(z))] for p in equations]
    L=inverse(D)
    residual=max(abs(sum(a*p.at(z) for a,p in zip(row,equations))) for row in L)
    contraction=R*max(sum(abs(a)*p.bound(2) for a,p in zip(row,equations)) for row in L)
    assert residual<R/10**20 and contraction<F(1,10**35)
    assert residual+R*contraction<R
    print('radius 1e-50, correction <1e-70, Lipschitz constant <1e-35')
    # Enclose optimum x divided by total edge weight.
    total=sum(n*y for n,y in zip(m,z))
    delta=R*sum(m[1:])
    lo=(z[-2]-R)/(total+delta)
    hi=(z[-2]+R)/(total-delta)
    N=10**45
    a=(lo*N)//1
    assert F(a,N)<lo<hi<F(a+1,N)
    print(f'0.{a:045d} < b_{k} < 0.{a+1:045d}')

if __name__=='__main__':
    if not __debug__: raise SystemExit('Do not run with -O')
    for k in [6,7]: prove(k)
