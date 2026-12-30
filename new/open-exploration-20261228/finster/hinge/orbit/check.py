"""Check contact subgraphs, signed minima, and exact boost example."""
from itertools import product,combinations
from sympy import Rational as Q, Matrix,prod,symbols,cancel,expand,Poly
if not __debug__:raise SystemExit("enable assertions")
def dot(u,v):return sum(a*b for a,b in zip(u,v))
U=[u for u in product([-1,1],repeat=5) if prod(u)==1]
F=lambda u,i:tuple(x if r==i else -x for r,x in enumerate(u))
edges=lambda u:{v for v in U if dot(u,v)==1}
op=lambda u:{v for v in U if dot(u,v)==-3}
for u in U:
    assert len(edges(u))==10 and len(op(u))==5
    assert {F(u,i) for i in range(5)}==op(u)
    assert all(dot(v,w)==1 for v,w in combinations(op(u),2))
    for v in edges(u):assert len(op(u)&op(v))==2
    for j in range(5):
        group={v for v in U if v[j]==u[j]}
        assert len(group)==8 and op(u)&group=={F(u,j)}
        pairs={frozenset((v,F(v,j))) for v in U if v not in group}
        assert len(pairs)==4
        assert all(len(p&op(u))==len(p&edges(u))==1 for p in pairs)
    assert Matrix([list(v)+[1] for v in edges(u)]).rank()==5
    for v in op(u):
        assert Matrix([list(w)+[1] for w in U if w not in (u,v)]).rank()==6
print("16 vertices, 80 edges, 40 other pairs. 10 octets, external incidences and ranks verified.")
y,t=symbols("y t")
for n,g,var,scale,form in [(16,Q(3,2)+2*y,y/2,Q(32,625),1058+350*y-(2645+1316*y)*t),(10,1+7*y/5,2*y/5,Q(1,125),3645+980*y-(7290+2303*y)*t)]:
    H=n*t;A=n*(1+g);b=Q(7,50)
    assert not expand(4*(4+b*(A-2*n+H))-Q(47,50)*(H*(4+b*A)-b*n*n)-scale*form)
    slack=cancel(form.subs(t,(1+var)/(1+g))*(1+g))
    print(n,"slack numerator",slack)
    assert min(Poly(slack/y,y).all_coeffs())>0
p=Q(1,400)
h=2*p/(1-3*p*p);c=(1+3*p*p)/(1-3*p*p)
assert c**2-3*h*h==1
z=[c+u[0]*h for u in U] # in units sqrt(3/2)
a=[1+3*w*w/2 for w in z]
A=16/sum(1/w for w in a)
x=[Q(4,5)-2/w for w in a]
assert max(map(abs,x))<Q(1,40)
V=dot(x,x)/16
pi=L=0
for i,u in enumerate(U):
    for j,v in enumerate(U):
        z0=3*z[i]*z[j]/2
        m0=((c*u[0]+3*h)*(c*v[0]+3*h)+dot(u[1:],v[1:]))/2
        assert m0-z0==Q(dot(u,v)-3,2)
        if i!=j:assert abs(1+m0)<=z0
        gap=1+m0-z0
        if gap==0:pi-=Q(2,5)*(x[i]-x[j])**2/256
        else:assert gap**2>a[i]*a[j]/1600
        L+=(Q(7,50)*z0**2+max(0,(1+m0)**2-z0**2))*A**2/(256*a[i]*a[j])
assert L==Q(7,50)*(A-1)**2+A/4>Q(47,50)
assert Q(7,50)*V+pi<0
for k,v in zip(("A","V","Pi","tube margin","price gain"),(A,V,pi,Q(7,50)*V+pi,L-Q(47,50))):print(k,v)
