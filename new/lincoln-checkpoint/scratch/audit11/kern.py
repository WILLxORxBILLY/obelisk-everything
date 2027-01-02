from lib import *
import pickle
F=FAMS['quad36']
lab,x,q=pickle.load(open('cross_1.pkl','rb')); z,A,v=q[2:]; m=lab.max()+1
K=F.K(v); e,V=np.linalg.eigh(K); o=np.argsort(abs(e)); print('eigenvalues near 0',e[o[:6]])
n0=int((abs(e)<1e-13).sum()); U=V[:,o[:n0]]; print('kernel dimension',n0,'k.v',np.abs(U.T@v).max())
print('per orbit norm of kernel',[round(float(np.linalg.norm(U[lab==i])),4) for i in range(m)])
print('orbit sums of kernel',[np.abs(U[lab==i].sum(0)).max().round(6) for i in range(m)])
for i in range(m):
    Ki=F.K((lab==i).astype(float)); W=Ki@U; R=U.T@W; print('orbit',i,'stays inside the kernel space?',abs(W-U@R).max()<1e-9, np.round(R,4).tolist() if n0<3 else np.round(np.linalg.eigvalsh(R),4).tolist())
