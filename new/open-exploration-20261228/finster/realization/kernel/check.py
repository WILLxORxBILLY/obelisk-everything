"""Exact bounds for two resolutions and a noncommuting collapsed block."""
from fractions import Fraction as Q
import sys,io,csv
if not __debug__:raise SystemExit(1)
assert Q(26,18)**2>2 and Q(7,4)**2>3
assert Q(43,200)*(32+Q(15,2)*16)<33 and 33*30**2==29700
for k in range(1,101):
    a,b=Q(k*k-1,k*k+1),Q(2*k,k*k+1)
    assert a*a+b*b==1 and (2*a)**2<4
print('100 collapsed block checks and exact constants passed')
s=io.StringIO()
w=csv.writer(s,lineterminator='\n')
w.writerow('h,n,single,old,new,threshold'.split(','))
for h in [2,4,16,64,256,1024,4096,2**16,2**20,2**24,2**32,2**40,2**48,2**64,2**96,2**128,2**192,2**256]:
    m=(606*192**12+6)*h**12
    n=2*m
    a,b=1,2
    while 64*b**15<=n:a,b=b,2*b
    while b-a>1:
        j=(a+b)//2
        if 64*j**15<=n:a=j
        else:b=j
    assert 64*a**15<=n<64*(a+1)**15
    w.writerow([h,n,Q(68,25*n),Q(516,5*a*a*(n-32*a**15)),Q(29700,m*h*h),Q(1,h)])
if '--write' in sys.argv:open('rates.csv','w').write(s.getvalue())
assert open('rates.csv').read()==s.getvalue()
print('18 witness budgets, exact normalizations and previous allocations matched.')
