# Agent-written, 2026-12-30. Checks for Fields.lean (the two fields for any number of pairs). Own code, no libraries.
# Tables over n wires (Law.lean's words): a charge (swap bits, mark bits) flips the bits where it swaps, then turns the sign
# by the bits where it marks. End i: wire i//2; exterior (Z on earlier wires, X on its wire) if i even, interior (J) if odd.
import random, itertools
random.seed(30)
def act(u,f,n):
    sw,mk=u; g={}
    for k in f:
        s=tuple(k[i]^(sw>>i&1) for i in range(n)); sign=(-1)**sum(s[i]&(mk>>i&1) for i in range(n)); g[k]=sign*f[s]
    return g
def end(i):
    w=i//2; return (1<<w, ((1<<w)-1)|((i%2)<<w))
ok=True
for n in range(1,5):
    for _ in range(40):
        a=[random.randint(-4,4) for _ in range(2*n)]
        f={k:random.randint(-5,5) for k in itertools.product((0,1),repeat=n)}
        T=lambda g:{k:sum(a[i]*act(end(i),g,n)[k] for i in range(2*n)) for k in g}
        lam=sum(a[i]*a[i]*(-1 if i%2 else 1) for i in range(2*n))
        ok&=T(T(f))=={k:lam*v for k,v in f.items()}
print('1 to 4 pairs: a combination of the ends squares to (exterior amounts squared) - (interior amounts squared):',ok)
