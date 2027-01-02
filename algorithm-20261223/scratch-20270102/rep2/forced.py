import collections, itertools
exec(open('/tmp/claude-0/s/756915953289/scratchpad/rep2/standing.py').read().split("print(")[0])
nbr={x:[x^a for a in axes if B(a,x)] for x in range(1,256)}
Z=[x for x in range(1,256) if c(x)==0]; O=[x for x in range(1,256) if c(x)==1]
NO={o:set(nbr[o]) for o in O}
print("one-vertex neighbourhood sizes:",sorted(collections.Counter(len(NO[o]) for o in O).items()))
forced=[tuple(sorted(NO[o])) for o in O if len(NO[o])==2]
print("ones with exactly two zero neighbours (force that zero pair into the cycle):",len(forced))
fc=collections.Counter(v for e in forced for v in e)
print("zeros touched by more than two forced edges:",[v for v,k in fc.items() if k>2])
ones1=[o for o in O if len(NO[o])==1]
print("ones with a single zero neighbour:",ones1)
