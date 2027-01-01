from fractions import Fraction as Q
import csv,itertools
assert __debug__
with open('bounds.csv','w') as f:
 w=csv.writer(f,lineterminator='\n')
 w.writerow(['d','N','n','eta','variance_factor','limit'])
 for d,N in [(1,10),(16,25),(17,26),(18,27),(19,28)]:
    eta=Q(0)
    for n in range(N+1,N+161):
        eta+=(1-eta)*Q(1,(n-d)**2)
        assert eta==Q(n-N,(N-d+1)*(n-d))
        w.writerow([d,N,n,eta,eta/(1-eta),Q(1,N-d+1)])
print('800 finite support budgets')
cases=0
for m in range(2,13):
 for k in range(1,m):
    subsets=list(itertools.combinations(range(m),k))
    X=[[0]*m for _ in range(m)]
    for S in subsets:
        for i in S:
            for j in S:X[i][j]+=1
    for i,j in itertools.product(range(m),repeat=2):
        assert Q(X[i][j],len(subsets)*k**2)-Q(1,m*m)==Q(m-k,k*(m-1))*(Q(i==j,m)-Q(1,m*m))
    cases+=len(subsets)
print(cases,'uniform sparse laws checked at every entry')
