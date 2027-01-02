"""Construct and verify a shortest-horizon, minimum-reply, restoring mask experiment."""
from spectrum import rank,full,spectrum
from itertools import combinations,product
from functools import reduce
import json

def plan(masks):
    # monotone degree then lex. Skip a branch if its parent was rejected.
    pivots={}
    basis=[]
    level=[()]
    while level:
        next_level=[]
        for s in level:
            for i in range(s[-1]+1 if s else 0,len(masks)):
                t=s+(i,)
                u=reduce(int.__and__,(masks[j] for j in t))
                while u:
                    b=u.bit_length()
                    if b not in pivots:
                        pivots[b]=u
                        basis.append(t)
                        next_level.append(t)
                        break
                    u^=pivots[b]
        level=next_level
    tests={}
    for s in basis:
        n=len(s)
        for a in range(3):
            if n==1:
                w=[(a,s[0]),(2,s[0])] if a!=2 else [(2,s[0])]
            elif n==2:
                w=[(a,s[0]),(2,s[1])] if a!=2 else [(2,s[0]),(0,s[1]),(2,s[1])]
            else:
                w=[((a+i)%3,j) for i,j in enumerate(s[:-2])]
                w+=[(int(w[-1][0]==0),s[-2]),(2,s[-1])]
            tests[tuple(w)]=(s,a)
    return basis,tests

def check(masks):
    basis,tests=plan(masks)
    k=len(set(sum(((m>>i)&1)<<j for j,m in enumerate(masks))
              for i in range(max(masks).bit_length()))-{0})
    assert len(basis)==k
    nodes={w[:i] for w in tests for i in range(1,len(w)+1)}
    assert len(nodes)<=5*k
    horizon=max(map(len,tests))
    assert horizon==next(d for d in range(horizon+1) if spectrum(masks,d)==3*k+1)
    # Forward action on independent column labels for all physical sites, with p=0.
    n=max(masks).bit_length()
    x=[[1<<(3*i+j) for j in range(3)] for i in range(n)]
    old=[s[:] for s in x]
    p=0
    taps=[]
    def turn(a,j):
        nonlocal p
        for i,z in enumerate(x):
            if masks[j]>>i&1:
                z[(a+1)%3]^=z[a]
                z[(a+2)%3]^=z[a]
                if a==2:p^=z[a]
    def visit(node):
        if node in tests:taps.append((len(node),p))
        for a in product(range(3),range(len(masks))):
            if node+(a,) in nodes:
                turn(*a)
                visit(node+(a,))
                turn(*a)
    visit(())
    assert p==0 and x==old and rank(t for d,t in taps)==len(taps)==3*k
    assert all(1+rank(t for d,t in taps if d<=i)==spectrum(masks,i) for i in range(horizon+1))
    return dict(masks=len(masks),atoms=k,depth=horizon,commands=2*len(nodes),reads=len(taps)+1)

if __name__=='__main__':
    data=[check(full(i)) for i in range(1,9)]
    # every spanning or redundant family on three places, and a nonuniform example
    extra=[check(list(t)) for r in range(1,8) for t in combinations(range(1,8),r)
           if reduce(int.__or__,t)==7]
    print(json.dumps(dict(cube=data,irregular=check([19,30,44,7]),families=len(extra)),indent=2))
