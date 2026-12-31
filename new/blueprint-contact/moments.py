"""Independent all-depth shift-count formula and universal calibration bound."""
from geometry import *
from collections import Counter
import csv,math
from fractions import Fraction
def law_spectrum():
    def nonsing(law):
        piv=[0]*6
        rows=[0]*6
        for i,(x,y) in enumerate(I):
            if bit(law,i):
                rows[x]|=1<<y; rows[y]|=1<<x
        for v in rows:
            while v and piv[v.bit_length()-1]:v^=piv[v.bit_length()-1]
            if not v:return 0
            piv[v.bit_length()-1]=v
        return 1
    f=list(map(nonsing,range(32768)))
    for i in range(15):
        k=1<<i
        for j in range(len(f)):
            if not j&k:f[j],f[j+k]=f[j]+f[j+k],f[j]-f[j+k]
    peak=max(map(abs,f[1:]))
    assert f[0]==13888 and peak==448
    print('Law spectrum',sorted(Counter(f).items()))
    print('Small slice minimum', (f[0]-7*peak)//8)
    # Query 14 law bits by using a radical pivot on the odd restriction.
    # Check the pivot answer on all disclosures and incidence of chart roles.
    q=[z for z in range(64) if not cal()[1](z)]
    b,h=cal()
    assert {sum(not (h(x)^b(x,y)) for y in q) for x in range(1,64)}=={20}
    assert 13888*20>2**18
    for a in range(1<<15):
        if not nonsing(a):continue
        b,_=cal(a)
        row=[sum(bit(a,i)<< (x+y-j) for i,(x,y) in enumerate(I) if j in (x,y)) for j in range(5)]
        zs=[z for z in range(1,32) if all(not (r&z).bit_count()%2 for r in row)]
        assert len(zs)==1
        z=zs[0];p=z&-z
        assert b(p,32)==1^b(z^p,32)
    print('14 adaptive law calls and 6 roles verified')
def Gaussian(d,k):
    return math.prod((1<<d)-(1<<j) for j in range(k))//math.prod((1<<k)-(1<<j) for j in range(k))
def shifts():
    t=Tree()
    rows=list(csv.DictReader(open('evidence/bridge.csv')))
    bins=[]
    # Compute the transform independently for every marked output.
    for z in t.marks:
        perp=[x for x in range(1,64) if not t.B(x,z)]
        pool={frozenset([0])}
        by=[]
        for k in range(5):
            by.append(Counter(sum(1-2*t.Q(x) for x in d) for d in pool))
            assert sum(by[-1].values())==Gaussian(4,k)*(1<<k)
            if k<4:
                pool={d.union(x^y for y in d) for d in pool for x in perp if x not in d and x^z not in d}
        if bins:assert bins==by
        bins=by
    for k,row in enumerate(bins):print('shift',k,sorted(row.items()))
    for n in range(1,11):
        C=[32*sum(count*((8+2*s)>>k)**n*((8-2*s)>>k)**(n-1)
                     for s,count in row.items()) for k,row in enumerate(bins)]
        unique=[0]*5
        for k in range(4,-1,-1):
            val=C[k]-sum(Gaussian(j,k)*(1<<j)*unique[j] for j in range(k+1,5))
            assert val>=0 and val%(1<<k)==0
            unique[k]=val>>k
        v=sum(unique)
        assert v*16==16*C[0]-8*C[1]+12*C[2]-42*C[3]+315*C[4]
        assert Fraction(C[1],C[0])==45*Fraction(1,5)**n+Fraction(45,2)*Fraction(4,15)**n
        assert Fraction(C[0],20**n*12**(n-1))==Fraction(64,4**n)
        if n>=2:assert unique[3]==240 and unique[4]==0
        shapes=math.comb(2*n-2,n-1)//n
        if n<=5:
            for k,num in enumerate(unique):
                actual=sum(int(r['admitted_trees']) for r in rows if int(r['rank'])==6-k and int(r['cherries'])==n)
                assert 28*shapes*num==actual
        print(n,'moments',*C,'admitted per root and shape',v,'all',28*shapes*v)
if __name__=='__main__':law_spectrum();shifts()
