"""Independent proof checker for the role-free, arbitrary-pair contract. Python 3.12, stdlib."""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations, permutations, product
import math
if not __debug__:
    raise RuntimeError("Assertions must be enabled")
R=(22,41,73,134,97,146,148,104)
V=tuple(range(8))
P=tuple(permutations(V,2))
edges=list(combinations(V,2))
starts={'E':tuple(1<<i for i in V),'U':(14,13,11,7,16,32,64,128)}
menu=dict(zip('ABCDXY',((0,2),(1,2),(0,3),(1,3),(3,2),(2,3))))
Y=menu['Y']
def B(x,y):
    return sum((x>>i&1)*(R[i]&y).bit_count()for i in V)%2
def gram(g):
    return tuple(sum(B(x,y)<<j for j,y in enumerate(g))for x in g)
def live(s,a):
    i,j=a
    z=list(s)
    if B(s[i],s[j]):z[j]^=s[i]
    return tuple(z)
def step(g,a):
    i,j=a
    if not g[i]>>j&1:return g
    z=list(g)
    for t in V:
        if t!=j and g[i]>>t&1:
            z[j]^=1<<t
            z[t]^=1<<j
    return tuple(z)
def degree(g):return tuple(sorted(r.bit_count()for r in g))

# Canonicalization by equitable refinement and all permutations of unresolved cells.
def perms(g):
    colors=[r.bit_count()for r in g]
    while True:
        raw=[(colors[i],tuple(sorted(colors[j]for j in V if g[i]>>j&1)))for i in V]
        table={v:i for i,v in enumerate(sorted(set(raw)))}
        new=[table[x]for x in raw]
        if len(set(colors))==len(table):break
        colors=new
    cells=[[i for i in V if new[i]==j]for j in range(len(table))]
    for p in product(*(permutations(c)for c in cells)):yield sum(p,())
def rep(g,p):
    return tuple(sum(((g[i]>>j)&1)<<h for h,j in enumerate(p))for i in p)
@lru_cache(None)
def key(g):return min(rep(g,p)for p in perms(g))
def aut(g):
    return tuple(p for p in permutations(V)if all((g[i]>>j^g[p[i]]>>p[j])&1==0 for i,j in edges))
def orbit(H,a):return {(p[a[0]],p[a[1]])for p in H}
def stab(H,a):return tuple(p for p in H if all(p[i]==i for i in a))
@lru_cache(None)
def options(g):
    by=defaultdict(set)
    for a in P:by[key(step(g,a))].add(a)
    return {a:h for h in by.values()for a in h}
def read(g):return degree(g)not in {(3,)*8,(5,)*8,(1,4,4,4,4,5,5,5)}

def pulse(n):
    s=starts[n];g=gram(s);H=aut(g);o=orbit(H,Y)
    assert len(H)=={'E':48,'U':128}[n] and len(o)=={'E':24,'U':32}[n]
    assert not read(g)
    assert o==options(g)[Y] and options(step(g,Y))[Y]=={Y}
    assert all(gram(live(s,a))==step(g,a)for a in P)
    for a in P:
        h=step(g,a)
        assert read(h)==(a in o)
        for b in P:
            z=step(h,b)
            assert (read(h)and not read(z))==(a in o and b==a)
            if a in o and b==a:assert live(live(s,a),b)==s
    first,second={},{}
    for a in P:
        for tab,f,y in [(first,step(g,a),a in o),(second,step(step(g,Y),a),a!=Y)]:
            assert tab.setdefault(key(f),y)==y==read(f)
    print(n,'3136 contact pairs, accepted',len(o),'directed hits and exact undo. Opening group',len(H))
    # A four-attempt challenge using full graphs and all pairs.
    seq=[(0,1),(1,2),(1,2),(0,1)]
    sizes=[]
    for a in seq:
        assert options(g)[a]==orbit(H,a)
        sizes.append(len(options(g)[a]))
        H=stab(H,a);g=step(g,a)
    assert g==gram(s)and sizes==[len(o),2,1,1]
    print(n,'four-step challenge',sizes,'remaining opening stabilizer',len(H))
    return first,second

def combine(*tabs):
    z={}
    for tab in tabs:
        for g,v in tab.items():assert z.setdefault(g,v)==v
    return z

def flip(g,es):
    z=list(g)
    for i,j in es:z[i]^=1<<j;z[j]^=1<<i
    return tuple(z)
def fixed(first,second):
    # Lower bounds via discrepancy edges from the E opening graph.
    opening=key(gram(starts['E']))
    assert opening==(14,49,81,97,134,138,140,112)
    for phase,d in enumerate((first,second)):
        assert not d[opening]
        for es in [[(0,4),(0,5)]]+([[(0,4),(5,6)]]if phase else []):
            assert d[key(flip(opening,es))]
    # All possible matchings up to four edges or all single edges.
    def match(av):
        if not av:yield [];return
        for rest in match(av[1:]):yield rest
        for t in range(1,len(av)):
            for rest in match(av[1:t]+av[t+1:]):
                yield [(av[0],av[t])]+rest
    M=list(match(V))
    assert len(M)==764
    for d,masks in [(first,M),(combine(first,second),[[e] for e in edges])]:
        allowed={degree(h)for h,v in d.items()if v}
        for g,b in d.items():
            if not b:
                for m in masks:
                    z=flip(g,m)
                    if degree(z)in allowed:assert not d.get(key(z),False)
    print('Fixed scalar minima 24 forward, 27 return, 27 common. Total 51 with separate masks.')

def whole(n):
    seed=starts[n];G=gram(seed)
    # Full action on the 54 literal rosters.
    S=[seed]
    for s in S:
        for a in menu.values():
            z=live(s,a)
            assert gram(z)==step(gram(s),a)
            if z not in S:S.append(z)
    assert len(S)==54
    F={k:bytes(S.index(live(s,a))for s in S).ljust(256)for k,a in menu.items()}
    init=bytes(range(54))
    def action(w):
        p=init
        for a in w:p=p.translate(F[a])
        return p
    target=action('YBYBAYXDAXABXAYAY')
    assert target==action('ABXCXBYXDYAYDXCXYXA')==action('DXCXYXBXBYBYAXCDY')
    endpoint=step(G,Y)
    assert gram(S[target[0]])==endpoint
    # Traverse only those words determined by the entire fresh graph transcript.
    start=(G,aut(G));Q=[start];adj={}
    for g,H in Q:
        T={}
        for t,a in menu.items():
            if orbit(H,a)==options(g)[a]:
                y=step(g,a),stab(H,a)
                if y not in Q:Q.append(y)
                T[t]=y
        adj[g,H]=T
    win={s for s in Q if s[0]==endpoint}
    while True:
        w=win|{s for s in Q if set(adj[s].values())&win}
        if w==win:break
        win=w
    # Intersect with the whole-action specification. Product closure terminates.
    Q2=[(start,init)];visited={Q2[0]:''};reps=[]
    for s,v in Q2:
        assert v!=target
        if s[0]==endpoint:reps.append(visited[s,v])
        for t,z in adj[s].items():
            if z not in win:continue
            p=z,v.translate(F[t])
            if p not in visited:
                visited[p]=visited[s,v]+t;Q2.append(p)
    row=(len(Q),len(win),len(Q2),len(reps))
    assert row=={'E':(27,4,4,2),'U':(53,14,23,5)}[n]
    if n=='E':assert sum(len(set(adj[s].values())&win)for s in win)==3
    print(n,'reachable, coaccessible, products, terminal products',row,'examples',reps,'whole U impossible.')

def degree_test(rows):
    # Invariant Boolean functions on every labelled simple eight-graph.
    # Search in increasing degree. No division by the group order occurs.
    def bits(g):return sum((g[i]>>j&1)<<k for k,(i,j)in enumerate(edges))
    words=list(map(bits,rows))
    wanted=sum(y<<i for i,y in enumerate(rows.values()))
    moves=[]
    for j in range(7):
        p=list(V);p[j],p[j+1]=p[j+1],p[j]
        moves.append([edges.index(tuple(sorted((p[a],p[b]))))for a,b in edges])
    def orbit_column(L):
        active=[L];seen={L};ones=0
        for A in active:
            code=sum(1<<i for i in A)
            done.add(code)
            ones^=sum((code&v==code)<<j for j,v in enumerate(words))
            for p in moves:
                new=tuple(sorted(p[i]for i in A))
                if new not in seen:seen.add(new);active.append(new)
        return ones,len(active)
    basis={}
    def reduce(x):
        while x and x.bit_length()in basis:x^=basis[x.bit_length()]
        return x
    ranks=[]
    for d in range(7):
        done=set()
        for L in combinations(range(28),d):
            code=sum(1<<i for i in L)
            if code in done:continue
            ones,size=orbit_column(L)
            v=reduce(ones)
            if v:basis[v.bit_length()]=v
            if not reduce(wanted):
                print('Classes',len(rows),'full lower ranks',ranks,'first degree',d)
                return d
        assert len(done)==math.comb(28,d)
        ranks.append(len(basis))
    raise RuntimeError('No solution')

if __name__=='__main__':
    ef,es=pulse('E');uf,us=pulse('U')
    fixed(combine(ef,uf),combine(es,us))
    for n in starts:whole(n)
    assert [degree_test(d)for d in (combine(ef,es),combine(uf,us),combine(ef,es,uf,us))]==[5,5,6]
    print('Role-free checks passed.')
