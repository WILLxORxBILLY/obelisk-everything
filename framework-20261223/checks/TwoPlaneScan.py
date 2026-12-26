"""Profiles on exactly two charge planes (step 68). A plane is one started pair (meanings 1, 2, 3; 0 = neither). A word lists one meaning for each plane.
Plain Python."""
import itertools
def b1(x,y): return int(x!=0 and y!=0 and x!=y)
def B(a,b): return sum(map(b1,a,b))&1
def add(a,b): return tuple(x^y for x,y in zip(a,b))
def acts(a): return sum(x>0 for x in a)&1
def words(n): return itertools.product(range(4),repeat=n)
def zero(n): return (0,)*n
def span(S,n):
    r={zero(n)}
    for s in S: r|={add(x,s) for x in r}
    return r
def reach(start):
    S=set(start);todo=list(S)
    while todo:
        a=todo.pop()
        for x in list(S):
            if B(a,x):
                c=add(a,x)
                if c not in S: S.add(c);todo.append(c)
    return S
local=lambda n:[tuple(x if i==j else 0 for j in range(n)) for i in range(n) for x in(1,2,3)]
# 1. two-plane profiles that meet
for n in(3,4):
    T=[w for w in words(n) if sum(x>0 for x in w)==2]
    for a,b in itertools.combinations(T,2):
        A={i for i in range(n) if a[i]};C={i for i in range(n) if b[i]};m=A&C
        if len(m)==1: i,=m;assert (not B(a,b))==(a[i]==b[i])
        if not m: assert not B(a,b)
print('1. two such profiles that meet at one plane are silent to each other exactly when they use the same meaning there')
# 2. every maximal set of two-plane profiles on 3 and 4 planes
def cliques(T):
    N={v:{u for u in T if u!=v and not B(u,v)} for v in T};out=[]
    def rec(R,P,X):
        if not P and not X: out.append(R);return
        p=max(P|X,key=lambda u:len(N[u]&P))
        for v in list(P-N[p]): rec(R+[v],P&N[v],X&N[v]);P=P-{v};X=X|{v}
    rec([],set(T),set());return out
for n in(3,4,5):
    T=[w for w in words(n) if sum(x>0 for x in w)==2];kinds={}
    for K in cliques(T):
        used=[{w[i] for w in K}-{0} for i in range(n)];adj=[{j for w in K if w[i] for j in range(n) if j!=i and w[j]} for i in range(n)]
        for i in range(n):
            if len(adj[i])>=2: assert len(used[i])==1            # a plane joined to two others uses one meaning
            if len(used[i])>1: assert len(adj[i])==1             # sharing more than one meaning means sharing with one other only
        seen=set();comp=[]
        for i in range(n):
            if i in seen: continue
            c={i};todo=[i]
            while todo:
                for j in adj[todo.pop()]:
                    if j not in c: c.add(j);todo.append(j)
            seen|=c;comp.append((len(c),'all' if len(used[i])==3 else 'one' if used[i] else 'none'))
        k=tuple(sorted(comp));kinds[k]=kinds.get(k,0)+1
    print(f'2. {n} planes, full silent sets of two-plane profiles, as groups of planes (size, joined by all three meanings, by one, or not joined):',kinds)
# 3. acting together
for n in(2,3,4,5):
    jw=sorted({sum(x>0 for x in w) for w in words(n) if acts(w) and sum(x>0 for x in w)>1});print(f'3. {n} planes: charged profiles on more than one plane are on this many:',jw or 'none')
res=set()
for w in words(3):
    if all(w): res.add(len(reach(local(3)+[w])))
print('   three planes alone make',len(reach(local(3))),'meanings by firing; with one charged profile on all three, any of the 27:',res,'= all charged:',sum(acts(w) for w in words(3)))
r5=reach(local(5)+[(1,1,1,0,0),(0,0,1,1,1)]);print('   five planes, two charged three-plane profiles that share one plane:',len(r5),'of',sum(acts(w) for w in words(5)))
# 4. two planes with one member between them are a disclosed trace with its reader
def world(n,facts):
    sil=[w for w in words(n) if not any(B(w,f) for f in facts)];sp=span(facts,n);seen=set();c=[0,0]
    for w in sil:
        if w in seen: continue
        cl={add(w,s) for s in sp};assert len({acts(x) for x in cl})==1;seen|=cl;c[acts(w)]+=1
    return c[1],c[0]
print('4. profiles apart from the members: (charged, uncharged, counting neither)')
print('   one plane, and two more with one member between them:',world(3,[(0,1,1)]),'; step 62 with one disclosure: (10, 6)')
print('   one plane, and two such pairs of planes:',world(5,[(0,1,1,0,0),(0,0,0,1,1)]),'; step 62 with two: (36, 28)')
for f in [w for w in words(3) if any(w) and not acts(w)]: assert world(3,[f])==(10,6)
print('   and the same for each of the',sum(1 for w in words(3) if any(w) and not acts(w)),'possible members on three planes')
# 5. n planes joined to one more, h, that uses the meaning 1
for n in(1,2,3):
    J=zero(n)+(1,);sil=[w for w in words(n+1) if not B(w,J)];classes={min(w,add(w,J)) for w in sil}
    assert all(acts(w)!=acts(add(w,J)) for w in sil) and len(classes)==4**n
    ties=[tuple(1 if i==j else 0 for j in range(n))+(1,) for i in range(n)]
    print(f'5. {n} planes joined to h: silent to the meaning at h there are {len(classes)} profiles apart from it, each once charged and once uncharged; members at h: {len(ties)}')
# 6. which of a plane's own meanings leave all its two-plane profiles alone
own=lambda n,i:[tuple(x if j==i else 0 for j in range(n)) for x in(1,2,3)]
assert not [w for i in(0,1) for w in own(2,i) if not any(B(w,t) for t in((1,1),(2,2),(3,3)))]
assert all(len([w for w in own(3,0) if not any(B(w,t) for t in((m,y,0),(m,0,z)))])==1 for m in(1,2,3) for y in(1,2,3) for z in(1,2,3))
print('6. two planes joined by all three meanings: none of their own meanings leaves the members alone, so there is no kept i; a plane joined to two others has exactly one')
print('ALL PASS')
