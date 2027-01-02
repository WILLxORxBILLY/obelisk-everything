import numpy as np
from fractions import Fraction as F
assert __debug__
from math import comb
from itertools import combinations,product
def matrix(k,r,t):
    S=range(6)
    # full universe rows (i,T,A) with T active, A remaining support
    I=[(i,T,A)for i in S for T in combinations(set(S)-{i},r) for A in combinations(set(S)-set(T)-{i},k-r)]
    H=np.zeros((len(I),len(I)),dtype=object)
    for a,(i,T,A) in enumerate(I):
        for b,(j,U,B) in enumerate(I):
            def dot(C):
                if T!=U and i==j:return 0
                l=len(set(C)&set(B))
                n=5-r;x=k-r
                if t==1:return l-F(x*x,n)
                if t==2:return (l==x)-F(1,comb(n,x))-(l-F(x*x,n))/comb(n-2,x-1)
            if i==j:H[a,b]=dot(A);continue
            R=set(S)-{i,j};l,m,n,p=sorted(R)
            for d,e,f,g in [(l,m,n,p),(l,n,m,p),(l,p,m,n)]:
                P={j:i,d:e,e:d,f:g,g:f}
                if {P[x] for x in T}!=set(U):continue
                if any((x in T)!=(y in T)for x,y in [(d,e),(f,g)]):continue
                H[a,b]+=(-1)**((j in T)+(d in T)+(f in T))*F(1,3)*dot([P[x]for x in A])
    return H

# The full transfer from all chart origins on each support representation.
# Min-polynomial tests over arbitrary precision integers.
for r,t,spectrum in [(1,1,[0,4,8]),(2,1,[0,4]),(1,2,[0,6]),(0,2,[-6,0,3,8])]:
 A=matrix(3,r,t)*18
 assert np.all(A==A.T) and all(int(x)==x for x in A.flat)
 A=np.array([[int(x)for x in row]for row in A],dtype=object)
 I=np.eye(len(A),dtype=object)
 P=I
 for z in spectrum:P=P@(A-6*z*I)
 assert not P.any()
 print('r',r,'support order',t,'dimension',len(A),'spectrum of 3A contained in',spectrum)
 if r==0:
    x=A@(A-18*I)@(A-48*I)
    assert x.any() and not ((A+36*I)@x).any()
    print('Eigenvalue -2 attained, excluded channel')
