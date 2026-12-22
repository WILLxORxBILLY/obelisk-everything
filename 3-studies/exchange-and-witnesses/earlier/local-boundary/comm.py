"""Prove two-letter identities by reversal, cancellation and transitivity."""
def test(M,N=64):
    ids=list(range(N**2));cl=[[i] for i in ids];Q=[];steps=[]
    def union(a,b,reason=None):
        g=ids[a];h=ids[b]
        if g==h:return
        if len(cl[h])>len(cl[g]):g,h=h,g
        for v in cl[h]:ids[v]=g
        cl[g].extend(cl[h]);cl[h]=[]
        Q.append((a,b))
        if reason:steps.append(reason)
    def rev(x):return x//N+x%N*N
    for a in range(N):
        union(a*(N+1),0);union(a,a*N)
    for a,b,c in M:
        for x,y in [(a,b),(b,c),(a,c)]:
            union(N*x+y,x^y)
    while Q:
        p,r=Q.pop();union(rev(p),rev(r),('reverse',p,r))
        for t in [p,r]:
            a,b=divmod(t,N)
            for y in cl[ids[t]].copy():
                c,d=divmod(y,N)
                union(N*c+a,d*N+b,('turn',t,y))
    replay(M,N,steps)
    return sum(ids[i]==ids[rev(i)] for i in range(N**2)),sum(len(c)>0 for c in cl)

def replay(M,N,steps):
    # Check premises independently in order. Objects here are pairs of letters.
    parent={}
    def root(t):
        path=[]
        while t in parent:
            path.append(t);t=parent[t]
        for u in path:parent[u]=t
        return t
    def join(x,y):
        x,y=root(x),root(y)
        if x!=y:parent[x]=y
    for x in range(N):
        join((x,x),(0,0));join((x,0),(0,x))
    for x,y,z in M:
        assert x^y==z
        for a,b,c in [(x,y,z),(y,z,x),(x,z,y)]:join((a,b),(0,c))
    for op,p,q in steps:
        a,b=divmod(p,N);c,d=divmod(q,N)
        assert root((a,b))==root((c,d))
        if op=='reverse':join((b,a),(d,c))
        else:
            assert op=='turn'
            join((c,a),(d,b))
    for a in range(N):
        for b in range(N):assert root((a,b))==root((b,a))
    print('Replayed',len(steps),'two-letter deductions.')
