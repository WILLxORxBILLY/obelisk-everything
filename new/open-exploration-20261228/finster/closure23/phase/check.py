"""Exact physical line slopes by averaging the Clifford pair formula."""
from fractions import Fraction as Q
from itertools import product
assert __debug__
def price(a,rows):
    S=T=0
    for m,n in rows:
        h=(1+a*m)**2
        d=(a-1)**2
        # Two roots each twice. For negative real roots only magnitudes enter.
        T+=n*max(d,h)
        S+=n*max(0,h-d)
    N=sum(n for m,n in rows)
    return S/(64*N),T/(16*N)
W=price(Q(2),[(1,1),(-1,1),(0,8)])
D=price(Q(5,2),[(Q(sum(p),5),1) for p in product((-1,1),repeat=5) if p.count(-1)%2==0])
k=(W[0]-D[0])/(D[1]-W[1])
assert W==(Q(1,80),Q(9,80)) and D==(Q(5,512),Q(23,128))
assert k==Q(7,172) and W[0]+k*W[1]==Q(47,2752)
gap=Q(1,2**26)/(128*(Q(1,8)-k))
assert gap>Q(1,10**9) and Q(22,4)<=8
print('W',*W,'D',*D,'crossing',k,'price',W[0]+k*W[1])
print('jump exceeds',gap,'times 10^-1024')
