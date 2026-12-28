"""Group actions and all transport supports for the 60 free bits of paths.py."""
from collections import Counter
from importlib.util import module_from_spec, spec_from_file_location
from itertools import combinations, permutations, product
from pathlib import Path

spec = spec_from_file_location("paths", Path(__file__).with_name("paths.py"))
p = module_from_spec(spec)
spec.loader.exec_module(p)
V,E,C,A = p.V,p.E,p.C,p.A


def partitions(w=(0,)):
    """First occurrence of each new block has the next unused index."""
    if len(w)==6:
        yield w
    else:
        for n in range(max(w)+2):
            yield from partitions(w+(n,))


def blocks(w):
    return frozenset(p.edge(i,j) for i,j in combinations(V,2) if w[i]==w[j])


def census():
    # With an actor carried, its turn is a bijective automorphism.
    # Conjugation carries a second successful actor to another successful actor.
    # Thus the exact set of successful edges is a union of complete components.
    exact = {}
    counts = Counter()
    for w in sorted(partitions(),key=max):
        z = blocks(w)
        rows = p.turns(z)
        d,f = p.dim(rows),p.dim(rows+p.paths)
        assert f==10+max(w)  # one colour per connected component up to complement
        n = 2**d-sum(a for sup,(a,b) in exact.items() if z<sup)
        m = 2**f-sum(b for sup,(a,b) in exact.items() if z<sup)
        assert n>=m>=0 and n%1024==m%1024==0 and z not in exact
        exact[z] = n,m
        shape = tuple(sorted(Counter(w).values(),reverse=True))
        counts[shape,len(z),d,n//1024,m//1024] += 1
    assert len(exact)==203 and len(counts)==11
    assert tuple(map(sum,zip(*exact.values())))==(1<<60,1<<15)
    assert max(len(z) for z,(n,m) in exact.items() if n>m)==7
    print("sizes | partitions | edges | dimension containing | exact classes | of these realizable")
    for (shape,k,d,n,m),count in counts.items():
        print("+".join(map(str,shape)),count,k,d,n,m,sep=" | ")
    print("Exact totals over all supports: 2^60 tables, 2^15 realizable.")


def lift(f):
    # A site permutation may independently reverse each edge's readings.
    # The difference must equal s_ab+s_bc+s_ac on every ordered triangle.
    # Adding a cut removes all s_0i. The remaining s_ij are then determined.
    action = {p.edge(i,j):p.edge(f[i],f[j]) for i,j in combinations(V,2)}
    D = {(a,b):C[a,b]^C[action[a],action[b]] for a,b in p.pairs}
    s = {p.edge(i,j):0 if i==0 else D[p.edge(0,i),p.edge(0,j)]
         for i,j in combinations(V,2)}
    return [D[a,b]^s[a]^s[b]^s[a^b] for a,b in p.pairs]


def actions():
    lifts = {f:lift(f) for f in permutations(V)}
    bank = [f for f in lifts if set(f[:3]) in ({0,1,2},{3,4,5})]
    assert len(bank)==72
    full_rows = [r for rows in lifts.values() for r in rows]
    bank_rows = [r for f in bank for r in lifts[f]]
    assert p.dim(full_rows)==10 and p.dim(bank_rows)==12
    print("Dimensions with lifts of all 720 site permutations and all 72 bank permutations: 10, 12.")
    flip_inside = sum(C[a,b] for a,b in p.pairs if a in A and b in A)
    G = p.gauge()
    seen = set()
    for cross,inside in product((0,1),repeat=2):
        x = p.four(cross,cross) ^ (flip_inside if inside else 0)
        assert p.ok(x,p.order+bank_rows)
        assert p.ok(x,p.paths)==(not inside)
        actors = [z for z in E if p.ok(x,p.carry[z])]
        assert actors==([] if inside else list(A if cross else E))
        orbit = {x^g for g in G}
        assert not seen & orbit
        seen |= orbit
        print(f"bank cross={cross} inside={inside}: {len(actors)} carriers,",
              sum(p.bit(x,r) for r in p.paths),"failed paths")
    assert len(seen)==1<<12
    for a,b in product((0,1),repeat=2):
        x = p.four(a,b)
        n = sum(p.ok(x,rows) for rows in lifts.values())
        assert n==(720 if a==b==0 else 72 if a==b else 36)
        print(f"six turns {a}{b}: {n} site permutations lift, {32*n} signed lifts")
    print("PASS")


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("assertions required")
    census()
    actions()
