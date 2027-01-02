from ghost_model import *
import sympy as sp
# --- G. a ghost sector performs transposition (time reversal) on what is seen
K=lambda *m: __import__('functools').reduce(np.kron,m)
k=lambda a,b: K(a,b)
S=(K(I2,X,I2,I2)+K(X,Z,I2,I2)+K(Z,Z,I2,Z)+K(Y,X,Z,I2))/np.sqrt(2); G=K(I2,I2,X,I2); L=np.eye(8)
print('G. S+ S = 1:',np.allclose(adj(S,G)@S,np.eye(16)))
rng=np.random.default_rng(0);ok=True;mn=9
for _ in range(500):
    a=rng.normal(size=(2,2))+1j*rng.normal(size=(2,2)); 
    R=(S@K(a,L)@adj(S,G)).reshape(2,8,2,8).trace(axis1=1,axis2=3)/8
    ok&=np.allclose(R,a.T)
    v=np.linalg.qr(a)[0]; p=np.outer(v[:,0],v[:,0].conj()); w=np.linalg.qr(rng.normal(size=(2,2))+1j*rng.normal(size=(2,2)))[0]; q=np.outer(w[:,0],w[:,0].conj())
    pr=prob(K(q,L)@S@K(p,L),G)/8; mn=min(mn,pr); ok&=abs(pr-abs(w[:,0]@v[:,0])**2)<1e-9
print('   seen part: a -> transpose(a), and Prob(p->q)=|<q*|p>|^2 for 500 random:',ok,'| lowest single-system probability %.4f'%mn)
# with a silent reference R (first factor) in the entangled state, ask for each Bell state
S2=K(I2,S);G2=K(I2,G); bell={'phi+':[1,0,0,1],'phi-':[1,0,0,-1],'psi+':[0,1,1,0],'psi-':[0,1,-1,0]}
bv={n:np.array(v)/np.sqrt(2) for n,v in bell.items()}; P=lambda v:np.outer(v,v.conj()); inn=K(P(bv['phi+']),L)
print('   with an entangled reference:',{n:round(prob(K(P(v),L)@S2@inn,G2)/8,6) for n,v in bv.items()})
b=[S.reshape(2,8,2,8)[i,:,j,:] for i in range(2) for j in range(2)]
GL=K(I2,X,I2); print('   solver on the blocks of S:',decide(b,GL)['verdict'])
# --- H. the field: (p^2)^2 - b p^2 + c. Companion mass matrix on (f, box f)
b_,c_=sp.symbols('b c',real=True); C=sp.Matrix([[0,1],[-c_,b_]]); H=sp.Matrix([[-b_,1],[1,0]])
print('H. companion is self-adjoint for an indefinite length (det %s):'%H.det(),sp.simplify(H*C-(H*C).T)==sp.zeros(2)); T=C-b_/2*sp.eye(2); print('   T^2 =',sp.simplify(T*T).tolist())
# --- I. push off the boundary
e,z,x,y=sp.symbols('e z x y',real=True); q=lambda v:v[0]**2-v[1]**2-v[2]**2; print('I. T^2 at N+e*d, N=(1,1,0):',sp.expand(q((1+e*z,1+e*x,e*y))))
# --- J. swap or shift alone
print('J. label algebra of shift alone:',decide([Z],X)['verdict'],'| swap alone:',decide([X],X)['verdict'],'| both:',decide([I2],X)['verdict'])
# --- K. every Krein question allowed: negative with no dynamics at all
u=np.array([1,0],complex);v=np.array([.5,1],complex);PP=lambda s:np.outer(s,s.conj()@Z)/(s.conj()@Z@s)
print('K. nothing happens, unrestricted questions: Prob =',round(prob(PP(u)@PP(v),Z),4))
# --- L. overall label motion that no place-question can see
from scipy.linalg import expm
h=np.array([[0,1],[1,0.]]);H=K(h,I2)+.6*K(I2,1j*X);G=K(I2,Z);m=9;rng=np.random.default_rng(1)
for _ in range(3000):
    A=np.eye(4,dtype=complex)
    for s in range(3):
        v=np.linalg.qr(rng.normal(size=(2,2))+1j*rng.normal(size=(2,2)))[0][:,0]; A=expm(-1j*rng.uniform(0,6)*H)@K(np.outer(v,v.conj()),I2)@A
    m=min(m,prob(A,G))
print('L. interior label motion equal at every place: lowest Prob over 3000 chains %.3g; solver on the algebra:'%m,decide([H,K(np.diag([1,0]),I2)],G)['verdict'])
