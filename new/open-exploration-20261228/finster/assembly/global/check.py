from fractions import Fraction as Q
from itertools import product
import csv
if not __debug__:raise RuntimeError('enable assertions')
e=Q(1,10**514);w=7*e/2;a=(5+2*w)/(2-2*w);u=1/(1+a)
def price(c):
 return (max(0,(1+a*c)**2-(a-1)**2)+Q(7,50)*(a-1)**2-Q(47,50))*u*u
A=price(1)-price(Q(1,5));B=price(Q(-3,5))
assert price(Q(1,5))==B and A==8*(1-w)*(5+2*w)/49 and B==-(76*w*w-544*w+125)/2450
t=-B/A
assert Q(0)<t<Q(1,16)
assert (1-3*u)**2*(2-7*u)**2==e*e*(1+6*w)**2>e**2
assert A/16+B==w*(67-18*w)/350
def down(z):return str(int(z*10**10)//10**10)+'.'+str(int(z*10**10)%10**10).zfill(10)
with open('barrier.csv','w',newline='')as f:
 c=csv.writer(f,lineterminator='\n')
 c.writerow(['marks','unmarked','excess_e514_floor','H2_floor','ratio_e514_floor','integer_order_log10'])
 for l in range(1,16):
    m=16-l
    p=[t]*l+[(1-l*t)/m]*m
    E=A*sum(x*x for x in p)+B
    assert sum(p)==1 and min(p)>0 and A*t+B==0
    assert E==A*(1-l*t)*(1-16*t)/m
    h2=(1-l*t)**2*(A+B-l*B*B/(A+l*B))
    assert h2==A*(1-l*t)*(1-(l+1)*t)
    if l==1:assert 0<E<Q(68,100)*e and 4*10**514*E<Q(68,25)
    if m==1:assert E==h2
    else:assert E*10**511<h2
    c.writerow([l,m,down(E/e),down(h2),'exact one unscaled' if m==1 else down(E/h2/e),len(str(int(h2/E)))-1])
assert all(A/(2*n)+B<Q(68,25*n) for n in range(1,8))
print('Exact 10^-514 displacement. D > 10^-1028. Common spectral marks 1 through 15.')
print('One-probe test blocked through 4*10^514. First 14 pivot panels through 10^511. One residual gives exact equality.')
def cost(n,d,j):return Q(j+d,j*(n-d+1-j))
with open('budget.csv','w',newline='')as f:
 c=csv.writer(f,lineterminator='\n')
 c.writerow(['N','d','s','k','loss','previous'])
 for h,d in product(range(4,17),[3,6,12,24,48]):
    n=2**h
    if n<=d:continue
    z,j=min((cost(n,d,j),j)for j in range(1,n-d+1))
    c.writerow([n,d,j-1,n-d+1-j,z*Q(68,25),Q(68,25*(n//(d-1)))])
print('Exact minimizing integer allocation on powers of two.')
