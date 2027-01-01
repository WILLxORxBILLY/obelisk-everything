"""Exact rational spectral brackets. SymPy supplies Sturm isolation. No float tests."""
from itertools import product
import sympy as s
from functools import lru_cache
Q = s.Rational
k = s.kronecker_product
b = s.Matrix([[5,1],[1,5]])/10
d = s.diag(2,-2)/5
B = k(b,b)
signs = (-1,1)
zz = list(product(signs,repeat=2))
m = {z:B+(z[0]*k(d,b)+z[1]*k(b,d))/2 for z in zz}
sig = {(z,i):B+z[i]*[k(d,b),k(b,d)][i] for z in zz for i in (0,1)}
tol = Q(1,10**26)

def add(*xs):
    return tuple(map(sum,zip(*xs)))

def mul(a,x):
    return tuple(sorted(a*y for y in x))

def neg(x):
    return mul(-1,x)

def lnunit(x):
    assert 1<=x<=2
    v = (x-1)/(x+1)
    a = sum(2*v**j/j for j in range(1,61,2))
    return a,a+2*v**61/(61*(1-v*v))

ln2 = lnunit(Q(2))

def info(x):
    assert 0<x<=1
    n = 0
    while x<1:
        x *= 2
        n += 1
    l,h = lnunit(x)
    return n-h/ln2[0],n-l/ln2[1]

def term(l,h):
    if h==0:
        return (Q(0),Q(0))
    assert 0<l<=h<=1
    return l*info(h)[0],h*info(l)[1]

def S(mat):
    assert mat.is_hermitian
    return entropy(tuple(mat.charpoly().all_coeffs()))

@lru_cache(None)
def entropy(coeff):
    poly=s.Poly.from_list(list(coeff),gens=s.Symbol('x'))
    # Keep endpoint denominators small, outward rounding only.
    def bracket(ab):
        l,h=ab
        l=s.floor(l/tol)*tol
        h=s.ceiling(h/tol)*tol
        return (l,h)
    roots = s.intervals(poly,eps=tol)
    assert sum(n for _,n in roots)==poly.degree()
    return add(*(mul(n,term(*bracket(iv))) for iv,n in roots))

def show(label,x):
    a,bx=x
    assert bx-a<Q(1,10**16)
    D=10**15
    print(label,'in',int(s.floor(a*D)),int(s.ceiling(bx*D)),'/ 10^15')

def avg(xs):
    return sum(xs,s.zeros(*xs[0].shape))/len(xs)

def blocks(z,c,q):
    a,h=z
    # E_y t y_c omega_y m_z(y)
    t0=k(d,b)+a*B/3+h*k(d,d)/2
    t1=k(b,d)+h*B/3+a*k(d,d)/2
    return (m[z]+q*[t0,t1][c])/4

def run():
    L=add((1,1),S(B),neg(S(m[1,1])))
    show('averaged-state converse',L)
    a,h=s.intervals(s.Poly(12*s.Symbol('x')**2-12*s.Symbol('x')+1),eps=tol)[0][0]
    C=add((Q(3,2),Q(3,2)),mul(Q(-1,2),add(term(a,h),term(1-h,1-a))))
    show('classical record',C)
    tau={}
    for z,i in sig:
        parts=[]
        for c,q in zz:
            coord=(c+1)//2
            origin=int((1-2*coord)*z[coord]*q<0)
            parts.append(2*blocks(z,coord,q) if i==origin else s.zeros(4))
        tau[z,i]=parts
        assert sum(parts,s.zeros(4))==sig[z,i]
    for z in zz:
        assert all(x*y==s.zeros(4) for x,y in zip(tau[z,0],tau[z,1]))
    mean=[avg(list(p)) for p in zip(*tau.values())]
    ent=[add(*(S(x) for x in parts)) for parts in tau.values()]
    assert all(a==ent[0] for a in ent)
    U=add(*(S(x) for x in mean),neg(ent[0]))
    show('flagged quantum upper',U)
    assert L[1]<U[0]<U[1]<C[0]
    print('8 input states, 4 blocks each, exact output and same-command orthogonality')
    print('SymPy',s.__version__)

if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("assertions required")
    run()
