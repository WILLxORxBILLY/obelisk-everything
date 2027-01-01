"""Real sign algebra over the original eight. No floating point or random inputs."""
from itertools import combinations, permutations
from operator import xor
from functools import reduce, lru_cache
from collections import Counter
import json
J=(22,41,73,134,97,146,148,104)
E=tuple(1<<i for i in range(8))
def dual(x):return x^(15*((x&15).bit_count()%2))
U=tuple(map(dual,E))
BANKS=dict(E=E,U=U)
A=tuple(range(256))
def add(S):return reduce(xor,S,0)
M=[add(v for i,v in enumerate(J) if x>>i&1)for x in A]
def b(x,y):return (M[x]&y).bit_count()%2
def e(x,y):return ((x&y).bit_count()+sum(b(i,y&(i-1))for i in E if x&i))%2
def q(x):return e(x,x)
def span(S):
    T={0}
    for v in S:T|={x^v for x in T}
    return sorted(T)
R=(3,35)
V=R+(7,39,71,103)
G=R+(4,68)
G2=R+(19,83)
W=span(V)
L=span(V+(16,128))
H=(36,96,67,99,100)
def center(S):return [z for z in A if all(not b(z,x)for x in S)]
D=center(L)
P=D[1:]
assert len(set(M))==256 and len(W)==16 and W==span(G)
assert len(L)==64 and D==[0,63,134,185] and set(L)&set(D)=={0}
assert all(e(x,y)^e(y,x)==b(x,y)==(q(x)^q(y)^q(x^y)) for x in A for y in A)
assert all(q(z) for z in P) and all(b(x,y)for x,y in combinations(P,2))
assert all(q(x)for x in E+U+V+G+G2)and all(not q(x) for x in H)
assert all(b(x,y)for x,y in combinations(G2,2))
assert 3^16==19 and 19^64==83 and b(3,16) and b(19,64)
def coeff(v,a=1):return {v:a}
def mul(*fs):
    r=coeff(0)
    for f in fs:
        d=Counter()
        for x,u in r.items():
            for y,v in f.items():d[x^y]+=u*v*(-1)**e(x,y)
        r={x:y for x,y in d.items() if y}
    return r
def neg(f):return {x:-y for x,y in f.items()}
def corrected(z,x,y):return mul(coeff(z),{x:1,y:1})
def acts(X,z):return mul(X,coeff(z),X)
def check_contact(C):
    p,r,u,v=C
    assert len(span(C))==16 and b(p,r)==b(u,v)==1
    mask=''.join(str(b(i,j))for i in C[:2] for j in C[2:])
    outs=[]
    for z in P:
        X=corrected(z,p,r)
        assert mul(X,X)=={0:2}
        for t in A:
            # X includes sqrt(2) factor. Compare corrected inverse action
            # with the original minus-square inverse action.
            raw=corrected(0,p,r)
            assert acts(X,t)==(acts(raw,t)if b(z,t)else neg(acts(raw,t)))
        for w in P:
            Y=corrected(w,u,v)
            F=mul(X,Y);T=mul(Y,X)
            ratio=1 if F==T else -1 if F==neg(T)else 0
            assert ratio==((1 if z!=w else -1) if mask=='1111' else 0)
            assert mul(X,Y,Y,X)=={0:4}
            outs.append([z,w,ratio,sorted(mul(X,Y,X,Y).items())])
    return dict(mask=mask,parents=C,pairs=outs)
def calibration():
    def solve(C):return [a for a in A if all(b(a,x)==q(x)for x in C)]
    assert 3^7==4 and b(3,7)
    assert len(solve(V))==len(solve(G))==16 and not solve(V+G)
    assert all(all(b(a,x)==b(32,x)for x in W) for a in solve(V))
    assert all(all(b(a,x)==b(96,x)for x in W) for a in solve(G))
    assert not any(all(not b(a,x)for x in H)for a in solve(V))
    allowed=[a for a in solve(V+G2) if not b(a,16) and not b(a,128)]
    assert allowed==[22,41,144,175]
    assert [x for x in H if b(144,x)]==[67,99]
    # Regraded family lives inside original algebra through injection shift.
    for j in P:
        def F(x):return x^(j*b(144,x))
        assert len(set(map(F,L)))==len(L)
        assert all(q(F(x))==q(x)^b(144,x) for x in L)
        assert all(F(x)^F(y)==F(x^y) and b(F(x),F(y))==b(x,y) for x in L for y in L)
    return allowed

def shortest(F,z):
    path={a:[a]for a in F}
    order=list(F)
    for t in order:
        for c in F:
            if b(t,c) and t^c not in path:
                path[t^c]=path[t]+[c];order.append(t^c)
    supp=next(t for k in range(1,9)for t in combinations(F,k)if add(t)==z)
    cc=set(supp)
    while True:
        t={a^v for a,v in combinations(cc,2)if b(a,v)}-cc
        if not t:break
        cc|=t
    price=len(supp)-1+2*(z not in cc)
    assert len(path[z])==price+1
    return dict(word=path[z],cost=price,support=supp,affected=[a for a in F if b(a,z)])

def anonymous(F):
    # Isometries acting setwise on the roster, and those also marking W.
    dec={add(F[j] for j in s):s for k in range(9)for s in combinations(range(8),k)}
    assert len(dec)==256
    edges=[(i,j,b(F[i],F[j]))for i,j in combinations(range(8),2)]
    group=[];marked=[]
    for G0 in permutations(F):
        if not all(b(G0[i],G0[j])==r for i,j,r in edges):continue
        def h(x):return add(G0[i] for i in dec[x])
        group.append({z:h(z) for z in A})
        if sorted(map(h,W))==W:marked.append(G0)
    assert not any(all(a[z]==z for a in group)for z in A if q(z))
    assert marked==[F]
    return [len(group),len(marked)]

def joint():
    # A program with two requested outputs in <= 6 steps must have exactly
    # 7 leaves, contain no redundant gate and be an undirected tree.
    result={}
    for key,F in BANKS.items():
        for x,y in combinations(P,2):
            a,b0=map(lambda z:set(shortest(F,z)['support']),(x,y))
            assert len(a|b0)==7 and a&b0
            assert not q(add(a&b0)) or max(shortest(F,z)['cost']-len(s)+1 for z,s in [(x,a),(y,b0)])>0
    programs={
       'E':[(1,16),(2,8),(4,10),(8,128),(32,17),(14,136),(14,49)],
       'U':[(14,11),(13,7),(13,128),(11,141),(16,32),(5,48),(10,53)],
       'common':[(1,4),(2,8),(4,8),(16,32),(128,10),(5,48),(10,53),(12,138)]}
    def legal(x,y):return b(x,y) and b(dual(x),dual(y))
    for key,program in programs.items():
        held=set(BANKS[key]if key in BANKS else E)
        for i,j in program:
            assert i in held and j in held and b(i,j)
            if key=='common':assert legal(i,j)
            held.add(i^j)
        assert set(P)&held=={63,134}
    # No common 7-gate schedule can use leaf 64, which occurs in neither
    # output's support. Memoize reached sets for the other seven inputs.
    @lru_cache(None)
    def possible(S):
        r=7-(len(S)-7)
        missing=2-len(set(P)&set(S))
        if missing<=0:return True
        if missing>r:return False
        for i,j in combinations(S,2):
            y=i^j
            if legal(i,j)and y not in S and (r>missing or y in P):
                if possible(tuple(sorted(S+(y,)))):return True
        return False
    assert not possible(tuple(x for x in E if x!=64))
    # Four common gates to generate 134.
    held=set(E)
    for i,j in [(2,8),(4,8),(128,10),(12,138)]:
        assert i in held and j in held and legal(i,j)
        held.add(i^j)
    assert 134 in held
    return dict(programs=programs,sets=possible.cache_info().currsize)

if __name__=='__main__':
    c=calibration()
    trials=[check_contact(k) for k in ((39,103)+R,(71,7)+R,G,G2)]
    assert [r['mask']for r in trials]==['0101','1010','1111','1111']
    stats=joint()
    prices={name:{z:shortest(F,z)for z in center(W) if q(z)}for name,F in BANKS.items()}
    sym={k:anonymous(f)for k,f in BANKS.items()}
    print(json.dumps(dict(W=W,L=L,axes=P,lambdaMasks=c,cases=trials,joint=stats,prices=prices,anonymous=sym),sort_keys=True,indent=1))
