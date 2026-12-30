import numpy as np
from scipy.linalg import null_space
from pathlib import Path
def frame(path):
 p=np.loadtxt(path).flatten()*1e-10
 V,W=p[:256].reshape(2,16,8)
 W=W-V@np.linalg.lstsq(V,W,rcond=None)[0]
 def mat(U,x):
  y=np.zeros((8,8)); y[np.triu_indices(8)]=x
  return U@(y+y.T-np.diag(y.diagonal()))@U.T
 return mat(V,p[256:292]),mat(W,p[292:])
H,G=frame(Path(__file__).resolve().parents[2]/'capacity/compact.txt')
M=H+G
X=np.array([[0,1],[1,0]])
I=np.eye(2)
k=np.kron
S=np.eye(4)[[0,2,1,3]]
U=[k(np.diag([1,1,(-1)**b,(-1)**a]),k(np.linalg.matrix_power(X,a),np.linalg.matrix_power(X,b))) for a in range(2) for b in range(2)]
A=sum(t@M@t.T for t in U)/4
def log(m):
 l,v=np.linalg.eigh(m);return (v*np.log(l))@v.T
def test(inp,out):
 C=np.stack([np.concatenate([(k(t,I4)@x-y@k(t,I4)).ravel() for x,y in zip(inp,out)]) for t in np.eye(16).reshape(16,4,4)]).T
 _,s,v=np.linalg.svd(C,full_matrices=False)
 print(s)
 print(np.round(v[-1].reshape(4,4)*2,5))
 return 2*v[-1].reshape(4,4)
I4=np.eye(4)
if __name__=='__main__':
 print(np.linalg.eigvalsh(M),np.linalg.eigvalsh(A))
 test([H,G,U[1],U[2]],[H,G,U[1],U[2]])
 D=k(I4,S)
 Y=test([H,G,U[1],U[2]],[D@G@D,D@H@D,U[2],U[1]])
 print(Y@Y)
 Z=log(M)-log(A)
 print(np.linalg.eigvalsh(Z))
 print(np.linalg.eigvalsh(Z-k(I4,log(np.einsum('iaib->ab',M.reshape(4,4,4,4)))-log(np.einsum('iaib->ab',A.reshape(4,4,4,4))))))
