"""Exact selector for a retained vector and a linear context. No numerical tolerances."""
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache

def reduce_basis(rows):
    r={}
    for x in rows:
        y=list(map(F,x))
        for j,v in sorted(r.items()):
            if y[j]:
                a=y[j];y=[u-a*b for u,b in zip(y,v)]
        if not any(y):continue
        j=next(i for i,t in enumerate(y) if t)
        y=tuple(t/y[j] for t in y)
        for i,v in list(r.items()):
            if v[j]:r[i]=tuple(t-v[j]*z for t,z in zip(v,y))
        r[j]=y
    return tuple(r[i] for i in sorted(r))

def pull(row,M):
    return tuple(sum(a*b for a,b in zip(row,col)) for col in zip(*M))

def future(rows,actions):
    B=reduce_basis(rows)
    while True:
        D=reduce_basis([*B,*(pull(v,M) for v in B for M in actions)])
        if D==B:return B
        B=D

def wedge(u,i,j):
    return tuple(u[i]*(t==j)-u[j]*(t==i) for t in range(len(u)))

def best(target,menu,initial=()):
    """(name, rational cost, tuple of rows) for each offer. Shared fixed state."""
    T=reduce_basis(target)
    @lru_cache(None)
    def f(B):
        if reduce_basis(B+T)==B:return (0,())
        ans=[]
        for name,c,rows in menu:
            assert c>=0
            C=reduce_basis(B+tuple(rows))
            if B!=C:
                z=f(C)
                if z is not None:ans.append((c+z[0],(name,)+z[1]))
        return min(ans,default=None)
    return f(reduce_basis(initial))

def tree(u,cost):
    """Minimum-price wedge-complete panel, with zero coordinates included."""
    A=[i for i,x in enumerate(u) if x]
    if not A:return (0,[])
    p=list(range(len(u)));out=[];total=0
    def root(i):
        while p[i]!=i:i=p[i]
        return i
    for w,i,j in sorted((cost[i,j],i,j) for i,j in combinations(A,2) if (i,j) in cost):
        x,y=root(i),root(j)
        if x!=y:p[x]=y;out.append((i,j));total+=w
    if len(out)!=len(A)-1:return None
    for j,x in enumerate(u):
        if x:continue
        opts=[(cost[e],e) for i in A if (e:=tuple(sorted((i,j)))) in cost]
        if not opts:return None
        w,e=min(opts);total+=w;out.append(e)
    return total,out

def schedule(d=6):
    u=(1,)+(0,)*(d-1)
    M=tuple(tuple(int(j==(0 if i==0 else i%(d-1)+1)) for j in range(d)) for i in range(d))
    T=future([u,wedge(u,0,1)],[M])
    menu=[(f'{i}-{j}',1,[wedge(u,i,j)]) for i,j in combinations(range(d),2)]
    return best(T,menu,[u])

if __name__=='__main__':print(schedule())

def coordinates(t,rows):
    """Solve c rows = t exactly. Free coefficients are set to zero."""
    if not rows:
        if any(t):raise ValueError('not spanned')
        return ()
    aug=reduce_basis([(*col,x) for col,x in zip(zip(*rows),t)])
    out=[F(0)]*len(rows)
    for row in aug:
        i=next(i for i,x in enumerate(row) if x)
        if i==len(rows):raise ValueError('not spanned')
        out[i]=row[-1]
    assert pull(out,rows)==tuple(t)
    return tuple(out)

def certify(target,actions,menu,initial=()):
    """Return either a separating context or a minimum-price implementation."""
    target=tuple(target);actions=tuple(actions)
    if len({label for label,c,b in menu})!=len(menu):raise ValueError('duplicate offer')
    R=future(target,actions)
    plan=best(R,menu,initial)
    if plan is None:
        allrows=reduce_basis([*initial,*(r for name,c,rs in menu for r in rs)])
        piv=[next(i for i,x in enumerate(r) if x) for r in allrows]
        for j in range(len(R[0])):
            if j in piv:continue
            z=[F(int(i==j)) for i in range(len(R[0]))]
            for i,r in zip(piv,allrows):z[i]=-r[j]
            if any(sum(x*y for x,y in zip(z,r)) for r in R):
                assert all(sum(x*y for x,y in zip(z,r))==0 for r in allrows)
                return dict(separating_context=z)
        raise AssertionError('missing separator')
    cost,names=plan
    offers={name:rs for name,c,rs in menu}
    P=[*initial,*(row for name in names for row in offers[name])]
    return dict(cost=cost,names=names,measure=P,state=R,
                decoder=[coordinates(row,P) for row in R],
                output=[coordinates(t,R) for t in target],
                update=[[coordinates(pull(row,M),R) for row in R] for M in actions])
