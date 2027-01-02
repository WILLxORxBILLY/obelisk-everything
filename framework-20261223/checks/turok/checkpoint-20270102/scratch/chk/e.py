import numpy as np, itertools, sympy as sp
rng=np.random.default_rng(1)
I=np.eye(2);X=np.array([[0,1],[1,0.]]);Z=np.diag([1.,-1]);
def W(a,b):  # a,b tuples of bits: prod X^a Z^b (real words)
    M=np.eye(1)
    for x,z in zip(a,b): M=np.kron(M,np.linalg.matrix_power(X,x)@np.linalg.matrix_power(Z,z))
    return M
def B(u,v): return sum(p*s+q*r for (p,q),(r,s) in zip(zip(*u),zip(*v)))%2
# 1. generalized Born rule sign = comparison, n=1,2,3, every hermitian kappa word
for n in (1,2,3):
    bits=list(itertools.product((0,1),repeat=n)); ws=[(a,b) for a in bits for b in bits]; N=2**n; worst=0;cnt=0
    for k in ws:
        K=W(*k)
        y=sum(a*b for a,b in zip(*k))%2
        if y: K=1j*K        # make hermitian involution
        A=rng.normal(size=(N,N))+1j*rng.normal(size=(N,N))
        adj=K@A.conj().T@K     # Krein adjoint for metric K
        lhs=np.trace(adj@A).real
        rhs=N*sum((-1)**B(w,k)*abs(np.trace(W(*w).conj().T@A)/N)**2 for w in ws)
        worst=max(worst,abs(lhs-rhs)/abs(np.linalg.norm(A)**2));cnt+=1
    print('n=',n,'kappa words',cnt,'max rel err',worst)
# 2. choices of ghost parity for G=X
s=sp.symbols('s',real=True); a,b,c,d=sp.symbols('a b c d',real=True)
G=sp.Matrix([[0,1],[1,0]]); ks=sp.Matrix([[0,sp.exp(-s)],[sp.exp(s),0]])
P=G*ks; print('G kappa_s =',P.tolist(),'kappa^2=1',sp.simplify(ks*ks)==sp.eye(2))
r=sp.simplify((P[0,0]-P[1,1])/(P[0,0]+P[1,1])); print('r=',sp.simplify(r.rewrite(sp.tanh)),' beta=log((1+r)/(1-r))=',sp.simplify(sp.log(sp.simplify((1+r)/(1-r)))))
# every real kappa with kappa^2=1, G kappa symmetric positive is kappa_s?
K=sp.Matrix([[a,b],[c,d]]); print('solve real kappa:',sp.solve(list(K*K-sp.eye(2))+[(G*K)[0,1]-(G*K)[1,0]],[a,b,d],dict=True))
# complex: maximal positive lines = open disc
G2=np.diag([1,-1]); ok=True
for _ in range(2000):
    z=rng.uniform(0,.999)*np.exp(2j*np.pi*rng.uniform()); v=np.array([1,z]); 
    # projector onto positive line and its G-orthocomplement
    Pp=np.outer(v,v.conj()@G2)/(v.conj()@G2@v); kap=2*Pp-np.eye(2); H=G2@kap
    ok&=np.allclose(kap@kap,np.eye(2)) and np.allclose(H,H.conj().T) and np.linalg.eigvalsh(H).min()>0 and abs(np.linalg.det(H)-1)<1e-6*np.linalg.norm(H)**2
print('kappa_z valid for every |z|<1:',ok)
# 3. KD mass form tr(g0 Psi^dag g0 Psi)
s0=np.eye(2);sx=X.astype(complex);sy=np.array([[0,-1j],[1j,0]]);sz=Z.astype(complex)
g=[np.kron(sz,s0)]+[np.kron(1j*sy,q) for q in (sx,sy,sz)]
sg=[]
for S_ in itertools.product((0,1),repeat=4):
    M=np.eye(4,dtype=complex)
    for i in range(4):
        if S_[i]: M=M@g[i]
    v=np.trace(g[0]@M.conj().T@g[0]@M).real/4; com=1 if np.allclose(M@g[0],g[0]@M) else -1
    sg.append((round(v),com))
print('KD: 16 forms, tr sign == commutation sign with g0:',all(p==q for p,q in sg),' (+,-)=',(sum(p>0 for p,_ in sg),sum(p<0 for p,_ in sg)))
# 4. Friedmann quartic in Obelisk forms
u,v,c1=sp.symbols('u v c'); unit=u**2+v**2; isP=-u*v; boP=v**2-u**2; Q=v**4-2*c1*u**2*v**2+u**4
print('Q=unit^2-2(1+c)isPair^2:',sp.expand(Q-unit**2+2*(1+c1)*isP**2)==0,'| c=-1 unit^2',sp.expand(Q.subs(c1,-1)-unit**2)==0,'| c=1 bothPair^2',sp.expand(Q.subs(c1,1)-boP**2)==0)
co=sp.symbols('q0:5'); F=sum(co[i]*u**i*v**(4-i) for i in range(5))
eq=sp.Poly(sp.expand(F-F.subs(v,-v)),u,v).coeffs()+sp.Poly(sp.expand(F-F.subs({u:v,v:u},simultaneous=True)),u,v).coeffs()
print('invariant quartics:',sp.solve(eq,co,dict=True))
print('disc:',sp.factor(sp.discriminant(Q.subs(v,1),u)))
