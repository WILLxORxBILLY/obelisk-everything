"""One guard on each target. Encoded values below are pairing tables."""
from itertools import product,permutations
from collections import Counter,deque
import runpy
P=runpy.run_path("prior30.py")
dot,pair,turn,T,L,E=(P[x] for x in ("dot","pair","turn","T","L","E"))
frames=[tuple(L[x]for x in f)for f in E]
# G states U,+,A,-. F states idle,rising,ready,falling.
# V contribution coefficients B(tag,p) and marker correction B(tag,z_empty).
def offsets(k,j):
    a=8<<j
    if k=='G':return [(a,1),(a,0),(a,0),(a,1)]
    if k=='F':return [(a,0),(0,0),(a,1),(0,0)]
    raise ValueError
def response(k,s,p,j,z):
    a,b=offsets(k,j)[s]
    return b^(z*pair(a,p))
def gate(c,g):return int(g==(0 if c else 2))
def edges(st,req,hot):
    g,z,f=st
    # Local clique arrows on intermediates, otherwise one live veto.
    if g in (1,3) or gate(req,g):yield 'G',((g+1)%4,z,f)
    if hot and (int(g in (0,3))^z)==0:yield 'Z',(g,1-z,f)
    if f in (1,3) or (f==0 and z) or (f==2 and not z):yield 'F',(g,z,(f+1)%4)
def frontier(start,req,h):
    seen=set(start);todo=list(start)
    while todo:
        for _,v in edges(todo.pop(),req,h):
            if v not in seen:seen.add(v);todo.append(v)
    return seen
def audit():
    Z=(0,0,0);stats=Counter()
    for h in (0,1):
        s=frontier([Z],1,h)
        # Remove request at any cut. Replays include a losing lane's late raise.
        t=frontier(s,0,h)
        for req,C in [(0,t),(1,s)]:
            for x in C:
                g,z,f=x
                children=list(edges(x,req,h))
                if not children:assert x==((2,h,2*h) if req else Z)
                if req and f==2:assert z and h
            def paths(x,path=()):
                assert x not in path
                return max([len(path)]+[paths(y,path+(x,))for _,y in edges(x,req,h)])
            stats[h,req]=len(C),max(map(paths,C))
        # Longest trace from clean activation with arbitrary single release.
        def cost(x,r):
            return max([cost(x,0)if r else 0]+[1+cost(y,r) for _,y in edges(x,r,h)])
        assert cost(Z,1)==4+6*h
        for x in s:
            if x[2]!=2:continue
            for y in frontier([x],0,h):
                if y[2]==0:assert y in (Z,(3,0,0))
    print('reachable cells and maximum settling distance',sorted(stats.items()))
    for p,j,g,z,f,r in product(L,range(3),range(4),range(2),range(4),range(2)):
        a=8<<j
        hot=pair(a,p)
        if z and not hot:continue
        assert pair(p,a^(z*p))==hot
        expected=dict(edges((g,z,f),r,hot))
        for k,i in [('G',g),('F',f)]:
            # Enumerate all four arms at every tag, including attempted inverses.
            active=[]
            for u in range(4):
                v=(u+1)%4
                if i not in (u,v):continue
                val=(i!=v) if u%2 else (gate(r,i) if k=='G' else response(k,i,p,j,z))
                if val:active.append(i^u^v)
            assert active==([(i+1)%4] if k in expected else [])
        assert ('Z' in expected)==(hot and not response('G',g,p,j,z))
    print('all source, gate and flag arms including inverse attempts PASS')
def lower():
    # A cold guarded move could reverse on a common cold profile.
    hist=Counter(sum(not pair(p,a)and not pair(p,b)for p in L)
                 for a,b in product(range(64),repeat=2))
    assert min(hist)>0
    print('common cold profiles for all pairs',sorted(hist.items()))
    assert all(any(pair(p,8<<j)for j in range(3))for p in L)
    counts=[]
    for banks in runpy.run_path('prior31.py')['spaces']():
        counts.append(sum(all(any(pair(p,a)for a in v)for p in L)for v in banks))
    print('covering reference subspaces by rank',counts)
    assert counts==[0,0,0,30]
if __name__=='__main__':
    audit();lower()
