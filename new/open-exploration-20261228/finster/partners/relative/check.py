"""Gram elimination and optimal integer allocations."""
from fractions import Fraction as F
import csv,math
assert __debug__
def rows():
 for n,m in ((10,F(8,9)),(16,F(40,49))):
    A=[[m*((i==j)-F(1,n)) for j in range(n)] for i in range(n)]
    for j in range(n):
        r=A[j][j]
        assert min(A[i][i] for i in range(j,n))==r
        yield n,j+1,r
        if not r:
            assert j==n-1
            break
        for i in range(j+1,n):
            for t in range(j+1,n):A[i][t]-=A[i][j]*A[t][j]/r
def budget():
 for N in range(16,257):
    b,s=min([(F(1),-1)]+[((1+F(16,u+1))/(N-16-u),u) for u in range(N-16)])
    yield N,b,s
for name,head,body in [('greedy','size,pivot,squared',rows),('allocation','priced,relative,s',budget)]:
 a=list(body())
 with open(name+'.csv','w') as f:
    w=csv.writer(f,lineterminator='\n')
    w.writerow(head.split(','));w.writerows(a)
 print(name,len(a),*[str(t)for t in a[-1]])
assert F(5,10000)*F(1,25)*F(2,5)**2/8>F(1,10**7)
print('rank ceiling at degree 96',math.comb(113,17))
