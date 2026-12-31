"""Exact constants and a nontrivial marked law from four orthogonal rank-one rays."""
from fractions import Fraction as F
from itertools import product
import csv
assert __debug__
cap=((1-F(4,5))/2)**4
assert 101/cap==1010000
assert F(19,12)**2>F(5,2) and F(5,4)**2<2
assert F(2,5)*(5-3*F(19,12))==F(1,10)
assert F(4,25)*F(7,2)<F(3,4)**2
gap=F(1,100)**2/700
assert gap==F(1,7000000)
B=F(68,25)
dist=gap/(B+F(47,200))
# K on the four normalized coordinate rays is B I - .94/16 J.
def K(p,q):return B*sum(a*b for a,b in zip(p,q))-F(47,800)
def I(p):return K(p,p)
# mark first ray, mass chosen at half its row cap
r=F(47,800)/B/2
mark=[1,0,0,0]
p=[r]+[(1-r)/3]*3
packets=[[r]+[(1-r)*int(i==j) for i in range(3)] for j in range(3)]
assert all(K(mark,q)==K(mark,p)==-F(47,1600) for q in packets)
assert all(sum(h)/3==v for h,v in zip(zip(*packets),p))
var=I(packets[0])-I(p)
assert var==B*F(2,3)*(1-r)**2
for n in range(1,7):
 s=0
 for votes in product(range(3),repeat=n):
    empirical=[r]+[(1-r)*votes.count(i)/n for i in range(3)]
    s+=I(empirical)
 assert s/3**n==I(p)+var/n
with open('bounds.csv','w',newline='') as f:
 w=csv.writer(f,lineterminator='\n')
 w.writerow(['exponent','n','mass','budget','probe_gap','tv','packet_variance'])
 for j in range(13):
    n=10**j
    for h in range(21):
        t=F(h,20)
        w.writerow([j,n,t,B*t*t/n,gap,dist,var/n])
print('Cap, insertion, TV and 273 residual budgets checked.')
print('Four orthogonal rays. Row',K(mark,p),'variance',var,'enumerated 1092 ordered lists.')
