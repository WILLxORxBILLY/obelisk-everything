from collections import Counter
from itertools import combinations, permutations

N=6
MASK=(1<<N)-1
WORDS=range(1<<(2*N))

def sp(x,y):
    return (((x&MASK)&(y>>N))^((y&MASK)&(x>>N))).bit_count()%2

def wt(x):
    return ((x&MASK)|(x>>N)).bit_count()

def span(xs):
    words={0}
    for x in xs:
        words |= {v^x for v in words}
    return frozenset(words)

def independent_basis(words):
    ret=[]
    current=span(ret)
    for w in sorted(words):
        if w not in current:
            ret.append(w)
            current=span(ret)
    return tuple(ret)

def actions():
    def lift(p):
        return tuple(sum(((x>>i)&1)<<j for i,j in enumerate(p)) for x in range(1<<N))
    return lift((1,2,0,4,5,3)), [lift(p) for p in permutations(range(N))]

def move(x,m):
    return m[x&MASK] | (m[x>>N]<<N)

g,moves=actions()
fixed=[x for x in WORDS if move(x,g)==x]
moving=[x for x in WORDS if (x^move(x,g)^move(move(x,g),g))==0]
fixed_lagrange={span((x,y)) for x,y in combinations(fixed[1:],2) if sp(x,y)==0}
moving_planes={span((x,move(x,g))) for x in moving[1:] if sp(x,move(x,g))==0}
moving_lagrange=set()
for p1,p2 in combinations(moving_planes,2):
    if not any(sp(x,y) for x in p1 for y in p2):
        moving_lagrange.add(span(independent_basis(p1)+independent_basis(p2)))

all_flags={}
for fix in fixed_lagrange:
    for mov in moving_lagrange:
        A=frozenset(a^b for a in fix for b in mov)
        for small in moving_planes:
            if small <= mov:
                B=frozenset(a^b for a in fix for b in small)
                d=min(wt(v) for v in A-B)
                all_flags[(A,B)]=d
assert len(fixed_lagrange)==15 and len(moving_lagrange)==27 and len(all_flags)==2025
assert Counter(all_flags.values()) == {1:189,2:1008,3:540,4:288}
print('fixed Lagrangians, moving Lagrangians, flags:',15,27,2025,flush=True)

def label_maps(A,B):
    u=min(A-B)
    v=min(A-frozenset(x^y for x in (0,u) for y in B))
    L=[frozenset(p^x for x in B) for p in (0,u,v,u^v)]
    return (u,v),L,{x:i for i,group in enumerate(L) for x in group}

def invariant_complement(A,B, autos):
    (u,v),levels,label=label_maps(A,B)
    E=[x for x in WORDS if all(sp(x,b)==0 for b in B)]
    # Choose one representative per non-A coset, to eliminate duplicate graphs.
    coset_rep={x:min(x^b for b in B) for x in E}
    index=lambda x:coset_rep[x]
    C={index(x) for x in E if sp(u,x)==1 and sp(v,x)==0}
    D={index(x) for x in E if sp(u,x)==0 and sp(v,x)==1}
    pairs=[(x,y) for x in C for y in D if sp(x,y)==0]
    assert len(C)==len(D)==4 and len(pairs)==8
    for x,y in pairs:
        plane={0,x,y,index(x^y)}
        actions=set()
        for m in autos:
            if {index(move(z,m)) for z in plane}==plane:
                actions.add((label[move(u,m)],label[move(v,m)]))
        if len(actions)==6:
            return True
    return False

def letter(word,i):
    return ((word>>i)&1)|(((word>>(N+i))&1)<<1)

def lc_map(source,target):
    src=[[tuple(letter(w,i) for i in range(N)) for w in U] for U in source]
    dst=[[tuple(letter(w,i) for i in range(N)) for w in U] for U in target]
    def patterns(pair,index):
        return tuple(Counter(tuple(word[i] for i in index) for word in ws) for ws in pair)
    destination={}
    axis_options=[(0,)+p for p in permutations((1,2,3))]
    def search(unused_sources,unused_targets,s_index,t_index,maps):
        if not unused_sources:
            return tuple(zip(s_index,t_index,maps))
        # Every prefix of a successful map must preserve A and B projection multiplicities.
        i=unused_sources[0]
        source_counts=patterns(src,s_index+(i,))
        for j in unused_targets:
            tids=t_index+(j,)
            if tids not in destination:
                destination[tids]=patterns(dst,tids)
            target_counts=destination[tids]
            for axis in axis_options:
                mats=maps+(axis,)
                image_counts=tuple(Counter({tuple(a[x] for a,x in zip(mats,key)):count
                                            for key,count in record.items()}) for record in source_counts)
                if image_counts==target_counts:
                    found=search(unused_sources[1:],tuple(v for v in unused_targets if v!=j),
                                 s_index+(i,),tids,mats)
                    if found is not None:
                        return found
        return None
    # Distinct local coefficient spectra make a tightly constrained first choice.
    def score(i):
        return -sum(len(set(Counter(word[i] for word in words).values())) for words in src)
    order=tuple(sorted(range(N),key=score))
    return search(order,tuple(range(N)),(),(),())

representatives={}
invariant_profiles=[]
cyclic_only=Counter()
remaining={f for f,d in all_flags.items() if d>=3}
while remaining:
    A,B=remaining.pop()
    ba,bb=independent_basis(A),independent_basis(B)
    (_, _), levels, label=label_maps(A,B)
    autos=[]
    for m in moves:
        ya=tuple(move(x,m) for x in ba)
        yb=tuple(move(x,m) for x in bb)
        if all(y in A for y in ya) and all(y in B for y in yb):
            autos.append(m)
        else:
            remaining.discard((span(ya),span(yb)))
    u=min(levels[1])
    v=min(levels[2])
    induced={(label[move(u,m)],label[move(v,m)]) for m in autos}
    if len(induced)<6:
        cyclic_only[all_flags[A,B]] += 1
        continue
    assert invariant_complement(A,B,autos)
    mu=all_flags[A,B]
    minwords=[w for w in A-B if wt(w)==mu]
    profiles=set()
    for i in range(N):
        rows=[]
        for local in (1,2,3):
            rows.append(tuple(sum((((w>>i)&1)|(((w>>(N+i))&1)<<1))==local
                                  for w in minwords if label[w]==a) for a in (1,2,3)))
        profiles.add(tuple(sorted(rows)))
    key=(mu,len(minwords),len(profiles),sum(wt(x)==2 for x in B))
    invariant_profiles.append(key)
    reference=representatives.setdefault(key,(A,B))
    assert lc_map((A,B),reference) is not None
    occupied=[{i for i in range(N) if letter(w,i)} for w in minwords]
    connected={0}
    while True:
        grew=connected | set.union(set(),*(sites for sites in occupied if sites & connected))
        if grew==connected:
            break
        connected=grew
    assert len(connected)==N

profile_counts=Counter(invariant_profiles)
expected={(3,3,6,0):36, (3,6,3,0):21, (3,6,6,0):6,
          (4,12,3,3):12, (4,36,1,0):6, (4,36,3,0):21, (4,36,3,3):12}
assert profile_counts==expected
print('3-cycle classes failing to realize label transpositions:',dict(sorted(cyclic_only.items())))
print('full-label permutation classes with an invariant isotropic complement:',sum(profile_counts.values()))
print('constructively matched local-Clifford plus permutation classes:',len(representatives))
for key,number in sorted(profile_counts.items()):
    print(key,number)
