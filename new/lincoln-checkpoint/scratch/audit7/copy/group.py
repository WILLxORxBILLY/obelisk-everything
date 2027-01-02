# Exact: the group of all words, acting on what every y becomes at once. If its order is as large as it can be, the y's are independent.
import itertools, sys, math
from sympy.combinatorics import Permutation, PermutationGroup
exec(open('/tmp/claude-0/s/717049487620/scratchpad/audit7/copy/shapes.py').read().split("if __name__=='__main__'")[0])
s=shapes[int(sys.argv[1])]; B=frame(4,s); T=lambda a,x:x^(a if B[a][x] else 0)
ys=range(1,16); gens=[]
for L in range(5): gens.append(Permutation([15*(y-1)+T(y if L==4 else 1<<L,x)-1 for y in ys for x in range(1,16)]))
G=PermutationGroup(gens); per=[]
for y in ys: per.append(PermutationGroup([Permutation([T(y if L==4 else 1<<L,x)-1 for x in range(1,16)]) for L in range(5)]))
D=[g.derived_subgroup() for g in per]; o=G.derived_subgroup().order(); m=math.prod(d.order() for d in D)
ok=all({B[y][x+1] for x in d.orbit(y-1)}=={0,1} for y,d in zip(ys,D))
print(s,'| sizes per y',sorted({g.order() for g in per}),'| even part of all words: as large as possible:',o==m,'| each y can answer both ways inside it:',ok)
