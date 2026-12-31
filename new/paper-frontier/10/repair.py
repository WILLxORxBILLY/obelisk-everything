"""Two leaking ends. Test the bound on order and the sign of diagonal repair."""
from collections import Counter
from math import comb
def terms(T,u,v,sym=True):
    return sum(w*(a**u*b**v+sym*a**v*b**u) for (a,b),w in T.items())
def price(T):return sum(max(0,w)for w in T.values())
def margin(T,d):
    r=Counter()
    for p,w in T.items():r[p[d]]+=w
    return r
def test(k,base):
    u={base+4*i:(-1)**i*comb(k,i)for i in range(k+1)}
    c=max(u)+4
    scale=4*c+1
    L={(i,c):w for i,w in u.items()}
    R={(c,i):w for i,w in u.items()}
    X={(i,i):-w for i,w in u.items()}
    assert margin(L,0)==margin(R,1)==u and margin(L,1)==margin(R,0)==Counter()
    assert margin(X,0)==margin(X,1)==Counter({i:-w for i,w in u.items()})
    Y={(scale*i,scale*i):w for i,w in u.items()}
    Y.update({(scale*c,scale*i):-w for i,w in u.items()})
    Y.update({(scale*i,i):-w for i,w in u.items()})
    Y.update(R)
    assert all(i>=j and i%4==j%4==1 for i,j in Y)
    assert margin(Y,0)==margin(Y,1)==Counter()
    assert 3*price(Y)==4*(price(L)+price(X)+price(R))
    n=0
    for a in range(k+4):
        for b in range(a%2,k+4,2):
            cost=a+b+2*(a%2)
            if cost<k+1:
                assert terms(L,a,b)==terms(R,a,b)==terms(X,a,b,False)==terms(Y,a,b)==0
                n+=1
    assert terms(X,k+1,0,False)!=0
    return n
assert __debug__
print(sum(test(k,b)for k in range(1,16,2)for b in range(1,42,4)),'vanishing test groups on 88 two-wall trades')
