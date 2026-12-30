from allfour import *
from scipy.special import eval_jacobi
if sys.argv[2]=='4':
 A,L,R,x=redo(np.load('all%d.npy'%n))
else:A,L,R,x=unpack(np.load('initial%d.npy'%n))
X=np.concatenate([yu,.01*pre(x)],axis=-1)
coeff=np.array([2*(j+1)*np.einsum('n,znij->zij',sw*eval_jacobi(j,1,0,2*u-1),X) for j in range(n)])
for var in [coeff,sym(A),sym(L),R]:
 print(var.shape,np.max(abs(var)))
np.savetxt('dual%s.txt'%sys.argv[2],np.rint(pack(coeff,sym(A),sym(L),R)*1e13).reshape(-1,8),fmt='%d')
