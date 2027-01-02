import numpy as np, itertools
def net(e,n):
    A=np.zeros((n,n),int)
    for i,j in e: A[i,j]=A[j,i]=1
    return A
cube=net([(a,a^(1<<k)) for a in range(8) for k in range(3) if a<a^(1<<k)],8)
branch=net([(0,1),(1,2),(2,3),(3,4),(4,5),(5,6),(4,7)],8)      # arms 1 2 4 from place 4
def things(A,twos,cap=5000):
    n=len(A); seen={tuple(int(i==j) for i in range(n)) for j in range(n)}; todo=list(seen)
    while todo and len(seen)<cap:
        v=todo.pop()
        for a in range(n):
            w=list(v); w[a]=int(sum(v[b] for b in range(n) if A[a][b])-v[a]); w=tuple(x%2 for x in w) if twos else tuple(w)
            if w not in seen: seen.add(w); todo.append(w)
    return seen
def rank2(A):
    M=A.copy()%2; r=0
    for c in range(len(M)):
        p=[i for i in range(r,len(M)) if M[i,c]]
        if p:
            M[[r,p[0]]]=M[[p[0],r]]
            for i in range(len(M)):
                if i!=r and M[i,c]: M[i]^=M[r]
            r+=1
    return r
for nm,A in (('cube',cube),('arms 1 2 4',branch)):
    s=things(A,False); print(nm,'| by odd and even',len(things(A,True)),'things, rank',rank2(A),'| whole numbers:',len(s) if len(s)<5000 else 'no end (5000 and more)','| greatest s %.3f'%np.linalg.eigvalsh(A)[-1])
