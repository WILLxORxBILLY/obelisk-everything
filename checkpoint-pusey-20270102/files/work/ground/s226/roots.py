import numpy as np, itertools, random
from fractions import Fraction
def things(A):
    n=len(A); seen={tuple(int(i==j) for i in range(n)) for j in range(n)}; todo=list(seen)
    while todo:
        v=todo.pop()
        for a in range(n):
            w=list(v); w[a]=int(sum(v[b] for b in range(n) if A[a][b])-v[a]); w=tuple(w)
            if w not in seen: seen.add(w); todo.append(w)
    return np.array(sorted(seen),dtype=object)
def net(edges,n):
    A=np.zeros((n,n),int)
    for i,j in edges: A[i,j]=A[j,i]=1
    return A
row=lambda n:net([(i,i+1) for i in range(n-1)],n); fork=lambda n:net([(i,i+1) for i in range(n-2)]+[(n-3,n-1)],n)
def arms(*k):
    e=[];m=1
    for a in k:
        p=0
        for _ in range(a): e.append((p,m)); p=m; m+=1
    return net(e,m)
random.seed(226)
def alike(A,p):
    n=len(A); V=things(A); G=2*np.eye(n,dtype=int)-A; r=set()
    for _ in range(12):
        u=np.array([random.randint(-5,5) for _ in range(n)],object); s=u@(G@u)
        if s: r.add(Fraction(int(sum(int(x)**p for x in V@(G@u))),int(s)**(p//2)))
    return len(r)==1
for nm,A in [('row of %d'%n,row(n)) for n in range(2,8)]+[('fork of %d'%n,fork(n)) for n in range(4,8)]+[('arms 1 2 %d'%k,arms(1,2,k)) for k in (2,3,4)]:
    print(nm,'| things',len(things(A)),'| directions',len(A),'| 2nd',alike(A,2),'| 4th',alike(A,4))
