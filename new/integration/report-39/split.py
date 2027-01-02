"""Two simultaneous pencil tests can coexist, while the global Gram fails."""
import numpy as np
from bridge import write
def mul(n,i,j):
    if n==1:return 1
    h=n//2;u,v=i%h,j%h
    if i<h and j<h:return mul(h,u,v)
    if i<h:return mul(h,v,u)
    if j<h:return (-1 if v else 1)*mul(h,u,v)
    return (1 if v else -1)*mul(h,v,u)
I=np.eye(8,dtype=int)
L=np.array([[mul(8,i,j)*I[i^j] for j in range(8)]for i in range(8)]).transpose(0,2,1)
for K in (L,L.transpose(0,2,1)):
    T=np.stack([(K[i].T@K[j]).ravel()for i in range(8)for j in range(i)])
    assert np.array_equal(T@T.T,8*np.eye(28))
    assert all(np.array_equal(K[i].T@K[j]+K[j].T@K[i],2*int(i==j)*I)for i in range(8)for j in range(8))
def trial(k):
    B=L[:,None] @ np.diag([1j]*k+[1]*(8-k)) @ L[None,:]
    G=B.reshape(64,64);G=G.conj()@G.T
    W=G.reshape(8,8,8,8);ident=8*np.eye(64).reshape(8,8,8,8)
    assert np.array_equal(W+W.transpose(2,1,0,3),2*ident)
    assert np.array_equal(W+W.transpose(0,3,2,1),2*ident)
    norm=np.sum(abs((G-8*np.eye(64)).real)**2+abs(G.imag)**2)
    assert norm==256*(12+(k-4)**2)
    E=np.stack([np.sum(B[i].conj().transpose(0,2,1)@B[i],axis=0)for i in range(8)])
    assert np.array_equal(E,np.tile(8*I,(8,1,1)))
    u,v=np.argwhere((G-8*np.eye(64))!=0)[0]
    return dict(k=k,defect=int(norm)//64,collision=[int(u),int(v)],overlap=list(map(int,(G[u,v].real,G[u,v].imag))))
a=[trial(k) for k in range(9)]
print('single block Gram defect',[x['defect'] for x in a],'center',a[4])
write('split',a)
# Saturate the orientation argument at eight real variables.
from itertools import product,combinations
X=L[::2]+1j*L[1::2]
D=X@X.conj().transpose(0,2,1)
K=4*I-X.conj().transpose(0,2,1)@X
assert all(np.array_equal(P@P,4*P) and np.trace(P)==16 for P in [*D,*K])
assert np.array_equal(D+D.conj(),np.tile(4*I,(4,1,1)))
for i,j in combinations(range(4),2):
    assert np.array_equal(D[i]@D[j],D[j]@D[i]) and np.trace(D[i]@D[j])==32
    assert np.array_equal(K[i]@K[j],K[j]@K[i]) and np.trace(K[i]@K[j])==32
    for a in range(8):
        if a//2 not in (i,j):
            H=L[a]@K[i]@K[j]
            assert np.array_equal(D[i]@H,4*H) and np.array_equal(D[j]@H,4*H)
counts=[[],[]]
for s in product(range(2),repeat=4):
    H=I
    for i,b in enumerate(s):H=H@(D[i] if b else D[i].conj())
    counts[sum(s)%2].append(int(np.trace(H).real)//256)
assert sorted(counts)==[[0]*8,[1]*8]
# At a rank drop, the first complex direction vanishes but its derivative does not.
p=np.eye(8)
A=np.stack([u*v for u in p for v in (1,1j)])
assert np.array_equal((A.conj()@A.T).real,np.eye(16))
assert not (A[0]+1j*A[1]).any() and A[2].any()
print('Eight-variable parity saturation',counts,'exceptional tangent rejected')
