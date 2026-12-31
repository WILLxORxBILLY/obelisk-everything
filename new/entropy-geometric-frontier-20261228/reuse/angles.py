"""Integer enclosures only. Bound every unordered triple in the dyadic angle test."""
from math import isqrt
from functools import lru_cache
from bisect import bisect_right
from pathlib import Path
import json,sys
if not __debug__:raise RuntimeError("enable assertions")
M=10**30
@lru_cache(None)
def cosine(j,n):
    j%=n
    if 2*j>n:return cosine(n-j,n)
    if j==0:return M,M
    if 2*j==n:return -M,-M
    if 4*j==n:return 0,0
    if 4*j>n:
        l,h=cosine(n//2-j,n)
        return -h,-l
    l,h=cosine(j,n//2)
    return isqrt((M+l)*M//2),isqrt((M+h)*M//2)+1
def lattice(n):
    # x=4 M q, y=4 M^2 times the scaled return N F.
    a=[(M-u,M-l) for l,u in (cosine(j,n) for j in range(n//2+1))]
    assert all(0<=l<=u<=2*M and u-l<10**5 for l,u in a)
    right=[3*u for l,u in a[:n//4+1]]
    left=[3*l for l,u in a[:n//4+1]]
    assert all(x<y for x,y in zip(right,left[1:]))
    low=[(isqrt((4*M-3*u)*M)+3*isqrt(l*M))**2 for l,u in a[:n//4+1]]
    high=[(isqrt((4*M-3*l)*M)+1+3*(isqrt(u*M)+1))**2 for l,u in a[:n//4+1]]
    assert all(x<y for x,y in zip(high,low[1:]))
    def chord(x,xs,ys):
        j=min(len(xs)-2,bisect_right(xs,x)-1)
        return ys[j]+(x-xs[j])*(ys[j+1]-ys[j])//(xs[j+1]-xs[j])
    count=0;closest=None
    for i,(l1,u1) in enumerate(a):
        if i>n//4:break
        for j in range(i,len(a)):
            l2,u2=a[j]
            if l2>M:break
            for k in range(max(i+1,j),len(a)):
                l3,u3=a[k]
                if l3>u1+u2 or l2+l3>2*M:break
                # If even the lower bound fails, the triple is inadmissible.
                x=l1+l2+l3
                assert x<=3*M
                upper=(4*M-x,u2+u3-l1,u1+u3-l2,u1+u2-l3)
                count+=1
                y=sum(isqrt(v*M)+1 for v in upper)**2
                diff=chord(x,right,low)-y
                assert diff>0,(n,i,j,k,diff)
                closest=min(closest or (diff,i,j,k),(diff,i,j,k))
    print("N",n,"strict comparisons",count,"closest enclosure",closest and closest[1:])
    if n==512:
        x=6*M//5
        assert right[75]<x<left[76]
        lower=chord(x,right,low);upper=chord(x,left,high)+1
        L=lower*10**15//(4*M*M);U=upper*10**15//(4*M*M)+1
        assert L==3187390744490773 and U==L+1
        print("e=1/5: 10^15 times 512 F strictly between",L,"and",U)
        # Record outward enclosures of q and N F in common scaled units.
        return {"scale":str(M),"nodes":[[str(v) for v in row] for row in zip(left,right,low,high)],"strict":count,"at_fifth":[L,U]}
for k in range(2,10):
    data=lattice(2**k)
out=Path(__file__).with_name("angles.json")
s=json.dumps(data,separators=(',',':'))+'\n'
if '--build' in sys.argv:out.write_text(s)
assert out.read_text()==s
from fractions import Fraction as Q
c=Q(59,100);r=Q(866,1000);L=Q(693,1000)
assert all(cosine(i,512)[0]>M*c for i in (75,76))
assert Q(36,49)+Q(4,147)*(1-c*c)*Q(200,256)<r*r
assert L<2*sum(Q(1,3)**(2*k+1)/(2*k+1)for k in range(6))
assert 1+(1-1/(2*L))*c**2+(1-7/(12*L))*c**4>Q(111,100)
assert (sum(r**(2*k)/(2*k+1)for k in range(31))+r**62/(63*(1-r*r)))/(2*L)<Q(11,10)
print("Opposite entropy slopes certified at e=1/5.")
