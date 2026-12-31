from itertools import permutations
def inv(p):return tuple(p.index(i)for i in range(len(p)))
def comp(p,q):return tuple(p[i]for i in q)
def conj(p,r):return comp(inv(r),comp(p,r))
def patterns(n):
 P=list(permutations(range(n)))
 used=set()
 for p in P:
    if any(p[i]==i for i in range(n)):continue
    for q in P:
        if (p,q)in used or any(q[i] in (i,p[i])for i in range(n)):continue
        for r in P:
            a,b=conj(p,r),conj(q,r)
            used.update([(a,b),(b,a),(inv(a),inv(b)),(inv(b),inv(a))])
        yield p,q
