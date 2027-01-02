"""The count law by search: reflections U on C^4 (U=U*, U^2=1, tr 0). Two are 'with' each other when some principal cosine is positive = the largest eigenvalue of (UV+VU)/2 is positive.
How many points can there be with no two 'with' each other? Theorem: at most 10 (share of pairs at least 1/10).  Gradient descent from random starts, lower the overlaps of N points; N = 10 can reach 0, N = 11 can not.
Also: the value of the words against random points for several laws above the floor."""
import numpy as np
r=np.random.default_rng(3); X=np.array([[0,1],[1,0]],complex); Y=np.array([[0,-1j],[1j,0]]); Z=np.diag([1,-1]).astype(complex); I=np.eye(2); k=np.kron
G=[k(X,X),k(X,Y),k(X,Z),k(Y,I),k(Z,I)]; J=np.diag([1,1,-1,-1]).astype(complex)
def cosines(U,V): c=np.linalg.eigvalsh((U@V+V@U)/2); return c[...,[0,2]]      # each twice
W=np.array([s*g for g in G for s in (1,-1)]); c=cosines(W[:,None],W[None]); print('ten words: pairs that are with each other:',int((c.max(-1)>1e-9).sum()),'of 100')
def fix(H): w,v=np.linalg.eigh(H); return 2*v[...,2:]@v[...,2:].conj().swapaxes(-1,-2)-np.eye(4)      # nearest reflection of trace 0
def climb(N,steps=4000):
    h=r.normal(size=(N,4,4))+1j*r.normal(size=(N,4,4)); P=fix(h+h.conj().swapaxes(1,2)); s=.15
    def E(P):
        A=(P[:,None]@P[None]+P[None]@P[:,None])/2; w,v=np.linalg.eigh(A); w=np.maximum(w,0); w[range(N),range(N)]=0; A=(v*w[...,None,:])@v.conj().swapaxes(-1,-2); return (w**2).sum()/2,A
    e,A=E(P)
    for t in range(steps):
        g=(P[None]@A+A@P[None]).sum(1); Q=fix(P-s*g); f,B=E(Q)
        if f<e: P,e,A,s=Q,f,B,min(s*1.1,1)
        else: s*=.5
        if e<1e-12 or s<1e-9: break
    return e
for N in (8,9,10,11,12): v=[climb(N) for _ in range(40 if N<11 else 60)]; print('%d points: least total overlap (squared) found %.1e   climbs %d, of these below 1e-6: %d'%(N,min(v),len(v),sum(x<1e-6 for x in v)),flush=True)
