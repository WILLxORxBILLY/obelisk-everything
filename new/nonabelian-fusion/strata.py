"""Root at the output label. Enumerate unordered stable trees, with exact label weights."""
from collections import Counter
from functools import cache
from itertools import product
from math import comb, factorial, prod

@cache
def trees(n):
    if n==1: return ((),)
    def children(m,start):
        if not m:
            yield ()
        for k in range(start[0],min(n-1,m)+1):
            for t in trees(k):
                if (k,t)>=start:
                    for rest in children(m-k,(k,t)):
                        yield (t,)+rest
    return tuple(children(n,(1,())))

def aut(t):
    return prod(factorial(x) for x in Counter(t).values())*prod(map(aut,t))

def encode(t):
    # Entry i is [parent, number of original marks]. Edge j joins j+1 to its parent.
    nodes=[]
    def walk(t,p):
        i=len(nodes)
        nodes.append([p,t.count(())+int(i==0)])
        for a in t:
            if a: walk(a,i)
    walk(t,-1)
    return nodes

def piece(m):
    if m<3: return [int(m!=1)]
    return [comb(m-2-j,j) for j in range((m-2)//2+1)]

def multiply(f,g):
    P=[0]*(len(f)+len(g)-1)
    for i,x in enumerate(f):
        for j,y in enumerate(g): P[i+j]+=x*y
    return P

def series(nodes):
    J,H=Counter(),Counter()
    for S in product(range(2),repeat=len(nodes)-1):
        m=[v for _,v in nodes]
        for i,b in enumerate(S,1):
            m[i]+=1-b
            m[nodes[i][0]]+=1-b
        if 1 in m: continue
        P=[1]
        for k in m: P=multiply(P,piece(k))
        for j,x in enumerate(P,sum(S)):
            J[j]+=x
            H[j-m.count(0)]+=x
    return tuple(J[i] for i in range(max(J)+1)),tuple(H[i] for i in range(max(H)+1))

def census(n):
    count,depth,ex=Counter(),Counter(),{}
    for t in trees(n-1):
        w,r=divmod(factorial(n-1),aut(t))
        assert not r
        nodes=encode(t)
        J,H=series(nodes)
        assert list(H)==piece(n) and sum(J)==sum(H)
        assert (J==H)==all(x>0 for p,x in nodes)
        count[J]+=w
        depth[len(nodes)-1]+=w
        if J not in ex or len(ex[J])>len(nodes): ex[J]=nodes
    assert depth[0]==1 and depth[1]==2**(n-1)-n-1
    assert depth[n-3]==prod(range(1,2*n-4,2))
    return count,depth,ex

if __name__=='__main__':
    for n in range(4,10):
        C,D,E=census(n)
        print(n,'labels. Rooted shapes',len(trees(n-1)),'named trees by codimension',sorted(D.items()))
    for j,w in sorted(C.items()): print('Jet ranks',j,'named trees',w,'example',E[j])
