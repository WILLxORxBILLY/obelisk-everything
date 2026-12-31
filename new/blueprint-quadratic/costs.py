"""Dynamic programs. Compute finite exact rational expectations then cross-check large ranks."""
from fractions import Fraction
from decimal import Decimal,localcontext
from math import comb,factorial
from functools import lru_cache

def count(s):
    v=Fraction(1<<(s*(s-1)//2),factorial(s))
    for j in range(1,(s-1)//2+1): v*=Fraction(4**j-1,4**j)
    assert v.denominator==1
    return int(v)

def recurrence(n,T):
    C=lambda i:comb(i,2)
    @lru_cache(None)
    def D(i,j):
        if min(i,j)<0 or i+j<=1: return T(0)
        a=(1<<i)-1; b=(1<<j)-1
        ans=i+j-1+(a*D(i-1,j)+b*D(i,j-1)+a*b*D(i-1,j-1))/((1<<(i+j))-1)
        assert ans<=C(i+1)+C(j+1)
        return ans
    base=[T(0)]*4; small=base.copy(); fast=base.copy()
    for s in range(4,n+1):
        def mean(f):
            return sum(comb(s,i)*f(i,s-i) for i in range(1,s))/((1<<s)-2)
        base.append(C(s-1)+mean(lambda i,j:base[i]+base[j]))
        small.append(C(s-2)+mean(lambda i,j:small[i]+small[j]))
        fast.append(mean(lambda i,j:fast[i]+fast[j]+D(i-1,j-1)))
        assert fast[s]<=small[s] and fast[s]<=C(s)
        yield s,base[s],small[s],fast[s]

def main():
    exact={s:(a,b,c) for s,a,b,c in recurrence(24,Fraction)}
    with localcontext() as ctx:
        ctx.prec=52
        print('rank,log2_frames,original,triangle,paired,upper,arbitrary_defect,paired_exact_through_24')
        for s,a,b,c in recurrence(256,Decimal):
            h=Decimal(count(s)).ln()/Decimal(2).ln()
            assert c+Decimal('1e-42')>=h
            if s in exact:
                for d,f in zip((a,b,c),exact[s]):
                    assert abs(d-Decimal(f.numerator)/f.denominator)<Decimal('1e-42')
            print(s,*(f'{v:.10f}' for v in [h,a,b,c]),comb(s,2),comb(s-1,3),
                  exact[s][-1] if s in exact else '',sep=',')
if __name__=='__main__': main()
