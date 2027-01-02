"""Exact binary experiments. No actor or word identity passes to the reconstruction."""
from itertools import combinations,permutations,product
from functools import reduce,lru_cache
from operator import xor
import runpy
def dot(a,b):return (a&b).bit_count()%2
def add(xs):return reduce(xor,xs,0)
def bit(i):return 1<<i
def ids(x):
    while x:
        t=x&-x
        yield t.bit_length()-1
        x^=t
def span(L):
    out=[0]
    for x in L:out+=[v^x for v in out]
    return sorted(set(out))
def reduce_on(piv,x):
    for k in sorted(piv,reverse=True):
        if x&bit(k):x^=piv[k]
    return x
def basis(L):
    piv={}
    for x in L:
        y=reduce_on(piv,x)
        if y:piv[y.bit_length()-1]=y
    # unique echelon presentation
    for k in sorted(piv):
        for h in sorted(piv):
            if h>k and piv[h]&bit(k):piv[h]^=piv[k]
    return tuple(piv[k]for k in sorted(piv))
def intersection(A,B):
    piv={};out=[]
    for x,y in [(a,a)for a in A]+[(b,0)for b in B]:
        while x:
            i=x.bit_length()-1
            if i not in piv:piv[i]=(x,y);break
            p,q=piv[i];x^=p;y^=q
        if not x and y:out.append(y)
    return basis(out)
def dual(L,i):
    piv={}
    for j,x in enumerate(L):
        y=int(i==j)
        while x:
            k=x.bit_length()-1
            if k not in piv:piv[k]=x,y;break
            a,b=piv[k];x^=a;y^=b
        assert x
    z=0
    for k,(a,b)in sorted(piv.items()):z|=(dot(z,a)^b)<<k
    return z
def swap(z,n):return (z>>n)|((z%(1<<n))<<n)
def pair(a,b,n):return dot(a,swap(b,n))
def turn(p,z,n):return z^(p if pair(p,z,n)else 0)
def burst(n,P,a,word):
    z=a
    for i in word:z=turn(P[i],z,n)
    return a^z
def charge(p,n):return dot(p,p>>n)
def frame(X):
    n=len(X)
    return tuple(x|(dual(X,i)<<n)for i,x in enumerate(X))
def mix(P,s):return add(P[i]for i in ids(s))
def plant(n,P):
    # Independent triangular mixtures, changing order, hidden even duplicates.
    def ask(a):
        L=[i for i,p in enumerate(P)if pair(p,a,n)]
        return [burst(n,P,a,L[:k+1]+[L[0],L[0]])for k in reversed(range(len(L)))]
    return ask
def discover(n,q,ask):
    U=basis(ask(q))
    assert len(U)==n and all(not pair(x,y,n)for x in U for y in U)
    blocks=[U];history=[]
    while any(len(L)>2 for L in blocks):
        # Separate every nontrivial block on this pass. Use a q-hot basis to
        # choose an index functional not constant on q-hot vectors there.
        L=[]
        for block in blocks:
            w=next(x for x in block if pair(q,x,n))
            L.extend(x if pair(q,x,n) else x^w for x in block)
        targets=[];i=0
        for B in blocks:
            if len(B)>2:targets.append(i)
            i+=len(B)
        r=swap(add(dual(L,i)for i in targets),n)
        a,b=basis(ask(r)),basis(ask(q^r))
        if len(a)+len(b)!=n or basis(a+b)!=U:raise ValueError("incomplete or inconsistent split")
        blocks=[h for v in blocks for t in (a,b) if (h:=intersection(v,t))]
        assert sum(map(len,blocks))==n
        history.append((r,[len(v)for v in blocks]))
    recovered=sorted(x for v in blocks for x in span(v)if pair(q,x,n))
    assert len(recovered)==n
    return recovered,history
def legal(n,paired=False):
    # Basis axes are coordinates of the saturated silent span. q is parity.
    odd=[x for x in range(1,1<<n)if x.bit_count()%2]
    def orth(v,A):
        if len(v)==n:yield v;return
        for i,x in enumerate(A):
            yield from orth(v+(x,),[y for y in A[i+1:]if not dot(x,y)])
    for v in (orth((),odd)if paired else combinations(odd,n)):
        if len(basis(v))==n:yield v
def answers(v,a):return tuple(basis([x for x in v if dot(a,x)==b])for b in (0,1))
def game(n,paired):
    worlds=list(legal(n,paired))
    actions=[]
    for a in range(1,1<<(n-1)): # complements identical up to exchange
        blocks={}
        for i,v in enumerate(worlds):
            t=answers(v,a);blocks[t]=blocks.get(t,0)|(1<<i)
        actions.append(tuple(blocks.values()))
    @lru_cache(None)
    def win(s,k):
        if s.bit_count()<=1:return True
        if k<=0:return False
        return any(all(win(s&b,k-1)for b in act if s&b)for act in actions)
    k=next(k for k in range(n+1)if win((1<<len(worlds))-1,k))
    assert k==(0 if n<=3 else (n-1)//2)if paired else k==max(0,n-2)
    return len(worlds),k
if __name__=='__main__':
    for n in range(2,6):print('arbitrary',n,game(n,False))
    for n in range(2,8):print('paired',n,game(n,True))
    d=runpy.run_path('prior30.py')
    for j,e in enumerate(d['E']):
        P=[d['L'][x]for x in e];q=add(dual([x%8 for x in P],i) for i in range(3))<<3
        Y,h=discover(3,q,plant(3,P))
        assert sorted(P)==Y and len(h)==1
        assert d['T'][j]==(len({dot(swap(13,3),x)if pair(51,x,3)else 2 for x in Y})==3)
    print('all 28 old frames and literal bits pass after mixed deliveries')
    for n in [3,4,8,12,24]:
        X=tuple(bit(i)^(bit(i-1)if i else 0)for i in range(n))
        P=frame(X)
        q=swap(add(dual(P,i)for i in range(n)),n)
        Y,h=discover(n,q,plant(n,P))
        assert Y==sorted(P)
        print('rank',n,'pairs',len(h),'largest residual dimensions',[max(b)for _,b in h])
    try:discover(n,q,lambda a:plant(n,P)(a)if a==q else [])
    except ValueError:print('missing split rejected')
    else:raise AssertionError
