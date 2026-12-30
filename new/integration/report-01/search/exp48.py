import numpy as np,sys
p=np.load(sys.argv[1])
v=p['V']
y=p['Y']
T=np.kron(np.kron(np.eye(6),np.array([[0,1],[-1,0]])),np.eye(4)[[0,2,1,3]])
L=np.eye(48)[:,[i for i in range(48) if i%8<4]]
u=L.T@v
a=L.T@T.T@v@np.linalg.inv(u)
idx=np.triu_indices(24)
print(np.linalg.norm(a-a.T),np.max(abs(a)),np.linalg.cond(u))
z=np.r_[((a+a.T)/2)[idx],(u@y@u.T)[idx]]
np.savetxt('certificates/frame48.txt',np.rint(z*1e14).reshape(-1,8),fmt='%d')
