import itertools
pal=(0,1,2)
surv=sorted({(x,y) for x in range(3) for y in range(3) if y!=2
             for n1 in range(3) for n2 in range(3) if n1 not in (x,y,2) and n2 not in (x,y,1)})
perms=list(itertools.permutations(range(3)))
def orbits(n): return len({min(tuple(p[c] for c in t) for p in perms) for t in itertools.product(range(3),repeat=n)})
ok=all(orbits(n)==(3**n+3)//6 for n in range(1,8))
print("gadget survivors (x,y):",surv,"(source (0,0),(1,1),(2,1)) | orbits = (3^n+3)/6 for n=1..7:",ok,"| n=10:",(3**10+3)//6)
