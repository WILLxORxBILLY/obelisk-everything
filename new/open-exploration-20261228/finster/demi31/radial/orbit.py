import itertools
V=tuple(i for i in range(32) if not i.bit_count()%2)
def mat(p,t):
 return tuple(sum(1<<p[i] for i in range(5) if j>>i&1)^t for j in range(32))
def classes():
 perms=[mat(p,0) for p in itertools.permutations(range(5))]
 for k in range(1,17):
  todo={(0,)+b for b in itertools.combinations(V[1:],k-1)}
  while todo:
   a=min(todo)
   orb={tuple(sorted(p[i^j] for i in a)) for j in a for p in perms}
   todo-=orb
   yield a,len(orb)
