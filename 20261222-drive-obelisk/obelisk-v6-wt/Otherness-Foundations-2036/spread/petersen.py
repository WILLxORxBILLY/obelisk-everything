"""Exhaust the four-bit incidence cases and verify linear maps to the Petersen menus."""
import json
from itertools import combinations, permutations
from collections import Counter, defaultdict
from pathlib import Path
if not __debug__:
    raise RuntimeError('Run without -O so checks are active')
PTS=range(1,16)
BASIS=(1,2,4,8)
BIT_PAIRS=list(combinations(range(4),2))
B=33
ALL=frozenset((x,y,x^y) for x in PTS for y in PTS if x<y<(x^y))
def form(mask,x,y):
    return sum((((x>>i)&(y>>j))^((x>>j)&(y>>i)))&1
               for k,(i,j) in enumerate(BIT_PAIRS) if mask>>k&1)%2
def isotropic(mask):
    return frozenset(t for t in ALL if form(mask,*t[:2])==0)
ISO=[isotropic(c) for c in range(64)]
INACTIVE=ISO[B]
ACTIVE=ALL-INACTIVE
def nondeg(mask):
    return len(ISO[mask])==15 and all(any(form(mask,x,y) for y in BASIS) for x in PTS)
def active_at_every_point(H):
    return all(any(x in t for t in H) for x in PTS)
def two_regular_choices(lines):
    found=[]
    codes={t:sum(1<<(4*(x-1)) for x in t) for t in lines}
    # One nibble per point. A choice of ten lines cannot carry out of a nibble.
    target=int('2'*15,16)
    for h in combinations(sorted(lines),10):
        if sum(codes[t] for t in h)==target:
            assert Counter(x for t in h for x in t)=={x:2 for x in PTS}
            found.append(frozenset(h))
    return found
def apply(cols,x):
    y=0
    for i,c in enumerate(cols):
        if x>>i&1:y^=c
    return y
def maplines(cols,H):
    return frozenset(tuple(sorted(apply(cols,x) for x in row)) for row in H)
def compose(L,R):
    return tuple(apply(L,x) for x in R)
def relative(c):
    # B(x,T y) = C(x,y). Basis value i of C(-,y) gives bit i xor 1 in T y.
    return tuple(sum(form(c,v,y)<<(i^1) for i,v in enumerate(BASIS)) for y in BASIS)
def polar(H):
    return frozenset(tuple(x for x in PTS if all(form(B,x,y)==0 for y in t)) for t in H)
def petersen(H):
    # An explicit graph isomorphism to the graph on disjoint two-subsets of five.
    lines=sorted(H)
    labels=list(combinations(range(5),2))
    adj=lambda x,y: not set(x).isdisjoint(y)
    def visit(seq):
        if len(seq)==10:return seq
        for t in labels:
            if t in seq:continue
            if any(adj(lines[i],lines[len(seq)])==adj(prev,t) for i,prev in enumerate(seq)):
                continue
            a=visit(seq+[t])
            if a:return a
    lab=visit([])
    assert lab and len(set(lab))==10
    assert all(adj(lines[i],lines[j])!=adj(lab[i],lab[j]) for i,j in combinations(range(10),2))
    # Every graph contains a 5-cycle and is connected.
    assert all(adj(lines[i],lines[j]) or any(adj(lines[i],z) and adj(lines[j],z)
              for z in lines) for i,j in combinations(range(10),2))
    cycle=[(0,1),(2,3),(0,4),(1,2),(3,4)]
    assert all(adj(lines[lab.index(cycle[i])],lines[lab.index(cycle[(i+1)%5])]) for i in range(5))
    return lab
def symplectic():
    return [cols for cols in permutations(PTS,4) if all(form(B,cols[i],cols[j])==
             form(B,BASIS[i],BASIS[j]) for i,j in BIT_PAIRS)]
def key(H):
    return tuple(sorted(H))
def main():
    assert (len(ALL),len(ACTIVE),len(INACTIVE))==(35,20,15)
    # A unit active line is impossible under positive weights. For each candidate
    # the nine mixed points require weight nine, whereas the residual mass four
    # can supply at most eight. This also checks the combinatorial premise.
    for t in ACTIVE:
        u=next(iter(polar([t])))
        mixed=set(PTS)-set(t)-set(u)
        assert len(mixed)==9
        assert all(len(set(r)&mixed)<=2 for r in ACTIVE if set(r).isdisjoint(t))
    covers=two_regular_choices(ACTIVE)
    menus=two_regular_choices(INACTIVE)
    assert len(covers)==12 and len(menus)==6
    reference=frozenset(tuple(int(c,16) for c in line) for line in
        '189 1CD 246 28A 347 3CF 5AF 5BE 6BD 79E'.split())
    assert reference in menus
    sample=frozenset(tuple(row[:3]) for row in json.loads(Path(__file__).with_name(
        'weighted.json').read_text())[:10])
    assert sample in covers
    maps=symplectic()
    assert len(maps)==720
    assert {maplines(S,sample) for S in maps}==set(covers)
    assert {maplines(S,reference) for S in maps}==set(menus)
    certs=[]
    fibers=defaultdict(list)
    graph_cert={H:petersen(H) for H in [*covers,*menus]}
    for A in sorted(covers,key=key):
        candidates=[m for m in range(1,64) if A<=ISO[m]]
        assert len(candidates)==1
        C=candidates[0]
        D=C^B
        assert nondeg(C) and nondeg(D)
        S=INACTIVE & ISO[C]
        assert len(S)==5 and active_at_every_point(S)
        assert S==INACTIVE&ISO[D]==ISO[C]&ISO[D]
        P=INACTIVE-S
        A2=ACTIVE-A
        assert P in menus and A2 in covers
        assert ISO[C]==S|A and ISO[D]==S|A2
        assert polar(A)==A2 and polar(A2)==A
        assert all(polar([line])=={line} for line in S|P)
        T=relative(C)
        T2=compose(T,T)
        assert T2==tuple(a^b for a,b in zip(T,BASIS))
        assert compose(T,T2)==BASIS
        assert maplines(T,P)==A and maplines(T,A)==A2 and maplines(T,A2)==P
        assert all(maplines(T,[line])=={line} for line in S)
        assert all(form(B,x,apply(T,y))==form(C,x,y)==form(B,apply(T,x),y)
                   for x in PTS for y in PTS)
        assert all(form(B,apply(T2,x),apply(T,y))==form(B,x,y)
                   for x in PTS for y in PTS)
        assert all(set((x,apply(T,x),apply(T2,x))) in [set(t) for t in S] for x in PTS)
        R=next(cols for cols in maps if maplines(cols,P)==reference)
        L=compose(R,T2)
        dual=compose(R,T)
        assert maplines(L,A)==reference
        assert all(form(B,apply(L,x),apply(dual,d))==form(B,x,d)
                   for x in range(16) for d in range(16))
        assert all(form(B,apply(L,x),apply(L,y))==form(C,x,y) for x in PTS for y in PTS)
        fibers[P].append(A)
        certs.append(dict(sample=A==sample,C=C,D=D,T=T,spread=key(S),
            active=key(A),active_vertex_pairs=graph_cert[A],partner=key(A2),
            commuting=key(P),commuting_vertex_pairs=graph_cert[P],
            map_to_reference=L,offset_map=dual))
    assert len(fibers)==6 and all(len(v)==2 and not(v[0]&v[1]) for v in fibers.values())
    example=next(row for row in certs if row['sample'])
    print('PASS 184756 ten-line active subsets -> 12 weight-1/2 covers')
    print('PASS 3003 ten-line commuting subsets -> 6 Petersen menus')
    print('PASS each family is a single orbit of 720 symplectic maps')
    print('PASS every active cover maps linearly to the Menus.md representative')
    print('PASS all 6 fibers contain two polar complements and the form pencil cycles all three tens')
    print('sample', {k:example[k] for k in ['C','D','T','map_to_reference','offset_map']})
    with open('petersen.json','w') as f:
        json.dump(certs,f,indent=1)
if __name__=='__main__':
    main()
