"""One matrix per pointed chunk. No archive of operands or chronological replay."""
from fractions import Fraction
from functools import lru_cache
from itertools import product
from math import comb,lcm
from control import B,K,act,paths,effect,inc

@lru_cache(None)
def bank(d):
    r=range(1,1<<d)
    return tuple(tuple(K(d,i,j) for j in r) for i in r)

def mm(A,B):
    bt=list(zip(*B))
    return tuple(tuple(sum(a*b for a,b in zip(row,col)) for col in bt) for row in A)

def eye(n):
    return tuple(tuple(int(i==j) for j in range(n)) for i in range(n))

@lru_cache(None)
def section(d):
    # A matrix G/L satisfying K G K = L K. Works even for singular K.
    k=bank(d)
    n=len(k)
    rows=[list(map(Fraction,r+s)) for r,s in zip(k,eye(n))]
    piv=[]
    for col in range(n):
        r=len(piv)
        f=next((i for i in range(r,n) if rows[i][col]),None)
        if f is None: continue
        piv.append(col)
        rows[f],rows[r]=rows[r],rows[f]
        rows[r]=[x/rows[r][col] for x in rows[r]]
        for j in range(n):
            if j!=r and rows[j][col]:
                rows[j]=[x-rows[j][col]*y for x,y in zip(rows[j],rows[r])]
    L=lcm(*(x.denominator for row in rows for x in row[n:]))
    G=[(0,)*n]*n
    for i,a in enumerate(piv):
        G[a]=tuple(int(x*L) for x in rows[i][n:])
    assert mm(mm(k,G),k)==tuple(tuple(L*x for x in r) for r in k)
    return tuple(G),L,len(piv)

def star(d,right,left):
    G,L,_=section(d)
    P=mm(mm(right,G),left)
    assert all(x%L==0 for row in P for x in row)
    return tuple(tuple(x//L for x in row) for row in P)

def move(d,X,a,c):
    k=bank(d)
    return tuple(tuple(u+c*k[i][a-1]*v for u,v in zip(row,X[a-1])) for i,row in enumerate(X))

def rightMove(d,P,a,c):
    k=bank(d)
    R=[list(row) for row in P]
    for row in R:
        row[a-1]+=c*sum(t*u for t,u in zip(row,k[a-1]))
    return tuple(tuple(r) for r in R)

def column(X,x):
    return tuple(r[x-1] for r in X)

def target(d,X,x):
    y=0
    for j in range(d):
        y|=(X[(1<<j)-1][x-1]&1) << ((j+d//2)%d)
    return y

def leaf(d,x,a):
    assert B(d,a,x)
    return x,move(d,bank(d),a,3)

def join(d,left,right):
    x,X=left
    y,Y=right
    assert target(d,X,x)==y
    z=target(d,Y,y)
    return x,move(d,star(d,Y,X),z,18)

def peel(d,x,X):
    h=column(X,x)
    m=min(h)
    assert m>0 and h.count(m)==1
    a=h.index(m)+1
    is_join=(m%2==0)
    assert not is_join or target(d,X,x)==a
    c=18 if is_join else 3
    return move(d,X,a,-c),a,c

def split(d,code):
    # Caller supplies only the attained register and the fixed rank.
    x,X=code
    X,_,c=peel(d,x,X)
    if c!=18:raise ValueError('a leaf has no children')
    need=1
    P=eye(len(X))
    while need:
        X,a,c=peel(d,x,X)
        P=rightMove(d,P,a,c)
        need+=1 if c==18 else -1
    y=target(d,X,x)
    return (x,X),(y,mm(P,bank(d)))

def trees(w):
    if len(w)==1:yield w[0]
    for i in range(1,len(w)):
        for l in trees(w[:i]):
            for r in trees(w[i:]):
                yield (l,r)

def make(d,x,t):
    if isinstance(t,int):return leaf(d,x,t)
    L=make(d,x,t[0])
    R=make(d,target(d,L[1],x),t[1])
    C=join(d,L,R)
    assert split(d,C)==(L,R)
    return C

def events(d,x,t):
    # Independent generator used only to test the implementation.
    if isinstance(t,int):
        assert B(d,x,t)
        return [(t,False)],x^t
    l,y=events(d,x,t[0])
    r,z=events(d,y,t[1])
    return l+r+[(z,True)],z

def polynomial(d,x,t):
    # X=P(t)K, stored low-degree first.
    X=[bank(d)]
    zero=tuple((0,)*len(X[0]) for _ in X[0])
    ev,_=events(d,x,t)
    for a,tag in ev:
        Y=X+[zero]*(3 if tag else 1)
        for j,U in enumerate(X):
            for offset,sign in ([(3,1),(2,-1)] if tag else [(1,1)]):
                H=Y[j+offset]
                Y[j+offset]=tuple(tuple(u+sign*bank(d)[i][a-1]*v for u,v in zip(row,U[a-1])) for i,row in enumerate(H))
        X=Y
    return X

def evaluate(F,t):
    return tuple(tuple(sum(x*t**k for k,x in enumerate(col)) for col in zip(*row)) for row in zip(*F))

def audit():
    for d,n in [(2,6),(4,3)]:
        k=bank(d)
        G,L,r=section(d)
        print('rank',d,'bank dimension',len(k),'matrix rank',r,'section denominator',L)
        sizes=[]
        for m in range(1,n+1):
            found=set()
            for w in paths(d,1,m):
                raw=k
                for a in w: raw=move(d,raw,a,1)
                for t in trees(w):
                    x,X=make(d,1,t)
                    assert target(d,X,x)==act(d,x,w)
                    assert X not in found
                    found.add(X)
                    if m<= (4 if d==2 else 2):
                        F=polynomial(d,x,t)
                        assert evaluate(F,3)==X and evaluate(F,1)==raw
                        assert column(F[1],x)==inc(d,x,w)
                        assert sum(row[i] for i,row in enumerate(F[1]))==m*(13*(1<<(d-1))-8)
            assert len(found)==(1<<((d-1)*m))*comb(2*m-2,m-1)//m
            sizes.append(len(found))
        print('all hit trees from 1, joins inverted at every node',sizes)
    for t in [((1,1),1),(1,(1,1))]:
        x,X=make(2,2,t)
        print(t,'h',column(X,x),'children',[column(C,u) for u,C in split(2,(x,X))])
    for d,x,w in [(4,1,(4,6)),(4,1,(6,4))]:
        x,X=make(d,x,tuple(w))
        print('rank 4',w,'endpoint',target(d,X,x),'h',column(X,x))
    assert effect(4,(4,6))==effect(4,(6,4))

if __name__=='__main__':audit()
