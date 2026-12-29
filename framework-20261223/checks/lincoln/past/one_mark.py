# Written by the framework session, Dec 29. One mark and one held thing, with a steering that may remember everything,
# make every allowed thing made of x and y. The list keeps every thing made (copies too). Each act is between the held
# thing and the thing at the mark, and only if the two are other; the result is put at the end and becomes the held thing.
# A thing w = [a, b] is made by first making a into the held place (the same way), then acting with b found by the mark.
import itertools, sys
X, Y = ('x',), ('y',)
def mean(t): return (1,0) if t==X else (0,1) if t==Y else tuple((p+q)%2 for p,q in zip(mean(t[0]),mean(t[1])))
def other(u,v): a,b=mean(u),mean(v); return (a[0]*b[1]+a[1]*b[0])%2==1
def allowed_up_to(n):            # all allowed things made of x and y with at most n start items, by size
    by={1:[X,Y]}
    for s in range(2,n+1):
        by[s]=[(u,v) for i in range(1,s) for u in by[i] for v in by[s-i] if other(u,v)]
    return [t for s in range(1,n+1) for t in by[s]]
def run(n):
    L=[X,Y]; acts=0
    def remake(w):                # returns after w is the held thing (and at the end of L if made)
        nonlocal acts
        if w in (X,Y): return w   # a start thing may be taken up at any time
        a,b=w
        held=remake(a)
        assert b in L, "the other maker must already be on the list"
        pos=L.index(b)            # the mark goes to b; the steering may remember where it is
        assert other(held,L[pos])
        new=(held,L[pos]); L.append(new); acts+=1
        return new
    targets=allowed_up_to(n)
    for t in targets:
        if t not in L: remake(t)
    assert all(t in L for t in targets)
    assert all(t in (X,Y) or other(t[0],t[1]) for t in L)
    return len(targets), acts
for n in range(1,9):
    k,a=run(n); print(f"up to {n} start items: {k} allowed things, all made, by {a} acts, each between the held thing and the thing at the mark"); sys.stdout.flush()
