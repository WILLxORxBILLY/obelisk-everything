"""Finite controls for the fixed-name theorem. Algebraic operator order."""
from collections import Counter,deque
from itertools import permutations,product,combinations
from control import B

def T(d,a,b):
    return b^a if B(d,a,b) else b

def mul(x,y):
    return tuple(x[j] for j in y)

def inv(x):
    return tuple(x.index(j) for j in range(len(x)))

def perm_lifts(k):
    for l in product(list(permutations(range(k))),repeat=3):
        yield tuple((T(2,1,i+1)-1)*k+s for i in range(3) for s in l[i])

def plane(k):
    # Two generators determine the third by conjugation.
    A=list(perm_lifts(k))
    p=tuple((x^3 if x<3 else x) for x in range(1,4))
    swap=tuple((x-1)*k+s for x in p for s in range(k))
    C=[mul(swap,mul(x,swap)) for x in A]
    orders=Counter()
    for a in A:
        ia=inv(a)
        for b in C:
            c=mul(a,mul(b,ia))
            u=[None,a,b,c]
            if not all(mul(u[i],u[j])==mul(u[T(2,i,j)],u[i]) for i,j in product(range(1,4),repeat=2)): continue
            z=mul(a,a)
            assert z==mul(b,b)==mul(c,c)
            y=z[0]
            n=1
            while y!=0:
                y=z[y]
                n+=1
            orders[n]+=1
    print('plane fibre',k,'candidate pairs',len(A)**2,'fixed-name lifts by square period at (1,0)',sorted(orders.items()))

def close(d):
    bank=range(1,1<<d)
    U={a:tuple(T(d,a,b) for b in range(1<<d)) for a in bank}
    e=tuple(range(1<<d))
    todo=deque([e])
    seen={e:0}
    while todo:
        q=todo.popleft()
        for a in bank:
            v=mul(U[a],q)
            if v not in seen:
                seen[v]=seen[q]+1
                todo.append(v)
            assert seen[v]%2!=seen[q]%2
    print('rank',d,'generated group sizes by shortest length',sorted(Counter(seen.values()).items()))
    assert len(seen)=={2:6,4:720}[d]
    return U

def audit():
    for k in (1,2,3): plane(k)
    for d in (2,4):
        U=close(d)
        for a,b in product(U,repeat=2):
            assert mul(U[a],U[b])==mul(U[T(d,a,b)],U[a])
        # The transfer argument needs only some distinct-letter remainder.
        def evaluate(w):
            p=tuple(range(1<<d))
            for a in reversed(w): p=mul(U[a],p)
            return p
        def reduce(w):
            for i,a in enumerate(w):
                if a in w[i+1:]:
                    j=w.index(a,i+1)
                    rest=w[:i]+tuple(T(d,a,b) for b in w[i+1:j])+w[j+1:]
                    k,r=reduce(rest)
                    return k+1,r
            return 0,w
        m=0
        for n in range(1,1+(9 if d==2 else 4)):
            for w in product(U,repeat=n):
                k,r=reduce(w)
                assert len(set(r))==len(r) and len(r)+2*k==n
                assert evaluate(w)==evaluate(r)
                m+=1
        print('rank',d,'all total words through',n,'checked',m)
        assert {sum(B(d,i,a) for i in U) for a in U}=={1<<(d-1)}
if __name__=='__main__':audit()
