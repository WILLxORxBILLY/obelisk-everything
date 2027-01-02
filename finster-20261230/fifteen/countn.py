"""The same count on other sizes: how many points on 2n dimensions, none 'with' another?  The bound is 4n + 2."""
import numpy as np, sys
n=int(sys.argv[1]); D=2*n; r=np.random.default_rng(7)
def fix(H): w,v=np.linalg.eigh(H); return 2*v[...,n:]@v[...,n:].conj().swapaxes(-1,-2)-np.eye(D)      # nearest reflection of trace 0
def climb(N,steps=4000):
    h=r.normal(size=(N,D,D))+1j*r.normal(size=(N,D,D)); P=fix(h+h.conj().swapaxes(1,2)); s=.15
    def E(P):
        A=(P[:,None]@P[None]+P[None]@P[:,None])/2; w,v=np.linalg.eigh(A); w=np.maximum(w,0); w[range(N),range(N)]=0; A=(v*w[...,None,:])@v.conj().swapaxes(-1,-2); return (w**2).sum()/2,A
    e,A=E(P)
    for t in range(steps):
        g=(P[None]@A+A@P[None]).sum(1); Q=fix(P-s*g); f,B=E(Q)
        if f<e: P,e,A,s=Q,f,B,min(s*1.1,1)
        else: s*=.5
        if e<1e-12 or s<1e-9: break
    return e

for N in map(int,sys.argv[2].split(',')): v=[climb(N,2500) for _ in range(int(sys.argv[3]))]; print('n = %d (%d dimensions, bound %d): %d points, least overlap found %.1e, climbs %d, below 1e-6: %d'%(n,D,4*n+2,N,min(v),len(v),sum(x<1e-6 for x in v)),flush=True)
