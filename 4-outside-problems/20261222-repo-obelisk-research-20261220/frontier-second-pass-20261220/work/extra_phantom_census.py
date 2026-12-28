from collections import defaultdict
from itertools import combinations

def basis(rows):
    pivots = {}
    for row in rows:
        while row:
            p = row.bit_length()
            if p not in pivots:
                pivots[p] = row
                break
            row ^= pivots[p]
    keys = sorted(pivots)
    for p in keys:
        for q in keys:
            if q > p and (pivots[q] >> (p-1)) & 1:
                pivots[q] ^= pivots[p]
    return tuple(pivots[key] for key in keys)

def span(rows):
    vals=[0]
    for row in rows:
        vals += [x^row for x in vals]
    return vals

def dot(a,b):
    return (a&b).bit_count()%2

def permute(word, pi):
    return sum(((word>>i)&1)<<j for i,j in enumerate(pi))

def allsubspaces(space):
    seen={()}
    for word in space:
        seen.update({basis(B+(word,)) for B in seen})
    return sorted(seen)

def census(n):
    cycle=[(i+1)%7 if i<7 else (i+1-7)%7+7 if i<14 else i for i in range(n)]
    shift=lambda x:permute(x,cycle)
    full=range(1<<n)
    fixed=[x for x in full if shift(x)==x]
    a,b=[],[]
    for x in full:
        y1=shift(x)
        y2=shift(y1)
        y3=shift(y2)
        if x^y1^y3 == 0: a.append(x)
        if x^y2^y3 == 0: b.append(x)
    def invariant_lines(W):
        return {(),basis(W)} | {basis((x,shift(x),shift(shift(x)))) for x in W if x}
    components=[allsubspaces(fixed), invariant_lines(a), invariant_lines(b)]
    by_rank=defaultdict(list)
    for f in components[0]:
        for a in components[1]:
            for b in components[2]:
                by_rank[(len(f)+len(a)+len(b),len(a)+len(b))].append(basis(f+a+b))
    print(n,'spaces',sum(len(t) for t in by_rank.values()))
    accepted=[]
    pairs=0
    low=[sum(1<<i for i in entry) for w in (1,2,3) for entry in combinations(range(n),w)]
    spans={s:set(span(s)) for ls in by_rank.values() for s in ls}
    for (rx,mx), xs in sorted(by_rank.items()):
        for X in xs:
            for Z in by_rank.get((n-3-rx,9-mx),[]):
                if any(dot(x,z) for x in X for z in Z): continue
                pairs+=1
                if any(p not in spans[X] and not any(dot(p,z) for z in Z) for p in low): continue
                if any(p not in spans[Z] and not any(dot(p,x) for x in X) for p in low): continue
                accepted.append((X,Z))
    assert len(accepted)==len(set(accepted))
    if n == 15:
        known = [
            ([16511,8343,4316,2233,1227,754,430], [16511,8910,5097,2874,1437]),
            ([16511,8325,4295,2278,1206,670,394], [16511,8871,5108,2845,1486]),
        ]
        known={i:(basis(x),basis(z)) for i,(x,z) in enumerate(known)}
        assert set(known.values()) <= set(accepted)
    else:
        known={}
    rem=set(accepted)
    perms=[]
    for mode in ('shift1','shift2','mult','swap'):
        perm=list(range(n))
        for i in range(14):
            t,j=divmod(i,7)
            if mode=='shift1' and t==0 or mode=='shift2' and t==1: j=(j+1)%7
            if mode=='mult': j=3*j%7
            if mode=='swap': t=1-t
            perm[i]=7*t+j
        perms.append(perm)
    orbits=[]
    while rem:
        todo=[rem.pop()]
        members=set(todo)
        size=0
        while todo:
            x,z=todo.pop()
            size+=1
            endpoints=[(z,x)]+[(basis(permute(i,p) for i in x),basis(permute(i,p) for i in z)) for p in perms]
            for elem in endpoints:
                if elem in rem:
                    rem.remove(elem)
                    todo.append(elem)
                    members.add(elem)
        orbits.append(size)
        witnesses=[i for i,v in known.items() if v in members]
        if n == 15:
            assert len(witnesses)==1
            print("Orbit and input witness:",size,witnesses[0])
    print(n,'eligible ordered pairs',pairs,'distance four survivors',len(accepted),'orbit sizes',sorted(orbits))
    return pairs, len(accepted), sorted(orbits)

assert census(14)==(1980,0,[])
assert census(15)==(6336,224,[56,168])
