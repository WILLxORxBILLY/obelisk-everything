import sys; sys.dont_write_bytecode=True; sys.path.insert(0,'/tmp/claude-0/s/503938981348/scratchpad/work/ground/keep362'); import numpy as np, NewtonScan as N
sq=N.Net(np.eye(4)); rng=np.random.default_rng(3); w=0.; m=0.
for _ in range(400):
    k=np.append(rng.uniform(-np.pi,np.pi,3),0.); l,err,z=sq.answer(k,N.only(N.T)); w=max(w,abs(l[N.T]*(6-2*np.cos(k[:3]).sum())+.5)); m=max(m,err)
print('400 waves of any size: largest miss of (6 - 2 sum cos k) x change of a time link = -1/2:',w,'; error of the answer',m)
