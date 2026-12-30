from bloch import *
import numpy as np
from scipy.linalg import block_diag
def hlog(a):
 e,u=np.linalg.eigh(np.array(a,float))
 d=e[:,None]-e[None,:]
 g=np.log(e)
 L=np.divide(g[:,None]-g[None,:],d,out=2/(e[:,None]+e[None,:]),where=abs(d)>1e-10)
 U=np.kron(u,u)
 return U@np.diag(L.ravel())@U.T
A=block_diag(*[hlog(m[z]) for z in zz])-np.kron(np.ones((4,4))/4,hlog(B))
print('eigs',np.linalg.eigvalsh(A)[:10])
# Schur complement -> coefficient on T_++ reshaped a b i j
a=A[48:,48:]-A[48:,:48]@np.linalg.inv(A[:48,:48])@A[:48,48:]
vals,V=np.linalg.eigh(a)
print(vals)
# T_ab=tr_H E M_z(I⊗H_ab), constraint sum_j T_jb[i,j]=d_ib, sum_i T_ai[i,j]=d_aj
L=np.stack([(np.einsum('ajjl->al',u),np.einsum('jbkj->kb',u)) for u in np.eye(256).reshape(-1,4,4,4,4)]).reshape(256,32).T
D=np.tile(np.array(sig[(1,1),0]-m[1,1],float).ravel(),2)
H=np.kron(np.eye(16),a)
Z=np.block([[H,L.T],[L,np.zeros((32,32))]])
sol=np.linalg.lstsq(Z,np.r_[np.zeros(256),D],rcond=1e-10)[0]
g=sol[:256]@H@sol[:256]
print('total',g,'bits',g/(32*np.log(2)), np.linalg.norm(L@sol[:256]-D))
print(sol[256:].reshape(2,4,4))
