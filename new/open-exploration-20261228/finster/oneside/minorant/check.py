"""Rational diagonal perturbations and formal degree budgets."""
import sympy as s, csv
if not __debug__:raise SystemExit(2)
with open('repair.csv','w') as f:
 w=csv.writer(f,lineterminator='\n')
 w.writerow('N step e saving matched centered'.split())
 for N,d in [(10,8),(16,10)]:
    I=s.eye(N);J=s.ones(N);p=s.ones(N,1)/N;K=d*(I-J/N)
    for j in range(1,33):
        e=s.Rational(j*d,32*N)
        E=e*I;A=K-E;R=-A.inv();q=R/sum(R)
        assert min(R)>=0 and q*s.ones(N,1)==p and A*q==-e*I/N
        G=(I-J/N)/(d-e)
        assert q==J/N**2-e*G/N
        matched=(q*E).trace();center=e*(G*E).trace()/N
        assert matched+center==e/N
        if j==32:assert matched==0
        w.writerow([N,j,e,e/N,matched,center])
with open('levels.csv','w') as f:
 w=csv.writer(f,lineterminator='\n')
 w.writerow('n error gap step degree rank'.split())
 for i in range(65):
    n=s.Integer(2)**i
    err=1/(4*n**3)
    gap=1/n-n*err
    step=gap-1/(n+1)
    assert gap>=3/(4*n) and step>=1/(4*n**2)
    degree=96*(n+1)
    w.writerow([n,err,gap,step,degree,s.binomial(17+degree,17)])
print('64 exact inverse couplings. Both last rows need the full centered repair.')
print('65 formal mask levels. Degree assumes U of degree at most 24 for the count alone.')
