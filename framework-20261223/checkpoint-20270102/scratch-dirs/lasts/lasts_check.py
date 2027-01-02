# My own recount of some of Lincoln's round 60 counts: what every act leaves alone = kernel of the start's table over GF(2).
import random, itertools
def rank2(rows):
    rows=[r for r in rows if r]; rank=0; piv={}
    for r in rows:
        while r:
            h=r.bit_length()-1
            if h in piv: r^=piv[h]
            else: piv[h]=r; rank+=1; break
    return rank
def kernel_dim(n, other):  # other(i,j) -> bool, symmetric, no self
    rows=[sum(1<<j for j in range(n) if j!=i and other(i,j)) for i in range(n)]
    return n-rank2(rows)
# five each two other
print("five each two other:", kernel_dim(5, lambda i,j: True))
# E6 Dynkin diagram: chain 0-1-2-3-4 with 5 on 2
E6={(0,1),(1,2),(2,3),(3,4),(2,5)}; E6|={(b,a) for a,b in E6}
print("E6:", kernel_dim(6, lambda i,j: (i,j) in E6))
# rings of links: n links in a cycle, two links other iff they share one end
for n in (3,4,5,6,7,8): print("ring of", n, "links:", kernel_dim(n, lambda i,j: (i-j)%n in (1,n-1)))
# links on random connected graphs: (E - V + 1) + [V even]
random.seed(1); bad=0; tried=0
for _ in range(3000):
    V=random.randint(2,9); edges=set()
    for v in range(1,V): edges.add((random.randrange(v),v))
    for _ in range(random.randint(0,V*2)):
        a,b=random.sample(range(V),2); edges.add((min(a,b),max(a,b)))
    E=sorted(edges); m=len(E)
    k=kernel_dim(m, lambda i,j: len(set(E[i])&set(E[j]))==1)
    tried+=1; bad+= (k != (m-V+1)+(V%2==0))
print("links on %d random connected graphs: formula (E - V + 1) + [V even] fails in %d" % (tried,bad))
# L x L torus of links
for L in (3,4,5,6):
    pts=[(x,y) for x in range(L) for y in range(L)]; idx={p:i for i,p in enumerate(pts)}
    E=[(idx[(x,y)],idx[((x+1)%L,y)]) for x,y in pts]+[(idx[(x,y)],idx[(x,(y+1)%L)]) for x,y in pts]
    k=kernel_dim(len(E), lambda i,j: len(set(E[i])&set(E[j]))==1)
    print("torus of links L=%d: %d, formula L^2+1+[L even] = %d" % (L,k,L*L+1+(L%2==0)))
# square net of places: places other iff next on the L x L net, with and without wrap
for L in range(2,13):
    pts=[(x,y) for x in range(L) for y in range(L)]; idx={p:i for i,p in enumerate(pts)}
    def nb(wrap):
        def f(i,j):
            (a,b),(c,d)=pts[i],pts[j]
            dx=(a-c)%L if wrap else abs(a-c); dy=(b-d)%L if wrap else abs(b-d)
            if wrap: dx=min(dx,L-dx); dy=min(dy,L-dy)
            return dx+dy==1
        return f
    print("square net of places L=%2d: torus %3d, open %3d, claim %d" % (L, kernel_dim(L*L,nb(True)), kernel_dim(L*L,nb(False)), 2*L-1 if L%2 else 2*L))
