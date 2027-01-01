"""Direct directional prices on all ordered core pairs and all ordered orientations."""
from itertools import product,combinations
from fractions import Fraction as Q
from collections import Counter
import csv
assert __debug__
F=[x for x in product((0,1,-1),repeat=5) if sum(z*z for z in x)==3]
A=[(i,j) for i in range(5) for j in (1,-1)]
D=[(i,j) for i,j in combinations(range(5),2)]
def norm(x,y):
    v=[abs(a-b) for a,b in zip(x,y)]
    return sum(max(v[i],v[j]) for i,j in D)
def price(x,y):
    # Velocities -sqrt(2) x and -sqrt(2) y, before the common factor h.
    s=t=0
    for i,u in A:
        for j,v in A:
            H=1+2*u*v*(i==j)
            r=-2*(x[j]*v+y[i]*u)
            b=-4*(u*x[i]+v*y[j])
            z=2*H*r-b
            loss=z if H*H>1 else max(z,0)
            s+=loss;t+=loss+b
    assert s==t
    return Q(s,100)
with open('transport.csv','w') as f:
    w=csv.writer(f,lineterminator='\n');w.writerow(['frame']+list(range(80)))
    for i,x in enumerate(F):
        row=[]
        for y in F:
            n=norm(x,y)
            assert price(x,y)==Q(4*n,25)
            row.append(n)
        w.writerow([i]+row)
        if i==0:c=Counter(row)
        assert Counter(row)==c and c[0]==1 and len(row)==80
L=Q(4,25)*Q(75,67)*sum(c.elements())/80
t=Q(9,10)+L/16;s=-Q(1,40)+L/64
assert (L,s,t)==(Q(729,335),Q(193,21440),Q(5553,5360))
print('6400 ordered frames and 640000 word interactions checked')
print(sorted(c.items()))
print('Independent uniform excess derivative C',L,'and slopes S',s,'T',t)
print('A common frame gives slopes S -1/40 T 9/10')
assert Q(729,335)>Q(8,5) and Q(7*4*75,25*67)==Q(84,67)
print('Minimum distinct pair penalty C 84/67')
