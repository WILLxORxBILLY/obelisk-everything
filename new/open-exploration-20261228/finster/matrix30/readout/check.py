"""Actual transvections on m=1,2. Full history is discarded before decoding."""
from fractions import Fraction as F
from collections import Counter
from itertools import product
assert __debug__
def step(L,a,m):
    def B(x):
        return (((a>>m)&x)^((x>>m)&a)).bit_count()%2
    assert all(B(x)==0 for x in L)==(a in L)
    out=frozenset((x^a if B(x) else x) for x in L)
    assert (out==L)==(a in L)
    return out
def run(m,counts):
    mix=Counter()
    for n,w in counts:
        base=frozenset(range(2**m))
        nums=Counter(); moves=0
        for word in product(range(4**m),repeat=n):
            L=base
            for k in word:
                P=step(L,k,m)
                moves+=L!=P;L=P
            nums[len(base & L).bit_length()-1]+=1
        d=(4**m)**n
        assert moves==d*n*(1-F(1,2**m))
        print('m, length, exact counts',m,n,sorted(nums.items()))
        for j,k in nums.items():mix[j]+=F(k,d)*w
    return mix
assert run(1,[(1,F(1))])=={0:F(1,2),1:F(1,2)}
assert run(2,[(0,F(3,91)),(2,F(24,91)),(3,F(64,91))])=={0:F(3,7),1:F(3,7),2:F(1,7)}
assert F(7,6)*F(240,91)==F(40,13)
for k in range(1,6):
    inc=[F(1,k)]*(2*k)+[F(0)]*(10-2*k)
    p=[(3+e)/32 for e in inc]
    assert sum(p)==1 and F(7,50)+8*sum(x*x for x in p)-F(47,50)==(F(1,k)-F(1,5))/64
def cost(n,b):
    # After the first digit these three examples have remainder period four.
    rem=[pow(b,i,n) for i in range(1,6)]
    assert rem[0]==rem[-1]
    return 1+sum(F(x,b**i) for i,x in enumerate(rem[:4],1))/(1-F(1,b**4))
assert cost(10,2)==F(23,5) and cost(5,2)==F(18,5)
assert cost(10,32)<F(16,15)
print('fresh 10, fresh 5, grouped 10',cost(10,2),cost(5,2),cost(10,32))
print('five compatible relabeling costs PASS')
