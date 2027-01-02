# the two facts about drawing without return used in the proof. B = how many of a class of r are among m drawn of k, mean u = m r / k; y >= 1.
# (a) E[1/(y+B)] <= (1/(y+u)) (1 + C u/(y+u)^2)     (b) E[B/(y+B)] >= c u/(y+u)
from math import comb
from fractions import Fraction as F
C=0; c=9
for k in range(2,26):
    for r in range(1,k+1):
        for m in range(1,k+1):
            u=F(m*r,k); den=comb(k,m); P=[(b,F(comb(r,b)*comb(k-r,m-b),den)) for b in range(max(0,m-(k-r)),min(r,m)+1)]
            for y in (1,2,3,5,9,20):
                e=sum(p/(y+b) for b,p in P); C=max(C,float((e*(y+u)-1)*(y+u)**2/u)); c=min(c,float(sum(p*F(b,y+b) for b,p in P)*(y+u)/u))
print('least C that works:',C,' largest c that works:',c)
