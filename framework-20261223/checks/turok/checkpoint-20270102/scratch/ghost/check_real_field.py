# the free field (p^2)^2 - b p^2 + c, label (f, box f), length H=[[-b,1],[1,0]], energies E(p)=sqrt(p^2+C)
from ghost_model import *
from scipy.linalg import expm, sqrtm
rng=np.random.default_rng(5)
for name,b,c in (('box^2 (Turok)',0,0),('box^2 with shift-symmetric term b',2.0,0),('split masses',3.0,1.0),('complex pair, mu^2=0.05',2.0,1.0025),('complex pair, mu^2=0.5',2.0,1.25)):
    C=np.array([[0,1],[-c,b]],complex); H=np.array([[-b,1],[1,0]],complex); ps=np.linspace(.6,3,5); K=len(ps)
    E=[sqrtm(p*p*np.eye(2)+C+0j) if abs(b)+abs(c)>0 else p*np.eye(2)+C/(2*p) for p in ps]
    Hi=np.linalg.inv(H); pr=lambda A:np.trace(np.kron(np.eye(K),Hi)@A.conj().T@np.kron(np.eye(K),H)@A).real/2
    neg=0;mn=9
    for _ in range(300):
        q=np.linalg.qr(rng.normal(size=(K,2))+1j*rng.normal(size=(K,2)))[0]; P0=np.kron(np.outer(q[:,0],q[:,0].conj()),I2);P1=np.kron(np.outer(q[:,1],q[:,1].conj()),I2); m=9
        for t in rng.uniform(0,60,40):
            U=np.zeros((2*K,2*K),complex)
            for i,e in enumerate(E):U[2*i:2*i+2,2*i:2*i+2]=expm(-1j*t*e)
            m=min(m,pr(P1@U@P0))
        neg+=m<-1e-8;mn=min(mn,m)
    print('%-36s T^2=b^2/4-c=%8.4f  packets that go negative: %3d of 300  lowest %.4g'%(name,b*b/4-c,neg,mn))
