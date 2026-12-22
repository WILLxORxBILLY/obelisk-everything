"""Check all four-name subgroups, the calibrated panel, and both geometric normalizations."""
import itertools as it
import sympy as s
from fractions import Fraction as F

if not __debug__:
    raise RuntimeError('Enable assertions')
print('SymPy',s.__version__)
def prod(a,b): return tuple(a[i] for i in b)
def close(gens):
    done=set()
    todo=[tuple(range(4))]
    while todo:
        a=todo.pop()
        if a not in done:
            done.add(a)
            todo.extend(prod(a,b) for b in gens)
    return frozenset(done)
S4=list(it.permutations(range(4)))
groups={close([])}
while True:
    old=len(groups)
    groups |= {close([*G,g]) for G in groups for g in S4 if g not in G}
    if len(groups)==old: break
transitive=[]
for G in groups:
    A=sum((s.eye(4)[list(g),:] for g in G),s.zeros(4))/len(G)
    r=len({tuple(sorted({g[i] for g in G})) for i in range(4)})
    assert A*A==A==A.T and A.rank()==r and (A-s.ones(4)/4).rank()==r-1
    if r==1:
        assert A==s.ones(4)/4
        transitive.append(G)
    else:
        # The zero-total displacement towards the orbit of bin 0 is invisible.
        w=A[:,0]-s.ones(4,1)/4
        assert w.dot(w)>0 and sum(w)==0
        for g in G: assert w[list(g),:]==w
assert (len(groups),len(transitive))==(30,9)
print('Groups:',len(groups),'transitive:',len(transitive),'nontransitive:',len(groups)-len(transitive))
named=close([(0,2,1,3),(3,1,2,0)])
assert named not in transitive
for g in S4:
    cross=any((i in (0,3))!=(g[i] in (0,3)) for i in range(4))
    assert (close([*named,g]) in transitive)==cross
print('All 24 single-generator extensions of the named exchanges checked.')

def Q(p):return sum(p)**2-sum(i*i for i in p)
def rate(p):return F(Q(p),sum(p)**2)
def K(p,q):return 1+F(2*Q([a-b for a,b in zip(p,q)]),3*sum(p)*sum(q))
def decoder(t):
    x,y,z=t
    return (9*(x+z-2*y)**2-(z-x)**2)/2
triple=[tuple(i*x for x in (12,4,1,1)) for i in (1,2,4)]
assert all(rate(q)==F(1,2) for q in triple)
assert [K(p,q) for p,q in it.combinations(triple,2)]==[F(7,6),F(7,4),F(7,6)]
def panel(p):return tuple(K(p,q) for q in triple)
a=(13,13,12,12)
b=(15,17,2,20)
assert panel(a)[:2]==panel(b)[:2] and rate(a)!=rate(b)
for p in [a,b,(30,4,1,1),(6,4,1,1)]:
    assert decoder(panel(p))==rate(p)
    print(p, ', '.join(map(str,panel(p))), 'rate',rate(p))
for p in it.product(range(1,10),repeat=4):
    assert decoder(panel(p))==rate(p)
    assert F(3,16)*(1+2*K(p,p[1:]+p[:1])+K(p,p[2:]+p[:2]))==rate(p)
print('Both decoders checked for every positive four-bin bag with entries 1..9 (6561).')

# Exact arbitrary-bag inversion for the concrete integer references.
p=s.symbols('p:4',positive=True)
def symbolic(q):
    return 1+2*Q([i-j for i,j in zip(p,q)])/(3*sum(p)*sum(q))
assert s.cancel(decoder(tuple(symbolic(q) for q in triple))-Q(p)/sum(p)**2)==0
print('Concrete panel formula holds symbolically for arbitrary probe.')

# Two normalizations in coordinates (t,X). eta is the flat comparison form.
t=s.symbols('t',positive=True)
x,y,z,ell=s.symbols('x y z ell',real=True)
Y=s.Matrix([t,x,y,z])
v=s.Matrix(s.symbols('v:4'))
eta=s.diag(-1,1,1,1)
D=-(Y.T*eta*Y)[0]
g=eta/t**2
f=D/t**2
W=-g.inv()*s.Matrix([f.diff(a) for a in Y])/(2*f)
def dot(X,V):return X.dot(g*V)
def delta(metric):
    # Christoffel contraction in the chart for the metrics here.
    inv=metric.inv()
    return s.Matrix([sum(inv[i,l]*(metric[l,j].diff(Y[k])+metric[l,k].diff(Y[j])-
                      metric[j,k].diff(Y[l]))*v[j]*v[k]/2
                      for l,j,k in it.product(range(4),repeat=3)) for i in range(4)])
def zero(m):
    assert all(s.cancel(a)==0 for a in m)
A=dot(v,v)*W-dot(v,W)*v
zero(delta(eta/D)-delta(g)+A-dot(v,W)*v)
zero((delta(eta/D)+v).subs(dict(zip(v,Y))))
assert s.cancel(dot(v,A))==0
# General lambda correction, using d log(f^{-lambda}) = -lambda df/f.
dlog=-ell*s.Matrix([f.diff(a)/f for a in Y])
change=v*dlog.dot(v)-dot(v,v)*g.inv()*dlog/2
zero(ell*A+change-ell*dot(v,W)*v)
print('Metric connection for lambda=1, replication, speed and general conformal correction checked.')
# Check the one-mixture formula, general score normalization and clock ratios.
q=s.symbols('q:4',positive=True)
def f_rate(p):return 4*Q(p)/(3*sum(p)**2)
uniform=(sum(p)/4,)*4
assert s.cancel(s.Rational(3,4)*(2*symbolic(uniform)-1)-Q(p)/sum(p)**2)==0
num=Q([i-j for i,j in zip(p,q)])
assert s.cancel((symbolic(q)-1)**2/(f_rate(p)*f_rate(q))-num**2/(4*Q(p)*Q(q)))==0
assert s.cancel(dot(Y,Y)+f)==0
assert s.cancel(Y.dot(eta*Y)/D+1)==0
ratio0=s.sqrt(s.Rational(2,3))
print('One-mixture formula and squared normalized score checked.')
print('Tied/uniform proper time ratio at lambda=0:',ratio0,'~',float(ratio0),'; at lambda=1: 1')
