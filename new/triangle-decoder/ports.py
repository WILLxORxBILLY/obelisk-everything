"""Local Clifford verification in the ordered Majorana monomial basis."""
from itertools import product
from functools import reduce
from collections import Counter

# (support mask, exponent of i). A generator denotes a +1 stabilizer.
def mul(a,b):
    x,p=a
    y,q=b
    f=x
    while f:
        bit=f&-f
        p+=2*(y&(bit-1)).bit_count()
        f-=bit
    return x^y,(p+q)%4
def times(L):
    return reduce(mul,L,(0,0))
def Q(i):
    return 15<<(4*i),0
def B(i,j):
    return mul((1<<i,3),(1<<j,0))
def signed(g,b):
    return g[0],(g[1]+2*b)%4
def anti(g,h):
    return (g[0]&h[0]).bit_count()%2
def basis(G):
    rows={}
    for g in G:
        while g[0]:
            i=g[0].bit_length()
            if i not in rows:
                rows[i]=g
                break
            g=mul(g,rows[i])
        else:assert g==(0,0)
    return rows
def sign(G,g):
    C=basis(G)
    while g[0]:
        i=g[0].bit_length()
        if i not in C:return None
        g=mul(g,C[i])
    assert g[1]%2==0
    return g[1]//2
def project(G,g):
    p=next((i for i,y in enumerate(G) if anti(g,y)),None)
    if p is None:
        b=sign(G,g)
        assert b is not None
        return None if b else G
    a=G[p]
    return [g if i==p else mul(y,a) if anti(g,y) else y for i,y in enumerate(G)]
def graph(M,labels):
    state=[signed(B(i,j),b) for i,j,b in M]
    for t,b in labels.items():
        state=project(state,signed(Q(t),b))
        assert state is not None
    return state
def matching(C):
    # Ports carry two lanes each to their clockwise and counterclockwise neighbors.
    return [(4*x+2+j,4*C[(i+1)%len(C)]+j,0) for i,x in enumerate(C) for j in (0,1)]
def parity(M,C):
    t=times(signed(B(i,j),b) for i,j,b in M if i//4 in C)
    h=times(Q(i)for i in sorted(C))
    assert t[0]==h[0]
    return mul(t,h)[1]//2
def splice(M,X):
    # Measure B(i,j) on previously unmatched endpoints. The surviving edge
    # obeys B(a,b) B(i,j) = ± B(a,i) B(j,b), with sign from exact multiplication.
    M=M.copy()
    for i,j,t in X:
        u,v=[e for e in M if i in e[:2] or j in e[:2]]
        M.remove(u);M.remove(v)
        a,b=sorted(set(u[:2]+v[:2])-{i,j})
        g=times(signed(B(x,y),z)for x,y,z in (u,v,(i,j,t)))
        h=mul(g,B(a,b))
        assert h[0]==0 and h[1]%2==0
        M.append((a,b,h[1]//2))
    return M
def readspec(groups):
    if len(groups)==3:
        return [(4*x+2+j,4*groups[(i+1)%3][0]+j) for i,(x,_) in enumerate(groups) for j in (0,1)]
    if len(groups)==2:
        return [(4*groups[0][0]+j,4*groups[1][0]+j)for j in range(4)]
    return [(0,2),(1,3)]
def local(sizes):
    groups=[]
    start=0
    for size in sizes:
        groups.append(list(range(start,start+size)))
        start+=size
    M=sum(map(matching,groups),[])
    take=[g[0] for g in groups]
    keep=[x for g in groups for x in g[1:]]
    specs=readspec(groups)
    k=times(B(i,j)for i,j in specs)
    off=mul(k,times(Q(x)for x in take))
    assert off[0]==0 and off[1]%2==0
    count=0
    for L in product((0,1),repeat=start):
        if any(sum(L[j]for j in g)%2!=parity(M,g) for g in groups):continue
        G=graph(M,dict(enumerate(L)))
        for bits in product((0,1),repeat=len(specs)):
            H=G
            X=[(i,j,b)for (i,j),b in zip(specs,bits)]
            fair=0
            for i,j,b in X:
                g=signed(B(i,j),b)
                fair+=any(anti(g,y)for y in H)
                H=project(H,g)
                if H is None:break
            assert (H is not None)==((sum(bits)+off[1]//2+sum(L[x]for x in take))%2==0)
            if H is None:continue
            assert fair==len(bits)-1
            E=splice(M,X)
            assert parity(E,keep)==sum(L[x]for x in keep)%2
            if len(keep)>1:
                assert all(i//4!=j//4 for i,j,_ in E)
                assert set(Counter(tuple(sorted([i//4,j//4]))for i,j,_ in E).values())=={4 if len(keep)==2 else 2}
            K=graph(E,{x:L[x]for x in keep})+[signed(B(i,j),b)for i,j,b in X]
            assert len(basis(K))==len(basis(H))==2*start and all(sign(H,g)==0 for g in K)
            count+=1
    print('local',sizes,'frame offset',off[1]//2,'accepted sign/tag pairs',count)

def output():
    # Label the remaining ports left and right. Signed exchanges route
    # each matching edge to L_j,R_j. Edge phase flips are applied on R_j,
    # plus a spectator endpoint when odd. They commute with the left product.
    for bits in product((0,1),repeat=4):
        for a in (0,1):
            M=[(j,4+j,b) for j,b in enumerate(bits)]
            G=graph(M,{0:a,1:a^(sum(bits)%2)})
            flip=sum(b<<(4+j)for j,b in enumerate(bits)) | ((sum(bits)%2)<<8)
            if a:flip^=17
            assert flip.bit_count()%2==0
            H=[signed(g,anti(g,(flip,0)))for g in G]
            assert all(sign(H,g)==0 for g in graph([(j,4+j,0)for j in range(4)],{0:0,1:0}))
    print('32 final frames corrected')
if __name__=='__main__':
    for sizes in [(2,2,2),(2,2),(3,2),(3,),(2,)]:local(sizes)
    output()
