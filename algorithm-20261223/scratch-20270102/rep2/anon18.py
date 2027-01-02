import itertools
# five-vertex minimum on K5
F=lambda x,y:(3*(x+y))%5
contacts=[(x,y) for x in range(5) for y in range(5) if x!=y]
maps=[(x,y) for x,y in contacts]
def aff(x,y): return lambda t:(x+(y-x)*t)%5
pres=all(F(m(a),m(b))==m(F(a,b)) for x,y in maps for m in [aff(x,y)] for a,b in contacts)
reach={(aff(x,y)(0),aff(x,y)(1)) for x,y in maps}==set(contacts)
shared=all(F(x,y) not in (x,y) for x,y in contacts)
cyc=[1]; 
for _ in range(4): cyc.append(F(0,cyc[-1]))
s5=all(F(p[a],p[b])==p[F(a,b)] for p in itertools.permutations(range(5)) for a,b in contacts)
print("K5 rule preserved by all 20 affine maps:",pres,"which reach every contact:",reach,"| answer is a third vertex:",shared,"| pivot-0 cycle:",cyc,"| preserved by all of S5:",s5)
# why 18
Q=lambda u:(u[0]&u[1])^(u[2]&u[3])^(u[4]&u[5])
dot=lambda a,u:sum(((a>>k)&1)&u[k] for k in range(6))%2
us=list(itertools.product((0,1),repeat=6))
f=lambda a:tuple(Q(u)^dot(a,u) for u in us)
idx={f(a):a for a in range(64)}
def turn(i):
    j=i^1
    return lambda u:tuple(u[k]^(u[j] if k==i else 0) for k in range(6))
upd_ok=True
for i in range(6):
    T=turn(i); j=i^1
    for a in range(64):
        g=tuple(Q(T(u))^dot(a,T(u)) for u in us)
        a2=a^((1^((a>>i)&1))<<j)
        upd_ok&= idx.get(g)==a2
# orbits: per 2-bit block, 11 fixed, {00,01,10} one orbit
blocks=lambda a:[(a>>(2*b))&3 for b in range(3)]
orbit_of=lambda a:tuple(int(x==3) for x in blocks(a))
orbits={}
for a in range(64): orbits.setdefault(orbit_of(a),[]).append(a)
best=None; sizes=[]
for k in range(0,9):
    for U in itertools.combinations(sorted(orbits),k):
        S=[a for o in U for a in orbits[o]]
        cov={a^b for a in S for b in S if a!=b}
        if cov>=set(range(1,64)):
            sizes.append(len(S))
            if best is None or len(S)<len(best[0]): best=(S,U)
chosen=[o for o in best[1]]
print("slot update a -> a + (1+a_i) e_j derived from the turn:",upd_ok,"| orbits:",len(orbits),"| smallest covering union:",len(best[0]),"orbits used (block==11 flags):",chosen)
src=[a for o in [(1,0,0),(0,1,0)] for a in orbits[o]]
src_ok={a^b for a in src for b in src if a!=b}>=set(range(1,64))
mins=[U for k in range(9) for U in itertools.combinations(sorted(orbits),k) if sum(len(orbits[o]) for o in U)==18 and {a^b for a in [x for o in U for x in orbits[o]] for b in [x for o in U for x in orbits[o]] if a!=b}>=set(range(1,64))]
print("the source's union (one of the first two blocks 11, third not):",len(src),"slots, covers:",src_ok,"| all 18-slot covering unions:",mins)
