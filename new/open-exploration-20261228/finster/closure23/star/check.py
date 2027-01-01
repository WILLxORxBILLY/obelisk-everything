"""Direct rational row KKT, sign walls, and the actual extended demicube."""
from itertools import product
from math import prod
import csv
import sympy as s
assert __debug__
Q=s.Rational
beta=Q(7,50)
D=[list(x) for x in product([1,-1],repeat=5) if prod(x)==1]
W=[[sgn*int(i==j) for i in range(5)]for j in range(5) for sgn in [1,-1]]
V=s.eye(6)-s.ones(6)/6
extra=[Q(7,17),Q(23,17),1,1,1]
with open('degree.csv','w') as f:
 wr=csv.writer(f,lineterminator='\n')
 wr.writerow('law site radiusSq rowCost positiveWall negativeWall openOff rank projectedWallRank lambdaPlus stress'.split())
 for label,X,a in [('W',s.Matrix(W),Q(2)),('D',s.Matrix(D),Q(5,2)),('simplex',V,Q(5,3)),('control',s.Matrix(D+[extra]),Q(5,2)+Q(1,10**24))]:
    n=X.rows
    p=[1/s.Integer(n)]*n if label!='control' else [Q(1023,16384)]*16+[Q(1,1024)]
    assert sum(p)==1
    AA=X*X.T*a/(X[0,:].dot(X[0,:]))
    g=a-1
    stats=[]
    for i in range(n):
        t=list(AA[i,:])
        assert t[i]==a
        F=[(1+x)**2-g*g for x in t]
        A=[j for j,y in enumerate(F)if y==0 and 1+t[j]==g]
        B=[j for j,y in enumerate(F)if y==0 and 1+t[j]==-g]
        U=[j for j,y in enumerate(F) if y>0]
        assert i in U
        rank=X[U+A+B,:].rank()
        row=beta*g*g+sum(z*max(y,0)for z,y in zip(p,F))
        T=s.Matrix.vstack(*[X[j,:]-t[j]/a*X[i,:]for j in A]) if A else s.zeros(0,X.cols)
        h=r=''
        if label!='control':
           assert row==(Q(47,50)if label!='simplex' else Q(88,75))
           assert rank==5 and T.rank()==4 and s.ones(1,len(A))*T==s.zeros(1,T.cols)
           h=(row+beta*g-2*a/n)*n/(len(A)*(a+t[A[0]]))
           assert 0<h<1
           L=[int(j in U)+h*int(j in A) for j in range(n)]
           r=g*(sum(L)/n-beta)
           assert r>Q(1,500)
           assert s.Matrix([[(1+t[j])*L[j]for j in range(n)]])*X==n*r*X[i,:]
        elif i<16:
           assert not A+B and rank<=2
        stats.append((len(A),len(B),len(U)-1,rank))
        wr.writerow([label,i,a,row,len(A),len(B),len(U)-1,rank,T.rank(),h,r])
    print(label,'rows',n,'positive walls / negative walls / other openings / span',sorted(set(stats)))
assert Q(73,100)**2*Q(27,100)>beta
assert Q(109,100)*(Q(27,100)-Q(9,500))>Q(27,100)
