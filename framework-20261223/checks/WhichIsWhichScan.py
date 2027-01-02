"""Alike things and forces (CHAIN step 534). Agent-written, Jan 2, 2027. Proof: WhichIsWhich.lean.
Each place holds n things that are alike, each with its own four points (step 506), its steps and, if it has one, its mass.
1. Names may be changed from place to place. How many numbers has a change that leaves steps (and mass) as they look? Of these, how many are turns, that keep sizes?
2. A closed net: give each link such a turn, and then new names at each place, all at random. Is the number of ways the same after the new names?
3. Two alike things with a mass: a wave of the one sign and a wave of the other in the same F on all squares. Have they one mass? Do they bend, and which way? And one thing alone with a mass?
4. Two turns of names, one after the other: how far is the one order from the other, for 2 and for 3 alike?"""
import itertools, math, os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from WhyThreeScan import five
rng=np.random.default_rng(10)
I4=five[3]@five[4]
def free(n,mass): # all M that pass the steps (and the mass) on n alike things: how many numbers, and how many of them are minus their own mirror, as the small turns are
    S=[np.kron(np.eye(n),b) for b in five[:3]+(five[3:4] if mass else [])]; d=4*n; rows=np.vstack([np.kron(np.eye(d),s)-np.kron(s.T,np.eye(d)) for s in S]); T=np.zeros((d*d,d*d))
    for i,j in itertools.product(range(d),repeat=2): T[i*d+j,j*d+i]=1
    rank=np.linalg.matrix_rank; return int(d*d-rank(rows)),int(d*d-rank(np.vstack([rows,np.eye(d*d)+T])))
def small(n,mass): # one such small turn at random
    X=rng.normal(size=(n,n)); Y=rng.normal(size=(n,n)); G=np.kron(X-X.T,np.eye(4))
    if not mass: G=G+np.kron(Y+Y.T,I4)
    w,V=np.linalg.eigh(1j*G); return (V@np.diag(np.exp(-1j*w))@V.conj().T).real
def net(L,n,m,U): # closed; U[d][p] changes names on the link from p in direction d
    P=list(itertools.product(range(L),repeat=3)); at={p:i for i,p in enumerate(P)}; s=4*n; A=np.zeros((s*len(P),)*2); on=lambda b: np.kron(np.eye(n),b)
    for p in P:
        i=at[p]*s; A[i:i+s,i:i+s]+=m*on(five[3])
        for d in range(3): j=at[p[:d]+((p[d]+1)%L,)+p[d+1:]]*s; B=on(five[d])@U[d][p]*(-1 if p[d]==L-1 else 1); A[i:i+s,j:j+s]+=B; A[j:j+s,i:i+s]-=B.T
    return A
log=lambda A: np.linalg.slogdet(np.eye(len(A))+A)[1]
def bend(F,k,m,q,T,N=128,width=9): # a wave with a mass, to the right; the angles on the links up are q F times the way from the start
    sx,sz,sy=np.array([[0,1],[1,0]],complex),np.diag([1,-1]).astype(complex),np.array([[0,-1j],[1j,0]]); X,Y=np.meshgrid(np.arange(N)-N//2,np.arange(N)-N//2,indexing='ij'); u=np.exp(1j*q*F*(X+25)); M=lambda S,h: (S@h.reshape(2,-1)).reshape(h.shape)
    def A(f): return M(sx,np.roll(f,-1,1)-np.roll(f,1,1))+M(sz,u*np.roll(f,-1,2)-np.roll(u.conj()*f,1,2))+1j*m*M(sy,f)
    def turn(f):
        b=A(f)+f; b=A(b)+b; x=b/2; r=b-(x-A(A(x))); p=r.copy(); s=(abs(r)**2).sum()
        while s>1e-18: z=p-A(A(p)); al=s/(p.conj()*z).sum().real; x+=al*p; r-=al*z; t=(abs(r)**2).sum(); p=r+t/s*p; s=t
        return x
    Q=2*np.pi*np.fft.fftfreq(N); K=np.meshgrid(Q,Q,indexing='ij'); g=np.fft.fft2(np.exp(-((X+25)**2+Y**2)/(4*width**2)+1j*k*X)); a,b=2*np.sin(K[0]),2*np.sin(K[1]); e=np.sqrt(a*a+b*b+m*m)
    f=np.array([np.fft.ifft2(g*(1-(b-a+1j*m)/e)),np.fft.ifft2(g*(-1-(a+b+1j*m)/e))])*1; f/=math.sqrt((abs(f)**2).sum()); W=lambda f,Z: float(((abs(f)**2).sum(0)*Z).sum()); path=[(W(f,X),W(f,Y))]
    for _ in range(T): f=turn(f); path.append((W(f,X),W(f,Y)))
    c=np.array(path); v0,v1=c[2]-c[0],c[-1]-c[-3]; return round(float(np.linalg.norm(v0)/2),2),round(math.degrees(math.atan2(v0[0]*v1[1]-v0[1]*v1[0],v0@v1)),1)
if __name__=='__main__':
    for mass in (True,False): print('1.','with a mass' if mass else 'without a mass',': (alike things, numbers of a change of names, of these turns)',[(n,)+free(n,mass) for n in (1,2,3)])
    out=[]
    for n,mass in ((2,True),(3,True),(1,False),(2,False)):
        L=3; P=list(itertools.product(range(L),repeat=3)); U=[{p:small(n,mass) for p in P} for _ in range(3)]; g={p:small(n,mass) for p in P}; V=[{p:g[p]@U[d][p]@g[p[:d]+((p[d]+1)%L,)+p[d+1:]].T for p in P} for d in range(3)]; one=[{p:np.eye(4*n) for p in P} for _ in range(3)]; m=.4 if mass else 0; x,y,z=log(net(L,n,m,U)),log(net(L,n,m,V)),log(net(L,n,m,one)); out.append((n,'mass' if mass else 'no mass',bool(abs(x-y)<1e-9),bool(x<z)))
    print('2. (alike things, mass, the same number of ways after new names, fewer ways than with no turns on the links)',out)
    print('3. F on all squares, a mass of 0.3, turned in 14 rounds by so many degrees : (F, the one sign of charge, the other, the other with the mass turned round as well)',[(F,)+tuple(bend(F,.35,m,q,14)[1] for m,q in ((.3,1),(.3,-1),(-.3,-1))) for F in (.012,.006,0)])
    t=lambda n: (lambda X: (lambda w,V: (V@np.diag(np.exp(-1j*w))@V.conj().T).real)(*np.linalg.eigh(1j*(X-X.T))))(rng.normal(size=(n,n))); print('4. (alike things, largest difference between the two orders in 200 tries)',[(n,round(max(float(abs(a@b-b@a).max()) for a,b in ((t(n),t(n)) for _ in range(200))),3)) for n in (2,3)])
