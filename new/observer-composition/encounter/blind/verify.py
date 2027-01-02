"""Anonymous current-incidence policy and lower bounds. Run python3 -B verify.py."""
from itertools import permutations
from collections import Counter
from functools import lru_cache

E=(22,41,73,134,97,146,148,104)
axes=tuple(1<<i for i in range(8))
def B(a,b):
    return sum((a>>i&1)*(E[i]&b).bit_count()for i in range(8))%2
def gram(v):
    return tuple(sum(B(x,y)<<i for i,y in enumerate(v)) for x in v)
U=gram((14,13,11,7,16,32,64,128))
def edge(a,i,j):
    return (a[i]>>j)&1
def step(a,i,j):
    if not edge(a,i,j):return a
    z=a[i]^(1<<j)
    return tuple(y^(z if j==k else edge(a,i,k)<<j) for k,y in enumerate(a))
def apply(g,i,j):
    return g[:j]+(g[j]^(g[i] if B(g[i],g[j]) else 0),)+g[j+1:]
def auts(a,b=None):
    if b is None:b=a
    def walk(p):
        i=len(p)
        if i==8:
            yield p
            return
        for j in range(8):
            if j not in p and a[i].bit_count()==b[j].bit_count() and all(edge(a,i,k)==edge(b,j,l)for k,l in enumerate(p)):
                yield from walk(p+(j,))
    yield from walk(())
@lru_cache(None)
def fixed(a):
    auto=list(auts(a))
    f=[k for k in range(8) if all(s[k]==k for s in auto)]
    return tuple((i,j)for i,j in permutations(f,2)if edge(a,i,j))

word={E:"01 12 37 10 01 07 10 01 25 10 12", U:"01 12 10 01 06 10 01 17 10 12"}
def decode(w):
    return [tuple(map(int,h))for h in w.split()]
def sig(a,i,j):
    d=[x.bit_count() for x in a]
    def walks(k):return sum(d[l] for l in range(8) if edge(a,k,l))
    return d[i],d[j],walks(i),walks(j),(a[i]&a[j]).bit_count()
def generate():
    table=set()
    for G,w in word.items():
        a=G
        for i,j in decode(w):
            table.add(sig(a,i,j))
            a=step(a,i,j)
    assert len(table)==21
    return table
RULE=generate()
def enabled(a):
    return [(i,j) for i,j in permutations(range(8),2) if edge(a,i,j) and sig(a,i,j) in RULE]
def verify(G,g):
    A=list(auts(G))
    assert not fixed(G)
    starts={(p[0],p[1],p[2]) for p in A}
    assert sorted(set((i,j)for i,j,k in starts))==enabled(G)
    assert starts=={(i,j,k)for i,j,k in permutations(range(8),3)
                    if edge(G,i,j)*edge(G,i,k)*(1-edge(G,j,k))}
    for i,j in permutations(range(8),2):
        if not edge(G,i,j):continue
        x=step(G,i,j);y=step(x,j,i)
        assert any(p[i]==i and p[j]==j for p in auts(x,y))
    w=decode(word[G])
    for p in A:
        a=G;v=g
        for count,(s,t) in enumerate(w):
            i,j=p[s],p[t]
            choices=enabled(a)
            if count==1:
                assert choices==sorted((y,z)for x,y,z in starts if x==p[0] and y==p[1])
            if count>=2:assert choices==[(i,j)]
            assert (i,j) in choices
            if count==len(w)-1:
                assert (i,j)==(p[1],p[2]) and not edge(G,i,j)
                assert (v[p[0]],v[p[1]])==(g[p[0]],g[p[1]])
            v=apply(v,i,j)
            a=step(a,i,j)
            assert gram(v)==a
        assert not enabled(a)
    print('automorphisms',len(A),'first edges',len(enabled(G)),'handoffs',len(starts))
    print('prefix length',len(w)-1,'suffix including response',len(w)-2)
    print('signatures in trace order')
    a=G
    for i,j in w:
        print(i,j,*sig(a,i,j))
        a=step(a,i,j)
    # Replay the same attempts under omission, ignoring the permission filter.
    prefix=w[:-1];classes=Counter();full=v0=g
    for i,j in prefix:full=apply(full,i,j)
    for mask in range(1<<len(prefix)):
        v=v0
        for h,(i,j) in enumerate(prefix):
            if mask>>h&1:v=apply(v,i,j)
        if v==full:classes[tuple(h for h in range(len(prefix)) if not (mask>>h&1))]+=1
    print('deletions preserving every ordered grade',list(classes))
    assert set(classes)=={(),(4,9) if G==E else (3,8)}
    for keep in [True,False]:
        v=g
        for i,j in prefix:
            if (j<2)==keep:v=apply(v,i,j)
        assert not B(v[1],v[2])

# Bound all autonomous, terminating comparison-graph policies, including
# arbitrary graph functions far beyond the five statistics in this example.
def search(G,n):
    launch=step(G,0,1)
    start=step(launch,1,2)
    count=Counter()
    def visit(a,t,m,seen):
        if m+6-t>n:return
        if any(any(auts(a,z))for z in seen):
            count['repeat']+=1
            return
        if t==6:
            count['terminal']+=((1,2) in fixed(a))
            return
        want=(t%2,1-t%2)
        if want not in fixed(a) and m+6-t==n:
            count['blocked']+=1
            return
        for pair in fixed(a):
            if pair!=want and pair[1]<2:continue
            if pair!=want and m+6-t==n:continue
            visit(step(a,*pair),t+(pair==want),m+1,seen+(a,))
    visit(start,1,2,(G,launch))
    print('all lengths through',n,sorted(count.items()))
    assert count['terminal']==0

if __name__=='__main__':
    for n,G,g in [('E',E,axes),('U',U,(14,13,11,7,16,32,64,128))]:
        print(n)
        verify(G,g)
        search(G,len(decode(word[G]))-2)
    print('Anonymous policy checks passed.')
