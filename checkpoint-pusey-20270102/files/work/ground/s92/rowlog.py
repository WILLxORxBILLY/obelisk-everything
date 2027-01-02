import numpy as np
from math import log,pi
# row, by size: numbers N_s and mean squares, by the exact recursions: waves on a grid of angles; R_s = 4 sum R_r N_{s-r}, N_s = zero-angle value
smax=1920; K=1024; th=2*pi*np.arange(K)/K; w=pi*pi/128
H=np.zeros((smax+1,K)); H[1]=w*2*np.cos(th); 
for s in range(2,smax+1):
    v=2*np.einsum('ij,ij->j',H[1:s],H[s-1:0:-1]); H[s]=v-v.mean()
N=H[:,0].copy(); R=np.zeros(smax+1); R[1]=2*w
for s in range(2,smax+1): R[s]=4*np.dot(R[1:s],N[s-1:0:-1])
q={s:R[s]/N[s]/s for s in (10,30,60,120,240,480,960,1920)}
print('mean square / size:',{s:round(v,4) for s,v in q.items()})
k=list(q); print('more for each doubling, over log 2 :',[round((q[b]-q[a])/log(b/a),4) for a,b in zip(k,k[1:])],' 1/4 expected; slope of a power law would grow')
