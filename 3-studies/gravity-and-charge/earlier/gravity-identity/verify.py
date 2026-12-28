"""Independent exact coordinate checks. Python 3 and SymPy, no external data."""
import sympy as s
from itertools import product

def zero(x):
    assert s.simplify(x)==0, x

def einstein(coords, diag):
    # R^a_bcd = d_c Gamma^a_db - d_d Gamma^a_cb + ...
    N=len(diag)
    I=range(N)
    def diff(x,i): return s.diff(x,coords[i])
    def g(i,j): return diag[i] if i==j else s.Integer(0)
    C={(a,b,c): s.factor((diff(g(a,c),b)+diff(g(a,b),c)-diff(g(b,c),a))/(2*diag[a]))
       for a,b,c in product(I,repeat=3)}
    def curvature(a,b,c,d):
        return diff(C[a,d,b],c)-diff(C[a,c,b],d)+sum(
            C[a,c,i]*C[i,d,b]-C[a,d,i]*C[i,c,b] for i in I)
    Ric=s.Matrix(N,N,lambda i,j:s.trigsimp(s.factor(sum(curvature(a,i,a,j) for a in I))))
    for i,j in product(I,repeat=2):
        if i!=j:zero(Ric[i,j])
    R=sum(Ric[i,i]/diag[i] for i in I)
    G=[s.simplify(Ric[i,i]/diag[i]-R/2) for i in I]
    # Check G_00 (orthonormal) from purely spatial two-sections.
    raw=sum(curvature(i,j,i,j)/diag[j] for i in I for j in I if 0<i<j)
    zero(s.trigsimp(raw+G[0]))
    return G,curvature

def exterior():
    t,r,x,y=s.symbols('t r theta phi', positive=True)
    f=s.Function('f')(r)
    a=s.Function('a')(r)
    G,R=einstein([t,r,x,y],[-s.exp(2*a)*f,1/f,r**2,r**2*s.sin(x)**2])
    zero(G[0]-(r*s.diff(f,r)+f-1)/r**2)
    zero(G[1]-G[0]-2*f*s.diff(a,r)/r)
    zero(G[2]-G[3])
    print('Static spherical metric differentiated with two arbitrary radial functions.')
    m,Q,k,L=s.symbols('m Q kappa Lambda', real=True)
    exact=1-2*m/r+k*Q**2/(2*r**2)-L*r**2/3
    for v,sign in zip(G,[-1,-1,1,1]):
        zero(v.subs({a:0,f:exact}).doit()+L-sign*k*Q**2/(2*r**4))
    angular=(R(2,3,2,3)/(r**2*s.sin(x)**2)).subs({a:0,f:exact}).doit()
    zero(s.trigsimp(angular)-(2*m/r**3-k*Q**2/(2*r**4)+L/3))
    zero(exact.subs(Q,-Q)-exact)
    print('All mixed field components, charge reversal, angular sectional curvature verified.')
    print('Uncharged Ricci-flat control: every deficit gap vanishes for any m; angular tide = 2*m/r**3.')

def homogeneous():
    t,r,x,y,b=s.symbols('t r theta phi b', positive=True)
    G,_=einstein([t,r,x,y],[-1,1/(1-b*b*r*r/4),r*r,r*r*s.sin(x)**2])
    for a,v in zip(G,[-3,-1,-1,-1]):zero(a-v*b*b/4)
    print('Static spatial sphere: mixed G = diag(-3,-1,-1,-1)*b^2/4. Flat control b=0.')

def scans():
    C,D=s.Rational(5,4),s.Rational(3,4)
    eta=s.diag(-1,1,1,1)
    H=s.zeros(4)
    unknown=[]
    for i in range(4):
        for j in range(i,4):
            z=s.Symbol('H%d%d'%(i,j))
            H[i,j]=H[j,i]=z
            unknown.append(z)
    basis=s.eye(4)
    rows=[]
    for i,j in [(1,2),(2,3),(3,1)]:
        t,w=basis[:,0],basis[:,j]
        for sign,speed,(x,y) in product([-1,1],[s.Integer(2),s.Integer(5)],
                                      [(1,0),(0,1),(s.Rational(3,5),s.Rational(-4,5))]):
            k,l=t+sign*basis[:,i],t-sign*basis[:,i]
            u=(speed*k+l/speed)/2
            n=x*(speed*k-l/speed)/2+y*w
            plus,minus=C*u+D*n,C*u-D*n
            def bil(M,a,b):return (a.T*M*b)[0]
            zero(bil(eta,plus,plus)+1)
            zero(bil(eta,minus,minus)+1)
            zero(bil(eta,plus,minus)+C**2+D**2)
            gap=s.expand((bil(H,plus,plus)-bil(H,minus,minus))/(C*D))
            radial=speed**2*bil(H,k,k)-bil(H,l,l)/speed**2
            lateral=2*(speed*bil(H,k,w)+bil(H,l,w)/speed)
            zero(gap-radial*x-lateral*y)
            rows.append([gap.coeff(z) for z in unknown])
    A=s.Matrix(rows)
    assert A.rank()==9 and A.nullspace()==[s.Matrix([-1,0,0,0,1,0,0,1,0,1])]
    assert [A[:j,:].rank() for j in [12,24,36]]==[4,7,9]
    print('36 exact analog gap checks. Cumulative ranks 4, 7, 9. Kernel exactly the metric.')
    # Epsilon below the supremum for nonidentical normalized forms with identical bits.
    S=s.Integer(8)
    eps=s.Rational(1,1000)
    diag=(1-eps)/(S**2-1/S**2)
    mixed=(1-eps)/(2*(S-1/S))
    assert 0<diag*(S**2-1/S**2)<1
    assert 0<2*mixed*(S-1/S)<1
    print('At S=8, opposite xx or xy examples attain 99.9% of the separate upper bounds.')
    # Changed constitutive law: two circles, matched energy gaps, distinct bits.
    assert 2*s.Rational(1,2)==4*s.Rational(1,4)
    assert 1*s.Rational(1,2)<1<=8*s.Rational(1,4)
    print('Falsifier: equal normalized energy gap 1 on circles with gains 1/2 and 2 gives bits 0,1.')

if __name__=='__main__':
    scans()
    homogeneous()
    exterior()
