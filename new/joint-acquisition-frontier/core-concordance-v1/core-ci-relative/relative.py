# Import independent class replay (finite evidence).
from replay import R,T0,B,Q,app,span,seen,actors
from collections import deque,Counter
I=tuple(1<<i for i in range(8))
def comp(A,B):return tuple(app(A,x) for x in B)
def order(A):
    X=A;n=1
    while X!=I:X=comp(A,X);n+=1
    return n
def rank(A):return len(span(A)).bit_length()-1
def line(x,T):return frozenset((x,app(T,x),x^app(T,x)))
lines={line(a,T0) for a in range(1,256)}
# Every anisotropic scalar line has an order-three unitary acting
# as T there and identity on its Hermitian perpendicular.
gens=[]
for L in lines:
    a=min(L)
    if not Q(a):continue
    b=app(T0,a)
    def rot(x):
        u=x^(b if B(b,x) else 0)
        return u^(a if B(a,u) else 0)
    G=tuple(rot(x) for x in I);H=comp(G,G)
    assert comp(G,T0)==comp(T0,G) and order(G)==3
    gens.append((tuple(app(G,x) for x in range(256)),H))
assert len(gens)==40
group={I};q=deque([I])
while q:
    C=q.popleft()
    for tab,_ in gens:
        D=tuple(tab[x] for x in C)
        if D not in group:group.add(D);q.append(D)
print('unitary generation size',len(group));assert len(group)==77760
todo=set(seen);orbits=[]
while todo:
    seed=min(todo);o={seed};q=deque([seed]);todo.remove(seed)
    while q:
        S=q.popleft()
        for tab,H in gens:
            D=tuple(tab[app(S,x)] for x in H)
            if D not in o:o.add(D);q.append(D);todo.remove(D)
    S=seed; A=comp(T0,S);C=comp(S,T0)
    k=(len(o),rank(tuple(x^y for x,y in zip(T0,S))),order(A),rank(tuple(x^y for x,y in zip(A,C))),len(lines & {line(x,S) for x in range(1,256)}))
    orbits.append(k)
    if k[2]==4:
        G=A; H=comp(comp(T0,G),comp(T0,T0)); Z=comp(G,G)
        print('order4 witness S=',S,'G=',G,'H=',H,'Z=',Z)
        print('Q8 relations',comp(H,H)==Z,comp(G,H)==comp(Z,comp(H,G)),Z!=I)
        print('central fixed rank',rank(tuple(x^y for x,y in zip(Z,I))))
        third=comp(comp(T0,H),comp(T0,T0))
        print('third cyclic equals gh or hg',third==comp(G,H),third==comp(H,G))
print('relative orbits (size, rank difference, product order, commutator difference rank, common lines):')
for k in sorted(orbits):print(*k)
assert sum(k[0] for k in orbits)==4480 and sum(k[0] for k in orbits if k[3]==0)==322
