"""Exact two-sided nonrandomized sign test, stopping on a fixed number of disagreements.
Choose the smallest disagreement count giving at least 95 percent power in the
specified transverse example at conditional size at most 5 percent. No simulation.
"""
from math import comb
from fractions import Fraction as F

def rate(x):
    return max(F(0), min(F(1), (1+x)/2))
x,y=F(3,5),F(4,5)
assert x*x+y*y==1
p,q=rate(x/4+y/8),rate(x/4-y/8)
assert (p,q)==(F(5,8),F(21,40))
a,b=p*(1-q),(1-p)*q
theta=a/(a+b)
assert theta==F(95,158)
print('Example yes probabilities:',p,q)
print('Discordance:',a+b,'P-only given discordance:',theta)
def limits(n):
    mass=0
    for t in range((n+1)//2):
        nxt=mass+comb(n,t)
        if 40*nxt>2**n:break
        mass=nxt
    else:raise AssertionError('two tails must stop before the middle')
    return t-1,F(2*mass,2**n)
def power(n,t):
    # sum tails via integer recurrence, including both endpoints
    lo=63**n
    hi=95**n
    total=0
    for j in range(t+1):
        total+=lo+hi
        lo,rem=divmod(lo*(n-j)*95,(j+1)*63)
        assert rem==0
        hi,rem=divmod(hi*(n-j)*63,(j+1)*95)
        assert rem==0
    return F(total,158**n)
best=(F(0),0)
for n in range(1,1001):
    t,alpha=limits(n)
    power_n=power(n,t)
    assert alpha<=F(1,20)
    if power_n>=F(19,20):break
    best=max(best,(power_n,n))
else:raise AssertionError('increase scan')
assert best[0]<F(19,20)
assert alpha+F(2*comb(n,t+1),2**n)>F(1,20)
assert power_n==sum(F(comb(n,j)*95**j*63**(n-j),158**n) for j in range(n+1)
                    if j<=t or j>=n-t)
print('First passing number of discordances:',n)
print('Reject equality if P-only count <=',t,'or >=',n-t)
print('Null size %.10f; power %.10f'%(alpha,power_n))
print('Best smaller count',best[1],'power %.10f'%best[0])
print('Expected number of independent pairs for this alternative',n/(a+b),float(n/(a+b)))
