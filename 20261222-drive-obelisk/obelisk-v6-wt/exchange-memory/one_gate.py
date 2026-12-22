"""Exact one-gate label counts on rational partner states. Standard library only.

None is the infinite port. All finite slopes are fractions. Wires 0..3 are
u, Ju, u^-1, Ju^-1. Slots 4 and 5 select constants. Empty/one-slot programs
are avoided by representing constants and projections as one-slot tuples.
"""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations, product
from math import isqrt


def vec(z):
    return (0, 1) if z is None else (Q(1), Q(z))


def slope(p):
    a,b = p
    if a:
        return Q(b,a)
    assert b
    return None


def wedge(x,y):
    return x[0]*y[1] - x[1]*y[0]


def harmonic(a,b,x):
    # In the anchor basis, negate the second coordinate.
    da, db = wedge(x,b), wedge(a,x)
    return (da*a[0]-db*b[0], da*a[1]-db*b[1])


def exchange(a,b,x):
    return x if a == b else slope(harmonic(vec(a),vec(b),vec(x)))


def state(x):
    a,b = vec(x)
    return (slope((a,b)),slope((-b,a)),slope((a,-b)),slope((b,a)))


def step(old):
    a,b,c,d = old
    return (exchange(c,d,a),exchange(c,d,b),exchange(a,b,c),exchange(a,b,d))


def records(starts,n):
    if n < 0 or not starts or len(starts)!=len(set(starts)):
        raise ValueError("Need a nonempty list of distinct starts and nonnegative rounds")
    answer = []
    for x in starts:
        r = state(x)
        for _ in range(n):
            r = step(r)
        answer.append(r)
    return answer


def other(used):
    for i in range(len(used)+1):
        if i not in used:
            return Q(i)
    raise AssertionError


def roots(a,b,c):
    # Rational finite roots of a + bt + ct^2. Ignore identity polynomials.
    if c:
        disc = b*b-4*a*c
        if disc >= 0:
            r = Q(isqrt(disc.numerator),isqrt(disc.denominator))
            if r*r == disc:
                yield Q(-b+r,2*c)
                yield Q(-b-r,2*c)
    elif b:
        yield Q(-a,b)


def conditions(data,shape,infinity=False):
    """Coefficients A,B,C,D in A+B*s+C*t+D*s*t, s,t unknown constants."""
    result=set()
    for row,y in data:
        y=vec(y)
        def eval_pair(s,t):
            vals = row + (None if infinity else s,t)
            a,b,x = (vec(vals[i]) for i in shape)
            # skip test, success on skip, success off skip
            return wedge(a,b),wedge(x,y),wedge(harmonic(a,b,x),y)
        for a,u,v,w in zip(eval_pair(0,0),eval_pair(1,0),eval_pair(0,1),eval_pair(1,1)):
            f=(a,u-a,v-a,w-u-v+a)
            if any(f):
                result.add(f)
    return sorted(result)


def samples(polys):
    svals=set()
    for a,b,c,d in polys:
        if b:
            svals.add(Q(-a,b))
        if d:
            svals.add(Q(-c,d))
    for (a,b,c,d),(e,f,g,h) in combinations(polys,2):
        svals.update(roots(a*g-c*e, a*h+b*g-c*f-d*e, b*h-d*f))
    svals.add(other(svals))
    for s in sorted(svals,key=lambda u:(u is None,u)):
        i,j=vec(s)
        tvals={None}
        for a,b,c,d in polys:
            den=c*i+d*j
            if den:
                tvals.add(Q(-a*i-b*j,den))
        tvals.add(other(tvals))
        for t in sorted(tvals,key=lambda u:(u is None,u)):
            yield s,t


def run(code,row):
    shape,s,t=code
    vals = row+(s,t)
    if len(shape)==1:
        return vals[shape[0]]
    return exchange(*(vals[i] for i in shape))


def shapes():
    # Use each parameter in only one slot. Equal values are allowed.
    for a,b,c in product(range(4),repeat=3):
        if a<=b:
            yield (a,b,c)
    for a,b in product(range(4),repeat=2):
        yield (4,a,b)
        if a<=b:
            yield (a,b,4)
    for a in range(4):
        yield (4,5,a)
        yield (4,a,5)


def covers(starts,n,budget=1):
    if budget not in [0,1]:
        raise ValueError("The exact solver handles budgets 0 and 1.")
    data=list(zip(records(starts,n),starts))
    banks={1<<i:((4,),x,None) for i,x in enumerate(starts)}
    def add(code):
        mask=sum(1<<i for i,(row,y) in enumerate(data) if run(code,row)==y)
        if mask:
            banks.setdefault(mask,code)
    for i in range(4):
        add(((i,),None,None))
    if budget:
        for shape in shapes():
            if 4 not in shape:
                add((shape,None,None))
                continue
            # Separate s=infinity, since some predicates omit s.
            # t=infinity is always tested with the original rules.
            for _,t in samples(conditions(data,shape,True)):
                add((shape,None,t))
            polys=conditions(data,shape)
            for s,t in samples(polys):
                add((shape,s,t))
    return banks


def minimum(banks,N):
    full=(1<<N)-1
    @lru_cache(None)
    def solve(rem):
        if not rem:
            return ()
        bit=rem & -rem
        return min(((m,)+solve(rem & ~m) for m in banks if m & bit),key=len)
    return solve(full)

