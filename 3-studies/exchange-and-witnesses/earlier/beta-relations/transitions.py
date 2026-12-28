from beta import *
assert __debug__
import sys
if '--data' in sys.argv:
    print(*MASKS,*D['facets'],*D['minima'],*CLASSES)
    sys.exit()
for i in range(25856):
    assert code(decode(i))==i
    for j in range(1,27):
        s=merge(i,record([j]))
        assert decode(s)==decode(i)&MASKS[j-1]
        assert merge(s,s)==s
    for j,f in enumerate(D['facets']):
        a=record([z+1 for z in range(26) if f>>z&1])
        assert decode(a)==1<<j
        assert (beta(merge(i,a))==8)==bool((decode(i)>>j)&1)
assert record([])==record([12,14])
print('672256 single-line updates and 517120 distinguishing tests passed.')
for inside,extra in D['probes']:assert record(inside)==record(inside[1:])

groups={i:min(g) for g in D['groups'] for i in g}
patterns={tuple(sorted(groups[i+1] for i in range(26) if (v&~D['core'])>>i&1)) for v in D['minima']}
assert len(patterns)==17
print('17 distinct patterns after equivalent substitutions:',sorted(patterns))
