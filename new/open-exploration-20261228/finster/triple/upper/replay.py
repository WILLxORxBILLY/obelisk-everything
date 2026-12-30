"""Independent reconstruction by interpolation on the actual radial parameters."""
from fractions import Fraction as Q
from itertools import combinations_with_replacement
import csv, numpy as np
from math import comb
if not __debug__:raise SystemExit('run without -O')
f=[(1,1,1)]+[tuple(map(Q,row.split())) for row in open('factors.txt')]
assert len(f)==9 and max(max(t) for t in f)<=Q(11,10) and min(min(t) for t in f)>0
def mark(i,u):
 x=(u+i)/160
 T=(1-6*x*x-6*x)/(1+6*x*x)
 U=(1-6*x*x+4*x)/(1+6*x*x)
 y=1-4*T*T/5
 assert y==6*U*U/5-1
 abc=[a+u*(b-a) for a,b in zip(f[i],f[i+1])]
 return y,T,U,abc,160**2*(1+6*x*x)
def compute(a,b):
 i,t,q,h,d=a;j,s,r,g,e=b
 C=Q(3,7)*h[0]*g[0];H=Q(25,32)*h[1]*g[1];Z=Q(25,32)*h[2]*g[2]
 def K(x):return (20+20*i*j-27*(i+j))/100+(i+j-Q(2,5))/2500+C*x+H*(x*x-Q(1,5))+Z*(x**3-3*x/7)
 l=(3*q*r-2*t*s)/5;w=l+4*t*s/5
 D=5*d*e;L=224*10**10*6250
 # Resultant of the cubic and derivative divided by the leading coefficient.
 P=C-3*Z/7; z=K(Q(0))
 delta=4*H**3*z-18*Z*H*P*z+27*Z**2*z*z+4*Z*P**3-H**2*P**2
 return [-K(l)*D**3*L,((1-l)*(1+w)-K(Q(1)))*D**2*L,(l+w-(P+2*H*l+3*Z*l*l))*D**2*L,delta*D**4*L**4]
def transform(n):
 a=[[Q(comb(n,i)*j**i*(n-j)**(n-i),n**n) for i in range(n+1)]+[Q(i==j) for i in range(n+1)] for j in range(n+1)]
 for i in range(n+1):
    t=a[i][i];a[i]=[v/t for v in a[i]]
    for j in range(n+1):
        if i!=j:a[j]=[v-a[j][i]*u for v,u in zip(a[j],a[i])]
 return np.array([[v*comb(n,i) for v in row[n+1:]] for i,row in enumerate(a)],dtype=object)
# factors at 0,1/n,...,1 for each n, then compare all ledger minima.
names=['hinge','end','slope','discriminant'];ns=[7,5,5,12]
ledger=list(csv.DictReader(open('upper.csv')))
assert len(ledger)==144
ts={n:transform(n) for n in set(ns)}
cache={(n,i):[mark(i,Q(j,n)) for j in range(n+1)] for n in ts for i in range(8)}
cnt=0
for i,j in combinations_with_replacement(range(8),2):
 for n,t in ts.items():
    rows=np.array([[compute(a,b) for b in cache[n,j]] for a in cache[n,i]],dtype=object)
    for k,degree in enumerate(ns):
        if n!=degree:continue
        vals=t@rows[:,:,k]@t.T
        assert all(x.denominator==1 and x>=0 for x in vals.flat)
        zero=np.argwhere(vals==0).tolist()
        assert zero==([[0,0]] if i==j==0 and k!=2 else [])
        row=next(v for v in ledger if int(v['left'])==i and int(v['right'])==j and v['test']==names[k])
        assert int(row['min_positive_coefficient'])==min(a for a in vals.flat if a) and int(row['zeros'])==len(zero) and int(row['degree'])==n
        cnt+=vals.size
t=mark(7,Q(1))[0];assert Q(63,100)<t<Q(7,11)
assert 2/(1-t)<Q(11,2)
assert (20+4*t-27*(t+Q(1,5)))/100+(t-Q(1,5))/2500<0
print('Independent interpolation of',cnt,'nonnegative signs, three zeros at D, ledger minima match')
print('Final mark',t,'max squared radius',2/(1-t),'tail excess',(23*t/100-Q(146,1000))-(t-Q(1,5))/2500)
