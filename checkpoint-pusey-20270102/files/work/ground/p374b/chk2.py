import numpy as np, sys
sys.dont_write_bytecode=True
import MassScan as S
B=S.bodies(); rng=np.random.default_rng(5); worst=0; five=set(); other=[]
for n,(b,p) in B.items():
    p=np.array(p,float)
    for _ in range(6):
        k=rng.normal(size=4); k-=k@p/(p@p)*p; k*=.02/np.linalg.norm(k); M=S.H(k); u,s,w=np.linalg.svd(M); z=int((s<1e-9*s[0]).sum()); five.add(z); Z=u[:,15-z:]; t=S.wave(b,p,k); worst=max(worst,np.linalg.norm(Z.conj().T@t)/np.linalg.norm(t))
        # moves of points: link b changes by 2 b.v (e^{ikb}-1)
        mv=np.array([[2*np.array(v)[i]*(np.exp(1j*(np.array(v)@k))-1) for i in range(4)] for v in S.V]); q,_=np.linalg.qr(mv)
        # the fifth: what is in Z but no move, and a balanced pull on links of any kind
        P=np.eye(15)-q@q.conj().T; r=P@Z; uu,ss,_=np.linalg.svd(r); f=uu[:,0]; x=P@(rng.normal(size=15)+1j*rng.normal(size=15)); other.append(abs(f.conj()@x)/np.linalg.norm(x)); mvok=np.linalg.norm(M@mv)/np.linalg.norm(M)/np.linalg.norm(mv)
print('directions with no answer',five,'; the seven bodies meet them by at most %.1e'%worst,'; moves of points are among them %.0e'%mvok,'; balanced pulls by lot on all links meet the fifth by',['%.2f'%v for v in sorted(other)[::8]])
