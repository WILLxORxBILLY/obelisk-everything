"""Independent finite checks. Bit t in a packed row is the reading against probe t."""
from collections import Counter
from itertools import combinations
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError("Run without Python optimization flags.")
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / 'balance'))
from audit import twisted, weight


def at(w, i):
    return w >> i & 1


def table(fn, n):
    rows = [sum(fn(a, b) << b for b in range(n)) for a in range(n)]
    assert rows[0] == 0
    for a in range(n):
        assert not at(rows[a], a)
        for b in range(a):
            assert at(rows[a], b) == at(rows[b], a)
            assert 2 * weight(rows[a] ^ rows[b]) == n
    return rows


def sign(bit):
    return 1-2*bit


def inspect():
    I = range(64)
    R = table(lambda a,b: twisted(divmod(a,8), divmod(b,8)), 64)
    T = R[4] ^ R[39]
    plain = table(lambda i,j: (weight((i//8)&j) + weight((j//8)&i))%2, 64)
    assert at(plain[4],39) == at(R[4],39) == 1
    assert plain[4] ^ plain[39] == plain[35] and T not in R
    print("Twisted and untwisted tables, symmetric, silent and pair-balanced. Edge (4,39) in each.")
    print("Untwisted representative 35. Twisted representatives 0 in number.")
    axes = [R[8],R[16],R[32],R[4]^R[5],R[39]^R[5]^R[32],R[4]]
    p = [sum(at(w,t)<<j for j,w in enumerate(axes)) for t in I]
    assert sorted(p)==list(I)
    C=table(lambda i,t: at(plain[p[i]],p[t]),64)
    fixed=[i for i in I if R[i]==C[i]]
    assert fixed==[0,4,5,6,7,8,16,24,32,36,37,38,39,40,48,56]
    assert C[34]==C[4]^C[39]==T
    print("Relabeled control, representative 34. Complete rows identical",fixed)
    assert T == R[7] ^ R[36]
    assert all(at(T,j) for j in (7,36))
    assert not any(at(T,j) for j in (1,2,33,34))
    assert all((R[i] ^ R[32]) == R[i^32] for i in I)
    assert all(at(T,t) == (1-at(R[1],t) if at(R[32],t) else at(R[2],t)) for t in I)
    coefficients = {i: 64-2*weight(T^r) for i,r in enumerate(R) if weight(T^r)!=32}
    assert coefficients == {1:-32, 2:32, 33:32, 34:32}
    print("Signed expansion multiplied by 64",coefficients)
    quartet = list(coefficients)
    for k in range(1,5):
        for subset in combinations(quartet,k):
            possibilities = {(tuple(at(R[i],t) for i in subset), at(T,t)) for t in I}
            assert (len(possibilities) == len({p for p,_ in possibilities})) == (k>=3)
    print("Any three of the four signed rows determine the target, no two of those four do.")
    Q = (5,8,16,21)
    assert all(at(T,q) for q in Q)
    def pat(w):
        return ''.join(str(at(w,q)) for q in Q)
    print("Patterns at 5 8 16 21",sorted(Counter(map(pat,R)).items()))
    assert all(pat(w)!='1111' for w in R)
    assert [i for i in I if pat(C[i])=='1111']==[34,42,50,58]
    print("Control rows passing the same quartet",[i for i in I if pat(C[i])=='1111'])
    for j,q in enumerate(Q):
        candidates = [i for i in I if all(at(R[i],t) for t in Q if t!=q)]
        assert candidates[0] == (2,14,13,34)[j]
        print("Omit",q,"survivors",candidates)
    full=(1<<64)-1
    match=[R[i] if at(T,i) else full^R[i] for i in I]
    survivors=Counter(weight(match[i]&match[j]&match[k]) for i,j,k in combinations(I,3))
    assert min(survivors)>0 and sum(survivors.values())==41664
    print("All triples, surviving row count -> frequency",dict(sorted(survivors.items())))
    # Scan all probe quartets once. By symmetry, intersections are candidate masks.
    bad=[(1<<a)|(1<<b)|(1<<c)|(1<<d) for a,b,c,d in combinations(range(1,64),4)
         if not R[a]&R[b]&R[c]&R[d]]
    fact=Counter(R[i]^R[j] for i,j in combinations(I,2))
    per_target={f:[w for w in bad if f&w==w] for f in fact if f not in R}
    counts=Counter()
    for a,b in combinations(I,2):
        f=R[a]^R[b]
        if f in R:
            continue
        count=sum(not (w&((1<<a)|(1<<b))) for w in per_target[f])
        counts[at(R[a],b),fact[f],count]+=1
        assert count>0 and fact[f]>=2
        if (a,b)==(4,39):
            print("External XOR pairs",fact[f]-1,"external positive refutations of size 4",count)
    assert counts == {(0,2,320):480,(1,2,272):480,(0,16,320):240,(1,16,224):240}
    print("All 2016 pairs. Failures",sum(counts.values()),"distinct missing profiles",len(per_target))
    print("(edge, factorizations, external positive refutations) -> cases",sorted(counts.items()))


def family(m):
    n=1<<m
    V=range(n)
    s=3
    def q(v):
        return (v&1)*((v>>2)&1)
    def dot(v,b):
        return weight(v&b)%2
    def D(u,v,a,b):
        return dot(u,b)^dot(a,v)^((v==s)*q(b))^(q(v)*(b==s))
    def F(a,b):
        return dot(2,b)^dot(a,s)
    probes=[(0,3),(1,4),(0,7),(2,0)]+[(1^(1<<j),0) for j in range(3,m)]
    assert len(set(probes))==m+1 and all(F(*p) and p not in [(2,1),(0,2)] for p in probes)
    assert D(2,1,0,2)==1
    for u in V:
        for v in V:
            assert F(u,v)==D(2,1,u,v)^D(0,2,u,v)
            assert not all(D(u,v,*p) for p in probes)
            assert 2*sign(F(u,v))==sum(c*sign(D(2^j,s,u,v)) for j,c in [(0,1),(1,1),(4,1),(5,-1)])
    if m<=4:
        R=table(lambda i,j: D(*divmod(i,n),*divmod(j,n)),n*n)
        T=R[2*n+1]^R[2]
        assert sum(2*weight(T^r)!=n*n for r in R)==4
        # Verify every three-test restriction at m=3, all four-test restrictions at m=4.
        mask=(1<<(n*n))-1
        cols=[w if at(T,i) else w^mask for i,w in enumerate(R)]
        if m==3:
            assert all(a&b&c for a,b,c in combinations(cols,3))
        else:
            # Every 4-test intersection is a meet of two 2-test intersections.
            meets=set(a&b for a,b in combinations(cols,2))
            assert all(a&b for a,b in combinations(meets,2))
            assert all(meets)
    print("m =",m,"rows",n*n,"four signed terms, refutation length",len(probes),
          "all shorter restrictions checked" if m<=4 else "upper certificate checked")


if __name__ == '__main__':
    inspect()
    for m in range(3,9):
        family(m)
