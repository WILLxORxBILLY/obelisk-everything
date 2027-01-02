"""Exact clock horizons and the matrix-unit monomial lower bound."""
from fractions import Fraction as Q
from itertools import product
def cycles():
    trials=0
    for d in range(1,65):
        for r in range(1,d+1):
            prob=[Q(sum((k+j)%d==d-1 for k in range(r)),r) for j in range(d)]
            assert prob.index(Q(1,r))==d-r and not any(prob[:d-r])
            trials+=1
    print(trials,'clock horizons, d=1..64, all ranks')
def unique(n):
    E=[(i//2,(i+1)//2)for i in range(n)]
    def trails(v,S):
        if not S:
            if v==n//2:yield ()
        for e in S:
            a,b=E[e]
            if v==a:
                for w in trails(b,S-{e}):yield (e,)+w
    assert list(trails(0,set(range(n))))==[tuple(range(n))]
    assert max(b for _,b in E)+1==n//2+1
if __name__=='__main__':
    cycles()
    for n in range(1,30):unique(n)
    print('unique ordered path through length 29')
    for n in (10,100,1000):
        # least per-direction upper threshold j/10000 with two tests at error 1/40 each
        a,b=0,10000
        while a+1<b:
            j=(a+b)//2
            if 40*(10000-j)**n<=10000**n:b=j
            else:a=j
        print(n,'clean tests per direction, 95% simultaneous upper bound rounded up',b,'/ 10000')
