import itertools, math
groups={'A':[1,7,24],'B':[2,22],'C':[3],'D':[4],'E':[5,20,21],'F':[6,18],'G':[8],'H':[9],'I':[23],'J':[26]}
required=[10,11,13,15,16,17,19,25]; free=[12,14]
assert sorted(sum(groups.values(),[])+required+free)==list(range(1,27))
L='ABCDEFGHIJ'
def expensive(on):
    o=lambda *g:all(x in on for x in g)
    if o('B','E') or o('C','G') or o('A','G','H'): return True
    BC_EG=o('B','C') or o('E','G')
    coral=o('A','B') or (o('H') and BC_EG); blue=BC_EG or (o('H') and o('A','B')); gold=o('A','G')
    if coral and (o('D','J') or o('F','I')): return True
    if blue and (o('D','F') or o('I','J')): return True
    if gold and (o('D','I') or o('F','J')): return True
    return False
pats=[frozenset(c) for k in range(11) for c in itertools.combinations(L,k)]
e={p:expensive(p) for p in pats}
assert all(e[p] <= e[q] for p in pats for q in pats if p<=q), "not monotone"
count=sum(math.prod((2**len(groups[g])-1) if g in p else 1 for g in L) for p in pats if e[p])*4
minimal=[p for p in pats if e[p] and not any(e[p-{g}] for g in p)]
sizes={}
for p in minimal:
    n=math.prod(len(groups[g]) for g in p); sizes[8+len(p)]=sizes.get(8+len(p),0)+n
# future-addition classes on group patterns
fut={p:tuple(e[p|q] for q in pats) for p in pats}
m=len(set(fut.values()))
print("selections needing 16:",count,"(source 219,012) | minimal group patterns:",len(minimal),"(17) | minimal selections by size:",dict(sorted(sizes.items())),"total",sum(sizes.values()),"(85: 7, 3, 42, 33)")
print("future classes on groups:",m,"| with the 8 required lines: 256 x",m,"=",256*m,"states ->",math.ceil(math.log2(256*m)),"bits (source 15)")
