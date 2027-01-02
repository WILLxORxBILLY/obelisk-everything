"""Frame file for orbits.c: the blocks (type, bit offset, width, colour id) and the free bits of a pattern's glue space.
Types: 0 = d4 (three split kinds, any relabeling), 1 = d_2k with k >= 3 (kind 1 = E1 fixed, kinds 2, 3 = X0, X1 may swap),
2 = e7 (one bit).  Colour id: equal for equal block names (d6 with d6, ...)."""
import sys
from classify3 import Pattern
name=sys.argv[1]; blocks=name.split('+'); nf=48-sum(7 if b=='e7' else 8 if b=='e8' else int(b[1:]) for b in blocks)
P=Pattern(blocks,nf); names=sorted(set(b for b,o,w in P.fields)); out=['%d %d %d %d'%(P.dim,P.g1(),len(P.fields),nf)]
for b,o,w in P.fields:
    t=0 if b=='d4' else (2 if b=='e7' else 1); out.append('%d %d %d %d'%(t,o,w,names.index(b)))
out.append(' '.join(str(P.foff+i) for i in range(nf)))
open(sys.argv[2],'w').write('\n'.join(out)+'\n'); print('\n'.join(out))
