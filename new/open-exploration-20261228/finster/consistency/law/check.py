"""Enumerate actual signed draws, with ordered slot conventions."""
from fractions import Fraction as Q
from itertools import product, permutations
from math import prod
a=Q(3,5)
for k in range(1,5):
    def table(law):
        return {w:sum(p*prod((1+x*b)/2 for x in w) for b,p in law)
                for w in product((-1,1),repeat=k)}
    A=table([(a,Q(1,2)),(-a,Q(1,2))])
    B=table([(Q(0),1-a*a),(Q(1),a*a/2),(-Q(1),a*a/2)])
    tv=sum(abs(A[i]-B[i]) for i in A)/2
    assert (tv==0)==(k<4)
    print('slots',k,'TV',tv)
    if k==4:
        for law,target in zip((A,B),(0,Q(36,625))):
            m=sum(p for (x,y,z,t),p in law.items() if x==y)
            c=sum(p for (x,y,z,t),p in law.items() if x==y and z==t)-m*m
            assert c==target
            print('collision',m,'disjoint covariance',c)
for n in range(4,15):
    pairs=list(permutations(range(n),2))
    w=[(i*i+3*i+1)%7 for i in range(n)]
    f=[Q((w[i]-w[j])**2,36) for i,j in pairs]
    b=sum(f)/len(f)
    cv=[[],[],[]]
    for u,p in zip(pairs,f):
        for v,q in zip(pairs,f):
            cv[len(set(u)&set(v))].append((p-b)*(q-b))
    c,d,e=[sum(row)/len(row) for row in cv]
    assert (n-2)*(n-3)*c+4*(n-2)*d+2*e==0
for n in (10,20,30,50):
    cost=[Q(4,5) if i%10==j%10 else -Q(4,45) for i,j in permutations(range(n),2)]
    assert sum(cost)/len(cost)==-Q(4,5)/(n-1)
print('Overlap and W controls passed')
