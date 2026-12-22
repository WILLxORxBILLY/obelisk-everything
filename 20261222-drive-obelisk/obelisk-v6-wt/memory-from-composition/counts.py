"""Unary experiment. Count reachable distinguishable records starting at label 0."""
from itertools import product
from math import gcd

def price(p,d):
    r=2
    while not d%r:
        r+=1
    return min(p+1,r)

def main():
    for bits in product([0,1],repeat=3):
        q=[bits[0],1,bits[1],0,bits[2]]
        assert len({tuple(q[i:i+3]) for i in range(3)})==3
    for drop,model in enumerate(['0011','0100','0110']):
        a,b,c,d=model
        hs=[a!=b or b==c,a!=c or b==d,b!=c or c==d]
        assert b!=d and hs==[i!=drop for i in range(3)]
    print('8 binary profiles and 3 independent deletions passed')
    N=72
    possible={(p,d) for p in range(1,N) for d in range(1,N+1-p)}
    for m in range(1,8):
        unresolved=set(possible)
        tried=0
        for step in product(range(m),repeat=m):
            tried+=1
            path=[0]
            for _ in range(1,N):path.append(step[path[-1]])
            for p,d in tuple(unresolved):
                if path[p-1]!=path[p+d-1]:
                    assert price(p,d)==m
                    unresolved.remove((p,d))
        print(m,'states,',tried,'successor maps,',len(possible)-len(unresolved),'new minima')
        possible=unresolved
    assert not possible
    print('All',N*(N-1)//2,'pairs through',N,'copies passed')
    d=1
    for m in range(2,21):
        d=d*(m-1)//gcd(d,m-1)
        assert price(m-1,d)==m
        print('records',m,'compare',m-1,m-1+d)
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Assertions required')
    main()
