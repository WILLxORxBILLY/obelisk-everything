"""Independent controls for 95. No input beyond the constants in the reports."""
from itertools import combinations as choose, product, permutations
from fractions import Fraction as F
from functools import reduce
from operator import xor

if not __debug__: raise RuntimeError("use assertions")
X=lambda a:reduce(xor,a,0)
P=lambda x:x.bit_count()%2
basis=lambda n:tuple(1<<i for i in range(n))
def frames(n):
    # Orbit by orthogonal involutions. Check for completeness by counting
    # all n-cliques of the odd orthogonality graph independently.
    w=range(1,1<<n)
    odd={i for i in w if P(i)}
    nxt={i:{j for j in odd if i<j and not P(i&j)} for i in odd}
    def count(S,d):
        if not d:return 1
        return sum(count(S&nxt[i],d-1)for i in S)
    state={basis(n)}
    todo=[basis(n)]
    while todo:
        f=todo.pop()
        for a in set(w)-odd:
            g=tuple(sorted(v^a if P(v&a) else v for v in f))
            if g not in state:
                state.add(g)
                todo.append(g)
    assert count(odd,n)==len(state)
    return sorted(state)
def C(g,x,y,z):return sum(P(a&x)*P(a&y)*P(a&z)for a in g)%2
def reuse(n):
    E=basis(n)
    pairs=list(choose(range(n),2))
    T=list(choose(range(n-1),3))
    frameset=frames(n)
    def fixture(g):
        return tuple(tuple(X(a for a in g if a&x and a&y) for y in E)for x in E)
    good={fixture(g)for g in frameset}
    assert len(good)==len(frameset)
    def projector(M):
        # Symmetric, so use row Gram.
        return all(P(x&y)==int(bool(x&b))for x in M for b,y in zip(E,M))
    bad=[]
    seen=set()
    for bits in range(1<<len(T)):
        M=[[x&y for x in E] for y in E]
        for k,t in enumerate(T):
            if (bits>>k)&1:
                # Add the four triangles bounding this tetrahedron.
                for i,j,l in permutations(t+(n-1,),3):M[i][j]^=E[l]
        assert all(X(row)==x for row,x in zip(M,E))
        if not all(map(projector,M)):continue
        miss={t for t,(i,j)in enumerate(pairs) if not projector([x^y for x,y in zip(M[i],M[j])])}
        if miss:bad.append(miss)
        else:seen.add(tuple(map(tuple,M)))
    assert seen==good
    def panels(k):
        return [w for w in choose(range(len(pairs)),k)if all(m.intersection(w)for m in bad)]
    k=next(j for j in range(len(pairs)+1) if panels(j))
    assert not bad or (0,1,2) in panels(k)
    return (1<<len(T),len(seen)+len(bad),len(seen),k,len(panels(k)))
table=[reuse(n)for n in range(3,7)]
assert table==[(1,1,1,0,1),(2,2,2,0,1),(16,6,6,0,1),(1024,52,32,3,255)]
print("Forms, basis, frames, minimum extra, optima:",table)

E,U=basis(4),(14,13,11,7)
for k in range(1,4):
    def codes(g,Q):
        return {tuple(sum(P(x&a)*P(y&a)for a in A)%2 for x,y in Q) for A in choose(g,k)}
    Q=[(1,2),(1,4)if k==2 else (4,8)]
    assert not codes(E,Q)&codes(U,Q)
    for q in product(range(16),repeat=2):
        assert codes(E,[q])&codes(U,[q])
sep=0
for x,y,z in product(range(16),repeat=3):
    def v(a):return a%8^(7*(a//8))
    det=int(len({X(a)for r in range(4) for a in choose([v(x),v(y),v(z)],r)})==8)
    assert C(E,x,y,z)^C(U,x,y,z)==det
    sep+=det
assert sep==1344
print("Mask tests: all sizes and 768 one-query failures. Cube separations",sep)
for B,edge,echo,read in [([36,20,11,4,2,1],(5,9),(0,12),1),([22,41,73,134,97,146,148,104],(12,20),(97,109),64)]:
    n=len(B)
    def L(x):return X(b for j,b in enumerate(B)if x>>j&1)
    def H(a,b):return P(L(a)&b)
    def turn(a,b):return b^(H(a,b)*a)
    assert len({L(i) for i in range(2**n)})==2**n
    for i,g in enumerate([basis(n),U+basis(n)[4:]]):
        assert sum(H(a,b)for a,b in choose(g,2))==edge[i]
        for t in range(2**n):assert X(a for a in g if H(a,t))==L(t)
        v=X(turn(a,turn(16,turn(a,32)))^32 for a in g)
        assert v==echo[i] and H(read,v)==i
    print("Edges",edge,"echo",echo,"reader",read)
Q5=list(choose(basis(4),3))
def code(g):return sum(C(g,*q)<<i for i,q in enumerate(Q5))
F5=sorted(frames(5),key=code)
assert list(map(code,F5))==[0,1,2,4,8,15]
assert {code(g)^code(f) for g,f in choose(F5,2)}==set(range(1,16))
def adaptive(g):
    return (1,C(g,1,2,8)) if C(g,1,2,4) else (0,C(g,3,4,8),C(g,5,2,8))
assert len(set(map(adaptive,F5)))==6
Q6=[(1,2,4),(3,5,8),(3,5,16),(3,9,17),(5,9,17)]
assert len({tuple(C(g,*q) for q in Q6)for g in frames(6)})==32

edges=set(choose(range(6),2))
panel={}
for t in choose(range(1,16),3):
    for b in [0,1]:
        hit=tuple(i for i,g in enumerate(F5) if C(g,*t)==b)
        if len(hit)==2:panel.setdefault(hit,(t,b))
assert panel.keys()==edges
print("Rank-five two-frame events as (directions, response bit) in lexicographic edge order")
for e in sorted(edges):print(e,panel[e])

p=[F(-1,4)]+[F(1,4)]*5
r=[F(0)]+[F(1,5)]*5
def q(p):return {e:p[e[0]]+p[e[1]]for e in edges}
a,b=q(p),q(r)
def laws():
    for i,j in choose(range(6),2):
        yield q([F(int(k in (i,j)),2)for k in range(6)])
laws=list(laws())
assert all(any(d[e]==a[e] and d[f]==a[f] for d in laws) for e,f in choose(edges,2))
match=[m for m in choose(edges,3)if len(set().union(*m))==6]
assert len(match)==15 and all(sum(a[e] for e in m)==1 for m in match)
assert sum(a.values())==5 and a[0,1]+a[0,2]-a[1,2]==F(-1,2)
assert max(abs(a[e]-b[e]) for e in edges)==F(1,5)
assert sum((a[e]-b[e])**2 for e in edges)==F(3,10)
for u in [p,r,[F(1,6)]*6]:
    # Balanced star, six distinct W contacts, the last opposite to the first.
    m=[[int(i==j)-int({i,j}=={0,5})for i in range(6)] for j in range(6)]
    L=sum(u[i]*u[j]*(F(7,50)+max(0,(1+2*m[i][j])**2-1)) for i,j in product(range(6),repeat=2))
    assert L==2*sum(t*t for t in q(u).values())-F(93,50)
    print("Price reconstruction",str(L),"positive law",min(u)>=0)
print("All 105 pairs have positive-law fits. All 15 matching sums hold. Global p0 = -1/4.")
