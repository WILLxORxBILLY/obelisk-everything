"""Exact measured cost, tangent bounds and the one-table gate."""
import csv
from fractions import Fraction as Q
assert __debug__
def quota(n):
 return Q(16*(n-16),48-n) if n<=26 else n-Q(94,5)
def phi(t):
 m=1+int(t)
 return 2*m+1-Q(m*(m+1),1+t)
def trial():
 with open('quota.csv','w') as f:
    w=csv.writer(f,lineterminator='\n')
    w.writerow('N within packDivisor simplexLimit'.split())
    for n in range(17,161):
        k=quota(n);u=k/16
        assert 0<k<n-16
        if n<=26:
            assert 16*phi(u)==n
            if n<26:
                slope=2/(1+u)**2
                assert slope>1 and phi(u)+slope*(1-u)-2>Q(102,1000)
            else:assert Q(102,1000)+15*Q(7,40)<n-16-k
        else:assert k+16*(1+Q(7,40))==n
        a,r=divmod(n,16);T=Q(16-r,a)+Q(r,a+1)
        lim=T/(256-16*T)
        assert lim<=1/k and (n>26 or lim==1/k)
        w.writerow([n,k,n-16,lim])
 assert (3-Q(7,40))**2<8 and (5-Q(102,1000))**2<24
 print('144 quotas, sharp uniform constants at all 10 sizes 17..26')
 print('W D squared Gram distances',Q(16,9),Q(80,49))
 print('diameter contradiction',Q(1,32),'<',Q(7,100))
if __name__=='__main__':trial()
