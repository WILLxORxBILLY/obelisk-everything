"""All small F18 runs and adaptive decision trees with nonlinear side records."""
from functools import lru_cache
from itertools import combinations
from fractions import Fraction
import sys

if not __debug__:
    raise RuntimeError("Enable assertions.")
print('Python',sys.version.split()[0])

def subspaces(n):
    found={frozenset({0})}
    for x in range(1,1<<n):
        found.update([s|{y^x for y in s} for s in found])
    return sorted(tuple(sorted(s)) for s in found)

@lru_cache(None)
def partitions(s):
    if not s:return [()]
    p=[]
    for f in partitions(s[1:]):
        p.append(((s[0],),)+f)
        for i,g in enumerate(f):
            p.append(f[:i]+((s[0],)+g,)+f[i+1:])
    return p

def run(n,graph):
    basis=tuple(1<<i for i in range(n))
    pairs=list(combinations(basis,2))
    def b(x,y):
        return sum(bool(x&i and y&j)+bool(x&j and y&i)
                   for k,(i,j) in enumerate(pairs) if graph>>k&1)%2
    def turn(x,y):
        return y^(b(x,y)*x)
    @lru_cache(None)
    def moves(w):
        return [w[:i]+(turn(x,y),x)+w[i+2:] for i,(x,y) in enumerate(zip(w,w[1:]))]
    @lru_cache(None)
    def observe(w,t):
        # t denotes a combination of private duals. m is the actual
        # accumulated movement in the actor span.
        m=p=0
        for a in reversed(w):
            fire=(b(a,m)+(a&t).bit_count())%2
            p=2*p+fire
            m^=a*fire
        return p,m
    def groups(w,u):
        d={}
        for x in u:
            p,m=observe(w,x)
            assert m==observe(basis,x)[1]
            d.setdefault(p&sensor,[]).append(x)
        return tuple(map(tuple,d.values()))
    @lru_cache(None)
    def optimum(w,u,k):
        # Min worst cost, min total cost, max correct under cap k.
        if len(u)==1:return 0,0,1
        f=groups(w,u)
        if len(f)>1:
            z=[optimum(w,s,k) for s in f]
            return max(t[0] for t in z),sum(t[1] for t in z),sum(t[2] for t in z)
        if not k:return 10**6,10**6,1
        z=[optimum(a,u,k-1) for a in moves(w)]
        return 1+min(t[0] for t in z),len(u)+min(t[1] for t in z),max(t[2] for t in z)
    @lru_cache(None)
    def solve(u,side,k):
        vals=[]
        for p in partitions(u):
            if len(p)>side:continue
            z=[optimum(basis,s,k) for s in p]
            vals.append((max(t[0] for t in z),sum(t[1] for t in z),sum(t[2] for t in z)))
        return min(t[0] for t in vals),min(t[1] for t in vals),max(t[2] for t in vals)
    scenarios=counts=reordered=0
    for sensor in range(1,1<<n):
        solve.cache_clear()
        optimum.cache_clear()
        d=[min(abs(i-j) for j in range(n) if sensor>>j&1) for i in range(n)]
        cap=sum(d)
        for u in subspaces(n):
            patterns=[observe(basis,t)[0] for t in u]
            assert len(set(patterns))==len(u)
            costs=[]
            mask=0
            for i in sorted(range(n),key=lambda i:d[i]):
                mask|=1<<i
                size=len({v&mask for v in patterns})
                if size>1<<len(costs):costs.append(d[i])
            # Freely align independent firing rows. Read selected
            # coefficients before and after every adjacent movement.
            selected=0
            for i in range(n):
                trial=selected|(1<<i)
                if len({v&trial for v in patterns})>1<<selected.bit_count():
                    selected=trial
            wanted=sum(1<<i for i in sorted(range(n),key=lambda i:d[i])[:len(costs)])
            w=basis
            for i in range(n):
                desired=wanted>>i&1
                j=next(j for j in range(i,n) if (selected>>j&1)==desired)
                for l in reversed(range(i,j)):
                    old=w
                    w=moves(w)[l]
                    if not desired and b(old[l],old[l+1]):w=moves(w)[l]
                    selected^=3<<l
                    assert all((observe(w,t)[0]>>(l+1-desired)&1)==
                               (observe(old,t)[0]>>(l+desired)&1) for t in u)
            assert selected==wanted and len({observe(w,t)[0]&wanted for t in u})==len(u)
            reordered+=1
            plen=[sum(costs[:q]) for q in range(len(costs)+1)]
            f=groups(basis,u)
            for side in range(1,len(u)+1):
                q=len(costs)-(side.bit_length()-1)
                theta=Fraction(side,2**(side.bit_length()-1))-1
                avg=plen[q]-(theta*costs[q-1] if q else 0)
                # No optimal exact total needs more than floor(cap*|s|/2)
                # commands along any branch unresolved inside one visible
                # group s. Each such command charges at least two cases.
                z=[solve(s,side,max(cap,cap*len(s)//2)) for s in f]
                assert max(t[0] for t in z)==plen[q]
                assert sum(t[1] for t in z)==avg*len(u)
                scenarios+=1
                for k in range(cap+1):
                    qk=max(i for i,c in enumerate(plen) if c<=k)
                    val=sum(solve(s,side,k)[2] for s in f)
                    assert val==min(len(u),side*(2**qk))
                    counts+=1
    return scenarios,counts,reordered

for n in [1,2,3]:
    rows=[run(n,g) for g in range(1<<(n*(n-1)//2))]
    print(n,'positions,',len(rows),'graphs,',len(subspaces(n)),'input subspaces,',
          sum(a for a,b,c in rows),'exact cost pairs,',sum(b for a,b,c in rows),'budget checks,',sum(c for a,b,c in rows),'placements')

print('4 positions, triangle and isolated position, 67 subspaces')
print('Exact cost pairs, budget checks, placements',run(4,21))

# Direct enumeration of sensor placements
for n in range(1,13):
    for s in range(1,n+1):
        ground=[(i+s-1)//(2*s) for i in range(1,n+1)]
        profiles=[sorted(min(abs(i-j) for j in S) for i in range(n))
                  for S in combinations(range(n),s)]
        assert ground in profiles
        assert ground==list(map(min,zip(*profiles)))
print('Optimal distance profiles for all 1 to 12 positions and every sensor count')
