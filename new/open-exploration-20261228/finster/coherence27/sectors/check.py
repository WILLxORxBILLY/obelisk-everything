"""Reports 177 and 178, exact inequalities and direct ordered products."""
import sympy as s
from itertools import product,combinations
from csv import writer
assert __debug__
R=s.Rational
def pos(p,x):
    a,b,c=s.Poly(p,x).all_coeffs()
    assert a>0 and b*b<4*a*c
q,m,t,z,h=s.symbols('q m t z h')
def gap(V):return s.expand((14*m*m+86*V)/100-17*m/20+R(7,40)+q/2+7*q*q/200)
g=gap(m*m-2*q*q)
pos(g.subs(m,2*q),q)
assert s.expand(g.diff(m,2))==2
g=g.subs(m,R(17,40))
assert g.diff(q,2)<0 and all(g.subs(q,v)>0 for v in (R(1,40),R(17,80)))
g=gap(3*m*m-8*m*q+6*q*q)
assert g.diff(m,2)>0
pos(g.subs(m,s.solve(g.diff(m),m)[0]),q)
g=gap((m-q)*(3*q-m))
assert g.diff(m,2)<0
pos(g.subs(m,3*q/2),q)
assert s.expand(g.subs(m,q)-R(7,40)*(q-1)**2)==0
f=R(27,40)-q/2-7*q*q/200
T=R(107,160)-R(2007,200)*q*q
assert all((f-T).diff(q,j).subs(q,R(1,40))==0 for j in [0,1])
pos(m*m-R(17,20)*(m-1)-T.subs(q,0),m)
assert R(27231,40000)-R(172,100)/1600>R(27,40)
assert R(24234,10000)/50<R(1,20)
pos(R(17,300)*t*t-t/20+R(1,80),t)
pos(1-t+R(66,100)*t*t,t)
print('177 all four scalar ranges, clipped tangent, moment reserves verified')
# Direct 4x4 Hermitian block samples with all signs, singularity and biased splitting.
pa=[s.Matrix([[0,1],[1,0]]),s.Matrix([[0,-s.I],[s.I,0]]),s.diag(1,-1)]
I=s.eye(2);E=s.eye(4)
def sample(r,u,v):
    return s.diag(*[(1+a)*I+sum((x*b for x,b in zip(w,pa)),s.zeros(2))for a,w in [(r,u),(-r,v)]])
def dot(v):return v.dot(v)
for scale in [1,2,3]:
    records=[]
    for r,i,h0 in product([R(3,2),-R(5,3),1,-2],range(3),[-1,1]):
        u=s.eye(3)[:,i]*h0*abs(1+r)/scale
        v=s.eye(3)[:,(i+1)%3]*(-1 if i==1 else h0)*abs(1-r)/scale
        records.append((r,u,v,sample(r,u,v)))
    avg=lambda f:sum((f(*i)for i in records),0*f(*records[0]))/len(records)
    M=avg(lambda r,u,v,X:r);y=avg(lambda r,u,v,X:r*r)-1
    W=2+2*y+R(7,50)*y*y+2*M*M
    K=[]
    for i,sign in enumerate([1,-1]):
        U=avg(lambda r,u,v,X:[u,v][i])
        B=avg(lambda r,u,v,X:r*[u,v][i])
        S=avg(lambda r,u,v,X:dot([u,v][i]))
        N=2+y+2*sign*M
        W+=dot(U)+dot(B)+sign*R(86,25)*U.dot(B)+R(43,50)*N*S-R(43,100)*S*S
        K.append(avg(lambda r,u,v,X:[u,v][i]*[u,v][i].T))
    W+=R(17,25)*sum(dot(x.reshape(9,1))for x in K)-R(9,25)*dot(avg(lambda r,u,v,X:u*v.T).reshape(9,1))
    tau=lambda X:s.trace(X)/4
    raw=sum(R(43,50)*tau((X*Y)**2)-R(18,25)*tau(X*Y)**2 for *_,X in records for *_,Y in records)
    assert s.expand(raw/len(records)**2-W)==0
    print('Direct block products',scale,len(records)**2,W)
assert R(10,256)+R(4,256**2)<R(1,24)
k=R(1,4);g0=R(1,24)
p=4-k*k-g0+(2-k-k*k-g0)*(2*t+z)+(1-2*k-k*k-g0)*t*t
def B(x):return R(53,50)+2*x+R(7,50)*x*x
d,b,l=s.Poly(B((5*t+1)/4),t).all_coeffs()
F=l*l+l*b*(2*t+z)+l*d*((2*t+z)**2-2*t*t)+b*b*t*t+b*d*t*t*(2*t+z)+d*d*t**4
with open('charts.csv','w')as f1:
 out=writer(f1,lineterminator='\n')
 out.writerow('range test i j numerator denominator'.split())
 for r,price in enumerate([R(8,25)*p-R(9,50)*t*t,R(7,50)*p]):
    v=price-R(47,50)
    for deg,w in [(2,v),(4,36*v**2-F)]:
        pol=s.Poly(s.cancel((1+h)**deg*w.subs(t,6*h/(1+h)))if not r else s.expand(w.subs(t,6+h)),h,z)
        assert pol.coeff_monomial((0,0))>0
        for (a1,a2),c in pol.terms():
            assert c>0
            out.writerow([r,deg,a1,a2,c.p,c.q])
        print('178 chart',r,deg,len(pol.terms()),min(pol.coeffs()))
N=s.Matrix([[int(i in edge) for edge in combinations(range(6),2)]for i in range(6)])
G=R(5,3)*s.eye(15)-R(5,12)*N.T*N+s.ones(15)/6
assert G*G==R(5,3)*G and G*N.T==s.zeros(15,6) and G.rank()==9
assert set(G)=={1,-R(1,4),R(1,6)}
print('Incidence projection verified, rank nine')
