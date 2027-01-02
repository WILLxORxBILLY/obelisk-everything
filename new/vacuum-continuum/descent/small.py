"""Z3 arbitrary tables, including tag erasures. No presumed group."""
assert __debug__
import z3 as z
from itertools import product
def test(n,L):
 s=z.Solver()
 t={(x,i):[z.Bool('b%d_%d_%d'%(x,i,p)) for p in range(2)] for x in range(1<<n) for i in range(n)}
 def run(w):
    p=z.BoolVal(False);x=0
    for i in w+w:
        u=t[x,i];p=z.If(p,u[1],u[0]);x^=1<<i
    r=0
    for i in w:r^=1<<i
    s.add(p==bool(r.bit_count()%4 in [1,2]))
 for k in range(1,L+1):
    for w in product(range(n),repeat=k):run(w)
 base=s.check()
 s.add(z.Or(*[a==b for a,b in t.values()]))
 r=s.check()
 print(n,L,base,r,flush=True)
 assert base==z.sat and r==(z.sat if n==3 else z.unsat)
for n in [3,4]:test(n,n)
