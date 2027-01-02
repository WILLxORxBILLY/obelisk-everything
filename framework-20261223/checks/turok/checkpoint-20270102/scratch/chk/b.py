import itertools, numpy as np
B=lambda x,y:(x[0]*y[1]+x[1]*y[0])%2
T=lambda a,x:tuple((x[i]+B(x,a)*a[i])%2 for i in range(2))
P=list(itertools.product((0,1),repeat=2))
# hyperbolic plane (Omega,Upsilon): <u,v>=u1v2+u2v1.  ghost parity=swap = reflection in (1,-1)
ok=all((u[0]*v[1]+u[1]*v[0])%2==B((u[0]%2,u[1]%2),(v[0]%2,v[1]%2)) for u in itertools.product(range(-2,3),repeat=2) for v in itertools.product(range(-2,3),repeat=2))
ip=lambda u,v:u[0]*v[1]+u[1]*v[0]
a=(1,-1);refl=lambda x:tuple(x[i]-2*ip(x,a)*a[i]//ip(a,a) for i in range(2))
print('Krein pairing mod2 = B:',ok,'| <a,a>=',ip(a,a),'| reflection in ghost direction = swap:',all(refl(x)==(x[1],x[0]) for x in itertools.product(range(-3,4),repeat=2)))
print('swap mod2 = turn by both:',all(T((1,1),x)==(x[1],x[0]) for x in P))
# A2: vanishing cycles of the cubic (Airy). Picard-Lefschetz reflections, Cartan form
C=np.array([[2,-1],[-1,2]])
def s(a): return np.array([np.array(e)-(np.array(e)@C@np.array(a))*np.array(a) for e in np.eye(2,dtype=int)]).T
def gen(gs,mod=None):
    S={tuple(np.eye(2,dtype=int).flatten())};fr=list(S)
    while fr:
        n=[]
        for g in fr:
            for h in gs:
                m=np.array(h)@np.array(g).reshape(2,2)
                if mod:m%=mod
                t=tuple(int(q) for q in m.flatten())
                if t not in S:S.add(t);n.append(t)
        fr=n
    return S
g=[s((1,0)),s((0,1))]
D=[np.array([T(a,e) for e in ((1,0),(0,1))]).T for a in ((1,0),(0,1))]
print('Airy/A2 monodromy order',len(gen(g)),'| mod2 order',len(gen(g,2)),'| Obelisk turns one pair order',len(gen(D,2)),'| same generators mod 2:',all(((g[i]%2)==(D[i]%2)).all() for i in (0,1)))
# elliptic: Dehn twists on H1(torus), int form (skew), mod 2 = turns
J=np.array([[0,1],[-1,0]])
tw=lambda a:np.array([np.array(e)+(np.array(e)@J@np.array(a))*np.array(a) for e in np.eye(2,dtype=int)]).T
print('Dehn twists mod2 = turns:',all(((tw(a)%2)==(np.array([T(a,e) for e in ((1,0),(0,1))]).T%2)).all() for a in ((1,0),(0,1),(1,1))))
# Clifford lifts of P,T,PT in both signatures
s0=np.eye(2);sx=np.array([[0,1],[1,0]],complex);sy=np.array([[0,-1j],[1j,0]]);sz=np.diag([1,-1]).astype(complex)
g0=np.kron(sz,s0);gs=[np.kron(1j*sy,q) for q in (sx,sy,sz)]
I=np.eye(4)
for name,f in (('(+,-,-,-)',1),('(-,+,+,+)',1j)):
    G0=f*g0;Gi=[f*q for q in gs]
    Pp=G0;Tt=Gi[0]@Gi[1]@Gi[2];PT=Pp@Tt
    sg=lambda M:int(round((M@M)[0,0].real))
    print(name,'g0^2',sg(G0),'gi^2',sg(Gi[0]),'P^2,T^2,(PT)^2 =',sg(Pp),sg(Tt),sg(PT),'PT=-TP',np.allclose(Pp@Tt,-Tt@Pp))
# anomaly
import sympy as sp
n0,nh,n1,nz=sp.symbols('n0 nh n1 nz')
print(sp.solve([n0-2*nh+2*n1+2*nz,n0+sp.Rational(11,2)*nh+62*n1-28*nz,n0+3*nh+12*n1-8*nz],[n0,nh,nz],dict=True))
