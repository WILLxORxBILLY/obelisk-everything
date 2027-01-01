"""Grow a filtration from universal cycle seeds in the symmetric square."""
import sys,json
from collections import Counter
from scan import rank,take,generators
def pair(i,j):
    return 1<<(max(i,j)*(max(i,j)+1)//2+min(i,j))
def squares(n):
    return [sum(pair(i,j)for i in range(n)if h>>i&1 for j in range(i+1) if h>>j&1)for h in range(1<<n)]
def trace(G):
    return sum(pair(i,j)for i,g in enumerate(G)for j in range(i) if g>>j&1)
def span(G,C):
    n=len(G);d=[]
    for i,g in enumerate(G):
        z=[]
        for j in range(n):
            for k in range(j+1):
                z.append(((g>>k&1)*pair(i,j))^((g>>j&1)*pair(i,k))^(((g>>j&g>>k)&1)*pair(i,i)))
        d.append(z)
    todo={};B={};L=[]
    for c in C:
        for i in c:todo.setdefault(4*len(c)-4,[]).append(sum(pair(i,j) for j in c if i!=j))
    while todo:
        h=min(todo)
        for x in todo.pop(h):
            if not take(B,x):continue
            L.append((x,h))
            for row in d:
                y=0;t=x
                while t:
                    j=t.bit_length()-1;y^=row[j];t^=1<<j
                if y:todo.setdefault(h+2,[]).append(y)
    return L
def blind(G,h):
    Q,S=generators(G,h)
    V=[None]*len(Q);V[0]=0
    for j in range(len(Q)):
        for a in S:
            i=a[j]>>1;b=V[j]^(a[j]&1)
            if V[i]!=None and V[i]!=b:return False
            V[i]=b
    return True
def analyze(A):
    n=len(A[0][0]);m=n*(n+1)//2;Z=squares(n);hist=Counter();exceptions=[]
    for G,C in A:
        W=span(G,C);b=trace(G)
        assert all((f&b).bit_count()%2==0 for f,_ in W)
        B=[b]
        if len(W)<m-1:
            for i,h in enumerate(Z[1:],1):
                if all((x&h).bit_count()%2==0 for x,_ in W):
                    assert blind(G,i)
                    B.append(h)
        assert rank(B)+len(W)==m,(G,len(W))
        hist[len(W),max(d for _,d in W)]+=1
        if rank(G)==n-1:
            r=next(i for i in range(1,1<<n) if not any((i&g).bit_count()%2 for g in G))
            if (r.bit_count()+(Z[r]&b).bit_count())%2:assert len(W)==m-1
            if not r.bit_count()%2 and (Z[r]&b).bit_count()%2:exceptions.append(G)
    return hist,exceptions
