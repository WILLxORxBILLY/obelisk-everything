"""Check what positive products imply about the number of earlier acts."""
from collections import Counter
from itertools import combinations


def generate(universe, roots, banned=frozenset()):
    seen = set(roots)
    witness = []
    while True:
        for x,y in combinations(sorted(seen),2):
            if not ((x&y).bit_count()%2): continue
            if (x,y) in banned: continue
            if x^y in universe and x^y not in seen:
                witness.append((x,y,x^y))
                seen.add(x^y)
                break
        else:
            return seen,witness


def active(n):
    return {x for x in range(1,1<<(n+1)) if x.bit_count()%2==0}


def size(n):
    V = active(n)
    roots = {1+(1<<i) for i in range(1,n+1)}
    if n>=4: roots.add(15)
    S,w = generate(V,roots)
    assert S==V and len(w)==len(V)-len(roots)
    # Every intermediate case is a new preparation from which its
    # suffix supplies exactly the remaining events.
    for j in range(len(w)+1):
        known = roots|{z for _,_,z in w[:j]}
        for x,y,z in w[j:]:
            assert x in known and y in known and z not in known
            known.add(z)
        assert known==V
    print(n,'dimensions, supplies',len(roots),'possible lengths 0 through',len(w))
    if n<=4:
        result = Counter()
        for k in range(len(roots)+1):
            for A in combinations(V,k):
                if generate(V,A)[0]==V: result[k]+=1
        assert set(result)=={len(roots)}
        print('minimum supplies by direct enumeration',dict(result))


def cuts():
    # Compare all generated histories with the closed-subset certificate
    # in all induced nonempty parts of a six-profile table.
    V = sorted(active(4))[:6]
    sets = [set(a) for k in range(len(V)+1) for a in combinations(V,k)]
    count = 0
    for S in sets:
        pairs = [(x,y) for x,y in combinations(sorted(S),2)
                 if (x&y).bit_count()%2 and x^y in S]
        for A in sets:
            if not A<S or generate(S,A)[0]!=S: continue
            options = []
            def search(U,path):
                if U==S:
                    options.append(path)
                    return
                for x,y in pairs:
                    if x in U and y in U and x^y not in U:
                        search(U|{x^y},path|{(x,y)})
            search(A,set())
            assert options
            for j in range(len(pairs)+1):
                for g in combinations(pairs,j):
                    F=set(g)
                    must = all(F & h for h in options)
                    cert = any(A<=U<S and all((x,y) in F or x not in U or y not in U or x^y in U
                                             for x,y in pairs) for U in sets)
                    assert must==cert==(generate(S,A,F)[0]!=S)
                    count+=1
    print('closed-subset vs full history tests',count)


if __name__=='__main__':
    for n in [2,4,6,8]: size(n)
    cuts()
