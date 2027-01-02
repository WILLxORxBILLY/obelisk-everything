"""On whole numbers: a weight read place by place, phi(x1)+...+phi(xk) = G(x1^2+...+xk^2), for k places.
How many independent solutions phi are there on 0..N (phi(-n)=phi(n))?  The quadratic a n^2 + b always gives 2."""
import numpy as np, itertools
def dim(k,N):
    S=k*N*N; nphi=N+1; rows=[]
    for t in itertools.combinations_with_replacement(range(N+1),k):
        r=np.zeros(nphi+S+1)
        for x in t: r[x]+=1
        r[nphi+sum(x*x for x in t)]-=1; rows.append(r)
    A=np.array(rows); ns=np.linalg.svd(A)[2][np.linalg.matrix_rank(A):]   # basis of solutions (phi, G)
    P=ns[:,:nphi]; return np.linalg.matrix_rank(P,tol=1e-8),P
odd=lambda n:np.array([x%2 for x in range(n+1)],float); three=lambda n:np.array([x%3==0 for x in range(n+1)],float)
for k,N in ((2,24),(3,14),(4,10),(5,8)):
    d,P=dim(k,N); Q=np.linalg.qr(P.T)[0][:,:d]; inside=lambda v:np.linalg.norm(v-Q@(Q.T@v))<1e-8*np.linalg.norm(v)
    print('%d places, numbers 0..%d: independent solutions %d   ([n odd] one of them: %s, [3 divides n]: %s)'%(k,N,d,inside(odd(N)),inside(three(N))))
