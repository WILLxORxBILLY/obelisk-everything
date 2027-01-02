"""Integer character sums, with no common-phase or pair assumption."""
from itertools import product
from math import comb,prod
from fractions import Fraction
def compositions(n):
    if n==0:yield ()
    for a in range(1,n+1):
        for rest in compositions(n-a):yield (a,)+rest
for m in range(1,6):
    size=2*m
    total=0
    for d in compositions(size):
        blocks=[range(sum(d[:i]),sum(d[:i+1])) for i in range(len(d))]
        accepted=0
        for t in product([-1,1],repeat=size):
            if any(sum(t[i] for i in z) for z in blocks): continue
            assert (-1)**m*prod(t)==1
            u=list(t)
            for z in blocks:
                plus=[i for i in z if t[i]==1]
                minus=[i for i in z if t[i]==-1]
                for i,j in zip(plus,minus):u[i],u[j]=u[j],u[i]
            assert all(x==-y for x,y in zip(t,u))
            accepted+=1
        assert accepted==prod(0 if k%2 else comb(k,k//2) for k in d)
        c=Fraction(accepted,2**size)
        if d==(2,)*m:assert c==Fraction(1,2**m)
        if any(k%2 for k in d):assert c==0
        weights=sorted([1]*128+[2*c]*64+[0]*64,reverse=True)
        score=0
        for M,w in enumerate(weights,1):
            score+=w
            assert score==min(M,128)+2*c*min(64,max(0,M-128))
        total+=1
    print(size,'helpers',total,'ordered compositions, all 256 message budgets')
