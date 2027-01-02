"""Step 47's bit, the order sign and the order of firing. Items are bit masks, one to three cells."""
import itertools,random
pc=lambda x:bin(x).count('1')&1
def cell(n):
    m=2**n-1;return range(4**n),lambda u,v:pc((u&m)&(v>>n))^pc((u>>n)&(v&m))
def turn(a,V,B): return tuple(x^a if B(x,a) else x for x in V)
comp=lambda g,h:tuple(g[y] for y in h)          # h first, then g
def group(n):
    V,B=cell(n);gens=[turn(a,V,B) for a in V if a];e=tuple(V);L={e:0};fr=[e]
    while fr:
        nx=[]
        for g in fr:
            for t in gens:
                k=comp(t,g)
                if k not in L: L[k]=L[g]+1;nx.append(k)
        fr=nx
    return V,B,L
# 1. a record of a net move g: does anything that respects it swap an other pair?
for n in(1,2):
    V,B,L=group(n);bad=0;lens={}
    for g in L:
        fixes=any(g[y]==y for y in V if y)
        swaps=any(any(h[u]!=u and h[h[u]]==u and B(u,h[u]) for u in V) for h in L if comp(h,g)==comp(g,h))
        bad+=fixes!=swaps
        if not fixes: lens[L[g]]=lens.get(L[g],0)+1
    assert not bad
    print(f'1. cells={n}: over all {len(L)} moves, a direction at every crossing can be read exactly when no item is left fixed. Turns needed -> moves: {lens}')
def half(g,V,B):     # s(u,v)=B(u,w) where w+g(w)=v
    M={w^g[w]:w for w in V}
    return (lambda u,v:B(u,M[v])) if len(M)==len(V) else None
# 2. fire a frame once each, in any order: s(a_i,a_j) = "other, and a_j fired earlier", and 1 on itself
def frames(n,V):
    def rec(f,span):
        if len(f)==2*n: yield f;return
        for a in V:
            if a not in span: yield from rec(f+[a],span|{a^s for s in span})
    yield from rec([],{0})
def test(f,V,B):
    g=tuple(V)
    for a in f: g=comp(turn(a,V,B),g)
    s=half(g,V,B);assert s
    assert all(s(f[i],f[j])==(1 if i==j else B(f[i],f[j]) if j<i else 0) for i in range(len(f)) for j in range(len(f)))
    return s
for n in(1,2):
    V,B=cell(n);k=0
    for f in frames(n,V):
        s=test(f,V,B);k+=1
        if n==1 or k%40==0:
            assert all(s(u,v)^s(v,u)==B(u,v) for u in V for v in V) and all(s(u^w,v)==s(u,v)^s(w,v) for u in V for v in V for w in V)
            assert all(s(a,a^x)!=s(a^x,a) for a in V for x in V if B(a,x))
    print(f'2. cells={n}: all {k} ordered frames: the net move gives a half of B; between two actors it reads "other, and fired earlier"')
random.seed(1);V,B=cell(3)
for _ in range(40):
    f=[];sp={0}
    while len(f)<6:
        a=random.choice([a for a in V if a not in sp]);f.append(a);sp|={a^s for s in sp}
    s=test(f,V,B);assert all(s(u,v)^s(v,u)==B(u,v) for u in V for v in V)
print('2. cells=3: the same for 40 sampled ordered frames')
# 3. how many different results do the orders of one frame give? (mutually other / silent actors)
V,B=cell(2)
for name,f in(('two silent cells',[1,4,2,8]),('four mutually other',next(f for f in frames(2,V) if all(B(a,b) for a in f for b in f if a!=b))),('triangle and reader (15b)',next([u,v,t,w] for u in V for v in V for t in V for w in V if B(u,v)&B(u,t)&B(v,t)&B(w,t) and not B(w,u)|B(w,v)))):
    res=set()
    for p in itertools.permutations(f):
        g=tuple(V)
        for a in p: g=comp(turn(a,V,B),g)
        res.add(g)
    print(f'3. {name}: 24 orders give {len(res)} different net moves')
# 4. 15b's grown world: u,v,t,W marked. Which crossings still lack a direction?
_,_,L=group(2);u,v,t,w=f
S=[h for h in L if {h[x] for x in f}==set(f)]
lost={frozenset((a,h[a])) for h in S for a in V if h[a]!=a and h[h[a]]==a and B(a,h[a])}
print('4. grown world: symmetries',len(S),'; crossings with no direction',len(lost),'of 60; their targets',{a^b for a,b in map(tuple,lost)},'= u+v is',u^v)
# 5. marks: which sets of marked items (each known by name) tell a from a+x at every crossing? By comparison with the marks.
for n in(1,2):
    V,B=cell(n);least=None
    for k in range(1,2*n+1):
        ok=[m for m in itertools.combinations([v for v in V if v],k) if all(any(B(a,i)!=B(a^x,i) for i in m) for a in V for x in V if B(a,x))]
        if ok and least is None: least=k
    print(f'5. cells={n}: named marks needed to settle every crossing: {least}')
# 6. one cell: how many records of each kind are there, and does it settle all three crossings?
V,B,L=group(1);e=tuple(V)
def orb(stab): return len(L)//len(stab)
swaps=lambda S:[(u,h[u]) for h in S for u in V if B(u,h[u]) and h[h[u]]==u]
for name,S in(('nothing',list(L)),('an unordered pair {u,v}',[h for h in L if {h[1],h[2]}=={1,2}]),('one marked item',[h for h in L if h[1]==1]),
              ('the net move of "u then v"',[h for h in L if comp(h,comp(turn(2,V,B),turn(1,V,B)))==comp(comp(turn(2,V,B),turn(1,V,B)),h)]),('a named pair (u,v)',[h for h in L if h[1]==1 and h[2]!=2])):
    lost={a^b for a,b in swaps(S)};print(f'6. one cell, record = {name}: {orb(S)} possible records; crossings settled {3-len(lost)} of 3')
# 7. the net move and "who fired first" are the same information, for every set of four independent actors on two cells
V,B=cell(2);seen=set()
for f in frames(2,V):
    if list(f)!=sorted(f): continue
    d={}
    for p in itertools.permutations(f):
        g=tuple(V)
        for a in p: g=comp(turn(a,V,B),g)
        first=frozenset((a,b) for i,a in enumerate(p) for b in p[i+1:] if B(a,b))
        d.setdefault(first,set()).add(g)
    assert all(len(s)==1 for s in d.values()) and len(set.union(*d.values()))==len(d);seen.add(len(d))
print('7. cells=2, all sets of four independent actors: the net move is the same information as who fired first in each other pair. Numbers of outcomes:',sorted(seen))
print('ALL PASS')
