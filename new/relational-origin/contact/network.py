"""Two graphs on the same roles. No free interaction on a missing edge."""
from itertools import combinations,product
from collections import deque,Counter
def pairs(n):return list(combinations(range(n),2))
def edges(n,m):return [e for t,e in enumerate(pairs(n))if m>>t&1]
def joint(n,D,G):
    # D edges, G current comparison set
    blocks=[{i}for i in range(n)]
    def spans(C,U,V):return any((u in U and v in V)or(v in U and u in V)for u,v in C)
    while True:
        e=next(((u,v)for u,v in combinations(blocks,2)if spans(D,u,v)and spans(G,u,v)),None)
        if e is None:return blocks
        u,v=e;u.update(v);blocks.remove(v)
def live(n,d,g):
    D=edges(n,d);G=edges(n,g)
    E=pairs(n);ids={e:i for i,e in enumerate(E)}
    bit=lambda x,y:1<<ids[min(x,y),max(x,y)]
    done=[];trees=[];parts=[{i}for i in range(n)]
    def same(i,j):return any(i in u and j in u for u in parts)
    def neighbors(x):return [y for a,y in trees if a==x]+[a for a,y in trees if y==x]
    def path(x,y,pre=None):
        if x==y:return [x]
        for z in neighbors(x):
            if z!=pre and (r:=path(z,y,x)):return [x]+r
    def hot(x,y):return bool(g&bit(x,y))
    def act(x,y):
        nonlocal g
        assert bit(x,y)&d and hot(x,y)
        for k in range(n):
            if x!=k!=y and hot(x,k):g^=bit(y,k)
        done.append((x,y,g))
    def feed(x,y):
        # Prepare children first. x does not change in any child subtree.
        for z in neighbors(y):
            if x!=z and hot(x,z):feed(y,z)
        act(x,y)
    def transport(t,x,y):
        assert hot(t,x)
        p=path(x,y)
        assert t not in p
        for u,v in zip(p,p[1:]):
            if not hot(t,v):feed(u,v)
            assert hot(t,v)and all(hot(a,b)for a,b in trees)
    while True:
        def pair(E,U,V):
            for x,y in E:
                if x in U and y in V:return x,y
                if x in V and y in U:return y,x
        found=False
        for U,V in combinations(parts,2):
            e=pair(D,U,V);f=pair(edges(n,g),U,V)
            if e and f:
                u,v=e;x,y=f;transport(y,x,u);transport(u,y,v)
                trees.append((u,v));assert hot(u,v)
                U.update(V);parts.remove(V);found=True;break
        if not found:break
    assert sorted(map(sorted,parts))==sorted(map(sorted,joint(n,D,G)))
    assert all(hot(a,b)for a,b in trees)
    if n>1:assert len(done)<=n*(n-1)*(n-2)//6
    # Add each requested extra edge, preserving tree, then reverse those additions.
    ready=g;phase=len(done)
    for x,y in D:
        if same(x,y) and not hot(x,y):
            cut=len(done);p=path(x,y)
            transport(x,p[1],y);assert hot(x,y)
            for i,j,_ in done[cut:][::-1]:act(i,j)
            assert g==ready
    return parts,trees,done,phase
def proof(n):
    E=pairs(n);allE=(1<<len(E))-1;N=allE+1
    idx={e:1<<i for i,e in enumerate(E)}
    bit=lambda i,j:idx[tuple(sorted((i,j)))]
    opts={}
    for i,j in E:
        for a,b in [(i,j),(j,i)]:
            opts[a,b]=[sum(bit(b,k)for k in range(n)if k!=b and k!=a and g&bit(a,k))for g in range(N)]
    def reach(t):
        s=1
        while True:
            h=s
            for i,j in edges(n,t):
                p=(1<<i)|(1<<j)
                if s&p:s|=p
            if s==h:return s==(1<<n)-1
    connected=[reach(t)for t in range(N)]
    allEdges=[edges(n,g)for g in range(N)]
    # Exact orbits for each permission graph. One spanning tree per connected
    # subgraph is not enough, so enumerate every requested subforest via subsets.
    forests=[m for m in range(N) if m.bit_count()+len(joint(n,allEdges[m],allEdges[allE]))==n]
    inside=[sum(1<<m for m in forests if m&g==m)for g in range(N)]
    orbits=universal=tot=0
    for d in range(N):
        allowed=[(1<<k,opts[i,j],opts[j,i])for k,(i,j)in enumerate(E)if d>>k&1]
        seen=set();cover=True
        for seed in range(N):
            if seed in seen:continue
            todo=[seed];seen.add(seed);orbit=[];union=0
            while todo:
                g=todo.pop();orbit.append(g);union|=g&d
                for m,a,b in allowed:
                    if not g&m:continue
                    for h in [g^a[g],g^b[g]]:
                        if h not in seen:seen.add(h);todo.append(h)
            orbits+=1
            blocks=joint(n,allEdges[d],allEdges[seed])
            expected=sum(1<<k for k,(i,j) in enumerate(E)if d>>k&1 and any(i in u and j in u for u in blocks))
            assert union==expected
            if connected[seed] and len(blocks)>1:cover=False
            covered=0
            for g in orbit:covered|=inside[d&g]
            assert covered==inside[expected]
            tot+=covered.bit_count()
            assert any(sum(1 for _ in joint(n,allEdges[d&g],allEdges[allE]))==len(blocks)for g in orbit)
            if n<=4:
                for g in orbit:live(n,d,g)
        assert cover==(not connected[allE^d])
        universal+=cover
    print('roles',n,'tables × permissions',N*N,'actual orbits',orbits,'universal menus',universal,'simultaneous forests',tot)
if __name__=='__main__':
    for n in range(2,6):proof(n)
