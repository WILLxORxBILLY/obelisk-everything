"""Two scalars, random couplings: V = 1/2 (phi psi + z1 h^2 + z2 s^2)^2 + (g/2)(h^2 - r s^2)^2, flat vacuum V=0. Cut at 2 quanta."""
from worlds import *
rng=np.random.default_rng(7); p,q,h,s=sp.symbols('p q h s'); T={}
def run(z1,z2,g,r,s0):
    h0=np.sqrt(r)*s0; p0=1.; q0=-(z1*h0**2+z2*s0**2); G,H0,x,keep=fock(2,4,(1,-1,1,1),4); m=[(x[0]-x[1])/np.sqrt(2),(x[0]+x[1])/np.sqrt(2),x[2],x[3]]
    V=((p0+p)*(q0+q)+z1*(h0+h)**2+z2*(s0+s)**2)**2/2+g/2*((h0+h)**2-r*(s0+s)**2)**2
    P=sp.Poly(sp.expand(V),p,q,h,s); V=sum(c*p**a*q**b*h**i*s**j for (a,b,i,j),c in P.terms() if a+b+i+j>1); R=np.ix_(keep,keep)
    e,n=lowest(G[R],[H0[R],field(V,(p,q,h,s),m)[R]],7,150); return 2*p0*q0+h0**2+s0**2,e,n
for i in range(60):
    z1,z2=rng.uniform(-1.5,1.5,2); Q,e,n=run(z1,z2,rng.uniform(.2,2),rng.uniform(.3,2),rng.uniform(.4,1.4)); T.setdefault('q<0, attractive gravity' if Q<0 else 'q>0, repulsive gravity',[]).append(e>-1e-7)
for k,v in T.items(): print('%-26s safe %d of %d'%(k,sum(v),len(v)))
