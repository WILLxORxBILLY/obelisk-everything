"""Audit equality on eventually periodic sequences independently of gcd tests."""
from math import gcd,lcm
from itertools import product

def covers(keys,values):
    table={}
    for k,v in zip(keys,values,strict=True):
        if table.setdefault(k,v)!=v:
            return False
    return True

def precision(q,k,h):
    b=k
    while (g:=gcd(q,b))>1:
        b//=g
    return q*(k//b)**h

def audit():
    count=0
    for mu,d,k in product(range(7),range(1,49),range(2,17)):
        def r(n):
            return n if n<mu else mu+(n-mu)%d
        # The pair of actual state sequences repeats from mu onwards
        # with a joint period dividing d. For residue tasks use lcm(d,q).
        ns=range(1,mu+d+1)
        a=covers([r(k*n) for n in ns],[r(n) for n in ns])
        assert a==(mu<=1 and gcd(k,d)==1)
        for q in range(1,13):
            ns=range(1,mu+lcm(q,d)+1)
            ok=covers([r(k*n) for n in ns],[n%q for n in ns])
            assert ok==(d//gcd(k,d)%q==0)
            count+=1
    print('Terminal tasks',count,'reusable tasks',count//12,'transients 0..6, d 1..48, k 2..16, q 1..12')
    for q,k,h in product(range(1,17),range(2,21),range(5)):
        v=precision(q,k,h)
        for d in [*range(1,257),v-1 if v>1 else 1,v,2*v,3*v,v+1]:
            assert (d//gcd(k**h,d)%q==0)==(d%v==0)
    for q,k in [(2,3),(2,6),(6,10),(12,18)]:
        print('q',q,'k',k,'minimal periods at depth 0..5',[precision(q,k,h) for h in range(6)])
    # A mixture of available depths, including composite paths.
    for q in range(1,12):
        paths=[1,3,6,10,18,30,36]
        least=lcm(*(precision(q,k,1) for k in paths))
        for d in range(1,2001):
            assert (d%least==0)==all(d//gcd(d,k)%q==0 for k in paths)
    print('Mixed paths',paths,'q 1..11, d 1..2000')
if __name__=='__main__':
    audit()
