"""Enclose both negative-correlation frontiers by rational signs."""
from fractions import Fraction as Q
import sys,csv,io
if not __debug__:raise RuntimeError()
def cut(f,a,b):
    assert f(a)>=0>=f(b),(a,b)
    if f(a)==0:return a,a
    if f(b)==0:return b,b
    for _ in range(48):
        m=(a+b)/2
        if f(m)>=0:a=m
        else:b=m
    return a,b
def values(n):
    r=Q(1,2*n-3)
    mean=lambda t:n-n*(n-1)*t
    l=max(i*i for i in range(n%2,n+1,2) if i*i<=mean(r))
    u=(int(l**.5)+2)**2
    f=lambda t:2*n*(n-1)*(1+t)*(1-(2*n-3)*t)-(mean(t)-l)*(u-mean(t))
    low,high=cut(f,max(Q(0),Q(n-u,n*(n-1))),r)
    def signs(t):
        a,b=1,0
        for j in range(n):a,b=a-t*b,a+b
        return a
    x,y=cut(signs,Q(0),Q(4,n*n))
    assert x<=high<=Q(1,n-1)
    return [n,l,u,low,high,x,y]
s=io.StringIO()
w=csv.writer(s,lineterminator='\n')
w.writerow(['n','l','u','four_lo','four_hi','all_lo','all_hi'])
for n in range(4,65):w.writerow(values(n))
if '--write' in sys.argv:open('limits.csv','w').write(s.getvalue())
assert s.getvalue()==open('limits.csv').read()
print('61 depths, 122 endpoint enclosures verified.')
for n in (4,6,7,16,64):
    _,l,u,a,b,x,y=values(n)
    print(n,l,u,'savings floors in billionths',int(8*10**8*a),int(8*10**8*x))
