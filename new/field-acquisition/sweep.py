"""Online optimum for a specified reuse projection. Coordinates are binary."""
from interleave import rank, col, dot, unit_solve, basis_ker, eye, plus, outer, row
from grid import inverse

def observed(rows,columns):
    return rank([col(rows,v) for v in columns])

def step(n,p,q,B,P):
    """Only current/next labels, B (includes b) and current inverse columns."""
    d=p^q
    assert p and q and d and not any(dot(p,x) for x in P)
    # Affine legal right directions. A single affine basis suffices.
    base=unit_solve([p,d],1)
    def evaluate(w):
        return [x^(w if dot(d,x) else 0) for x in P]
    moves=[base]+[base^z for z in basis_ker([p,d],n)]
    return max(((w,evaluate(w)) for w in moves),key=lambda a:observed(B,a[1]))

def play(n,labels,B,P):
    b=labels[0]
    assert labels[-1]==b==B[0] and rank(B)==len(B)
    F=eye(n)
    # Relative to an identity start, P is the fixed output list.
    E=P[:]
    for p,q in zip(labels,labels[1:]):
        w,P=step(n,p,q,B,P)
        v=col(F,w)
        d=p^q
        assert dot(b,v)==1 and dot(d,w)==0
        F=plus(F,outer(v,d,n))
        assert row(b,F)==q and [col(F,x) for x in P]==E
    bound=min(len(B)-1,observed(B+list(labels),E))
    assert observed(B,P)==bound and rank(F)==n
    return bound

def check():
    from itertools import product
    from random import Random
    from functools import lru_cache
    import json
    @lru_cache(None)
    def brute(labels,B,P):
        if len(labels)==1:return observed(B,P)
        p,q=labels[:2]
        return max(brute(labels[1:],B,tuple(x^(w if dot(p^q,x) else 0) for x in P))
                   for w in range(8) if dot(p,w) and dot(q,w))
    count=0
    for width in (0,1,2):
        for D in product(range(1,8),repeat=width):
            if rank([1,*D])!=width+1:continue
            for mid in product(range(1,8),repeat=2):
                labels=(1,*mid,1)
                if any(p==q for p,q in zip(labels,labels[1:])):continue
                for P in ((),(2,),(4,),(6,),(2,4)):
                    assert brute(labels,(1,*D),P)==play(3,labels,[1,*D],list(P))
                    count+=1
    # If the target is chosen last, any final nonzero inverse vector in
    # ker b has an annihilator independent of b, although any fixed one
    # can be hit on a sweep spanning all rows.
    labels=(1,2,4,1)
    assert all(brute(labels,(1,d),(2,))==1 for d in range(2,8))
    assert all(any(not dot(d,x) for d in range(2,8)) for x in (2,4,6))
    rand=Random(5201)
    for trial in range(300):
        n=rand.randrange(3,20)
        labels=[1]
        for j in range(rand.randrange(1,17)):
            q=rand.randrange(1,1<<n)
            if q!=labels[-1]:labels.append(q)
        if labels[-1]!=1:labels.append(1)
        P=[rand.randrange(1<<(n-1))<<1 for j in range(rand.randrange(n+1))]
        B=list(eye(n))[:rand.randrange(1,n+1)]
        play(n,labels,B,P)
    print(json.dumps(dict(exhaustive=count,seeded=300,early=1,late=0)))
if __name__=='__main__':check()
