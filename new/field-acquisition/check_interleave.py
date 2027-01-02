"""Independent scalar and image checks for the causal fork, plus whole schedules."""
from random import Random
from itertools import product
from collections import Counter
import json
from interleave import *
from dimension import peel
from interleave_game import Wide,attack,greedy
from check_order import verify,turn
rng=Random(148101)

def parity(x,y):return bin(x&y).count('1')%2

def branches():
    # Independent scalar calculation, no frame elimination. All nonzero q
    # at the first block size. Include both candidate tests at every index.
    m=13
    X=list(eye(m+1))
    y=1<<(m+1)
    fork=Fork(1,X[1:],X[1:],y,X)
    counts=Counter()
    tests=[(j,p,*fork.pair(j,p)) for j in range(fork.l+1) for p in (0,1)]
    tests.append((-1,1,*fork.pair(-1,1)))
    trials=0
    for q in range(1,1<<m):
        # M is its own inverse and only the new row sees the storage.
        M=plus(eye(m+2),outer(y,q<<1,m+2))
        w,v,seen,hit,s=fork.select(M)
        assert q==seen and parity(y,v) and parity(w,1) and parity(w,y)
        counts['special' if hit is None else 'second' if s else 'first']+=1
        for j,p,D,cols in tests:
            def evaluate(x):
                t=x^(y if parity(q<<1,x) else 0)
                if parity(1^y,t):t^=w
                if parity(2,t):t^=v
                return tuple(parity(u,t) for u in D)
            values={evaluate(x) for x in (0,cols[0],cols[1],cols[0]^cols[1])}
            assert len(values)==4
            trials+=1
    # High with identity old rows. Enumerate every relevant projection
    # of w,v. Every ordinary pair passing forces aw=1. Extra test then fails.
    survives=0
    for w in range(1,1<<(fork.l+2),2):
        for v in range(1<<(fork.l+2)):
            if v&2:continue
            if all((p*parity(d,w))==parity(d,v) for d in fork.ds for p in (0,1)):
                assert w&2
                survives+=1
    assert survives
    return dict(low=counts,pairs=trials,high_projections=1<<(2*(fork.l+1)),
                high_without_special=survives,high_all=0)

def signals():
    total_masks=0
    for d in range(2,17):
        values={signal(d,x) for x in range(1,1<<d)}
        assert len(values)==(1<<d)-1
        total_masks+=len(values)
    return total_masks

def randomized(F,I,a,b,H):
    u=row(a^row(b,F),I)
    v=rng.getrandbits(len(F))
    return v^solve([b,u],[1^dot(b,v),dot(u,v)])

def expensive():
    # One rank-two proposal at each of a number of public prefixes.
    # Transport and peel. Check the account on every proposed move.
    k=13
    n=4*k+1
    old=eye(n)
    paid=surplus=0
    def proposal(F,I,a,b,H):
        nonlocal old,paid,surplus
        J=old
        if len(H)%4==1:
            h=rng.getrandbits(n)&~1
            d=rng.getrandbits(n)
            if h and not dot(d,h):J=plus(J,outer(h,row(d,J),n))
        r=a^row(b,J)
        u=row(r,inverse(J))
        J=plus(J,outer(solve([b,u],[1,0]),r,n))
        cost=rank(plus(old,J))
        surplus+=int(cost>1)
        G=mul(mul(F,inverse(old)),J)
        N,v=peel(F,G,b)
        old=J
        paid+=cost
        assert paid>=len(H)+rank(plus(N,J))
        return v
    game=Wide(k,proposal)
    game.block(k)
    assert surplus and len(game.errors)==1
    return dict(billed_rank=paid,moves=len(game.history),expensive=surplus,
                retained=len(game.errors),debt=rank(plus(game.F,old)))

def paths():
    out=[]
    for k,kind in [(1,'greedy'),(7,'random'),(13,'greedy'),(15,'random'),(21,'greedy'),
                   (24,'random'),(32,'greedy')]:
        n=2*k+1
        B=list(eye(n))
        for _ in range(5*n):
            i,j=rng.sample(range(n),2)
            B[i]^=B[j]
        seed=rng.getstate()
        policy=greedy if kind=='greedy' else randomized
        result=attack(k,policy)
        rng.setstate(seed)
        p=attack(k,policy,narrow_basis=B)
        verify(p)
        assert p['turns']==result['small'] and result['large']-result['small']==2*k
        out.append(dict(policy=kind,**result))
    return out

def mixed():
    counts=Counter()
    for m in (13,16,17,24,30,37):
        n=2*m+1
        s=Small(1,list(eye(m+1)),list(eye(m+1)[1:]),n)
        for i in range(batch(m)):
            j,p,choice,pre=[(-1,1,1,False),(0,0,0,False),(0,1,1,False),
                            (m//2,1,0,False),(2,m-1,0,True)][i%5]
            y=(1<<(m+1+i))^rng.getrandbits(m+1+i)
            s.play(y,j,p,choice,rng.randrange(1,1<<(len(s.W)-1)),pre)
            counts['pre' if pre else 'extra' if j==-1 else 'ordinary']+=1
        verify(s.finish())
    return counts

if __name__=='__main__':
    print(json.dumps(dict(branches=branches(),signals=signals(),expensive=expensive(),
                     mixed=mixed(),paths=paths()),indent=2))
