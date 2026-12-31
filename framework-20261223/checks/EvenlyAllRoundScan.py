"""Step 210, second road. All things of just s start items, those that turn back too, each once; those whose ends meet are left out (they are silent to what would come next). A row and a square net.
1. The mean square of the way from end to end, for each size. 2. Is it alike in every direction: (5, 0) against (3, 4), both 5 away. 3. How many are straight. Needs numpy. Agent-written, Dec 31, 2026."""
import numpy as np
from math import comb
def by_size(H1,smax):      # waves over the net, times q^s to keep the numbers small
    H=[None,H1]
    for s in range(2,smax+1):
        v=np.zeros_like(H1)
        for r in range(1,s//2+1): v+=H[r]*H[s-r]*(4 if 2*r<s else 2)
        H.append(v-v.mean())
    return H
N=512; t=2*np.pi*np.arange(N)/N; row=by_size(.125*np.cos(t),240); d=np.minimum(np.arange(N),N-np.arange(N))
one=[None]+[np.fft.ifft(h).real for h in row[1:]]
ones=lambda s:2**(s-1)*comb(2*s-2,s-1)//s
print('row: mean square way over the size, sizes 10, 30, 60, 120, 240:',['%.3f'%((one[s]*d*d).sum()/one[s].sum()/s) for s in (10,30,60,120,240)])
M=128; u=2*np.pi*np.arange(M)/M; w=.034; H=by_size(w*2*(np.cos(u)[:,None]+np.cos(u)[None,:]),121); e=np.minimum(np.arange(M),M-np.arange(M)); X,Y=e[:,None]*np.ones((1,M)),e[None,:]*np.ones((M,1))
sg=np.where(np.arange(M)<M//2,np.arange(M),np.arange(M)-M); SX,SY=sg[:,None]*np.ones((1,M)),sg[None,:]*np.ones((M,1))
for s in (3,11,31,61,121):
    a=np.fft.ifft2(H[s]).real; n=a.sum(); st=sum(comb(s,k) for k in range(s+1))*4-4      # shortest walks of s links from a place: 4 slants, the 4 along an axis once
    print('square net, size %3d: mean square way over the size %.3f; along an axis x 2 %.4f, along a slant x 2 %.4f; things to (5, 0) for one to (3, 4): %s; straight ones among all: %.1e'%(s,(a*(X*X+Y*Y)).sum()/n/s,2*(a*X*X).sum()/n/s,2*(a*(SX+SY)**2/2).sum()/n/s,'%.4f'%(a[5,0]/a[3,4]) if s>=7 else '-',st*ones(s)*w**s/n))
