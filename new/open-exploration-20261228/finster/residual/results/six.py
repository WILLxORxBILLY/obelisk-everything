"""K6 moment certificate for all 60 signed operators, scaled costs."""
from itertools import combinations, product
from collections import Counter
from fractions import Fraction as Q
from sympy import symbols,sqrt,expand
if not __debug__:raise SystemExit(2)
def skew(x,y):return ((((x&5)<<1)^((x&10)>>1))&y).bit_count()%2
axes=list(range(1,16))
stars=[t for t in combinations(axes,5) if all(skew(i,j) for i,j in combinations(t,2))]
def labels(x):return {i for i,t in enumerate(stars) if x in t}
assert len(stars)==6
assert not any(all(skew(i,j) for i,j in combinations(t,2)) for t in combinations(axes,6))
print('maximum cliques',stars)
R=sqrt(2)
K=list(product([1,2],axes,[-1,1]))
M=Counter()
for (r,x,ex),(t,y,ey) in product(K,repeat=2):
    gap=x!=y and not skew(x,y)
    assert gap==labels(x).isdisjoint(labels(y))
    if gap:
        # Commuting independent axes have each of the four joint signs.
        v=[(1+a*sqrt(r))*(1+b*sqrt(t)) for a,b in product([-1,1],repeat=2)]
        T=expand(sum(abs(z) for z in v)**2);S=expand(sum(z*z for z in v)-T/4)
    else:
        A=expand(4*((1+int(x==y)*ex*ey*sqrt(r*t))**2-(r-1)*(t-1)))
        S=max(0,A);T=16*(r-1)*(t-1)+4*S
    base=4*(1-(r-1)*(t-1))+int(x==y)*(4*r*t+8*ex*ey*sqrt(r*t))
    assert expand(S-base-(4*r*t+4)*int(gap))==0
    assert expand(T-16*(r-1)*(t-1)-4*S+32*int(gap))==0
    if gap:M[r,t,S,T]+=1
print('ordered pairs',len(K)**2,'disjoint cost counts',sorted(M.items()))
z,w=symbols('z w')
p=1-w
assert expand(4*p*p+8*w*p+Q(4,5)*(2*w+p)**2-(24+8*w-16*w*w)/5)==0
assert Q(16)*Q(1,4)/(1+4*Q(1,4))==2
assert 44144*Q(1,4)**2+10072*Q(1,4)-3841>0
lam=symbols('lam')
q=5*lam**2/6
a=Q(17,480)-Q(11,400)*q;b=Q(37,240)-q/20
assert expand(a+b/8-Q(17,640)-Q(9,320)*(1-lam**2))==0
print('physical excess at largest admissible bias',Q(9,320)*(1-Q(4,13)**2))
