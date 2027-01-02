import numpy as np, itertools
exec(open('OneComparingScan.py').read().split("ok = True")[0])
n=3; N=6; J=form(n); rng=np.random.default_rng(9); S=300000
A=np.array([[(v>>j)&1 for j in range(N)] for v in range(1,1<<N)],np.uint8)
iu=[(i,j) for i in range(N) for j in range(i+1,N)]; w=np.array([1<<k for k in range(len(iu))],np.int64)
found=set()
for L in list(range(1,15))+[15,16,17,18]:
    M=np.broadcast_to(np.eye(N,dtype=np.uint8),(S,N,N)).copy()
    for _ in range(L):
        a=A[rng.integers(0,len(A),S)]; c=np.einsum('si,ij,sjk->sk',a,J,M)%2; M=(M+a[:,:,None]*c[:,None,:])%2
    JM=np.einsum('ij,sjk->sik',J,M)%2; P=(JM+JM.transpose(0,2,1))%2
    found|=set(int(x) for x in np.unique((np.stack([P[:,i,j] for i,j in iu],1).astype(np.int64)*w).sum(1)))
miss=[c for c in range(1<<15) if c not in found]
print("met",len(found),"missing",len(miss))
for cc in miss:
    P=np.zeros((N,N),np.uint8)
    for k,(i,j) in enumerate(iu):
        if cc>>k&1: P[i,j]=P[j,i]=1
    A_=(J@P)%2   # B(x, A y) = x^T J A y must equal x^T P y, so J A = P, A = J P (J is its own inverse)
    print("missing form, rank",rank2(P),"; A = J P:\n",A_, "\n A equals the identity:",np.array_equal(A_,np.eye(N,dtype=np.uint8)), "; A squared + A + I = 0:", not ((A_@A_+A_+np.eye(N,dtype=np.uint8))%2).any())
