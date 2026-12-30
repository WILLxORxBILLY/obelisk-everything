from small2 import *
data=np.load('iter1.npz')
O[:]=data['O']
M,A,_,_,v,w,u,l=fun(data['x'],0,True)
print(np.linalg.eigvalsh(M))
print(np.linalg.norm(solver(v)),np.linalg.norm(solver(w)))
np.savetxt("compact.txt",np.rint(np.r_[v.flatten(),w.flatten(),u[idx],l[idx]]*10**10).reshape(-1,8),fmt='%d')
