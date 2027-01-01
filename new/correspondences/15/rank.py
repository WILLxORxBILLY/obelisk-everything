"""Universal one-edge construction and worst-case witnesses. Full nonzero roster tests."""
from itertools import product,combinations
def independent(cols):
    piv={}
    keep=[]
    for i,u in enumerate(cols):
        while u:
            k=u.bit_length()
            if k in piv:u^=piv[k]
            else:piv[k]=u;keep.append(i);break
    return keep
def construct(G,a,x):
    n=len(G);r=len(independent(G));actor=G[a]
    assert actor>>x&1
    P=[i for i in range(n)if actor>>i&1 and i!=x]
    if G.count(actor)>1 or len(P)<2:return []
    if r==2:
        p=P[0];q=next((j for j in P[1:] if G[j]!=G[x]),P[1])
        return [(p,),(q,a) if G[p]==G[q]==G[x] else (q,)]
    order=independent([G[x]]+[G[j] for j in P])
    chosen=[P[i-1] for i in order if i][:2]
    rows=[(i,)for i in chosen]
    cols=[G[x]]+[G[i]for i in chosen]
    for i in P:
        if len(rows)==2:break
        if i in chosen:continue
        z=next(k for k in range(n)if len(independent(cols+[G[k]]))>len(cols))
        assert not actor>>z&1
        rows.append((i,z));cols.append(G[i]^G[z])
    base=[(x,)]+rows+[(i,)for i in range(n)if i!=x]
    cols=[G[row[0]]^(G[row[1]] if len(row)>1 else 0)for row in base]
    keep=independent(cols)
    tests=[base[i]for i in keep if i]
    assert len(tests)==r-1 and tests[:2]==rows
    return tests
def verify(G,a,x):
    n=len(G);T=construct(G,a,x)
    keys=[sum(1<<i for i in m)for m in T] if T else [1<<i for i in range(n)]
    # All Gram deltas at target x: star projection separates the desired
    # move iff the full matrix does (including the degree-two collision).
    code=lambda w:sum(((w&m).bit_count()%2)<<i for i,m in enumerate(keys))
    y=code(G[a]&~(1<<x))
    same=[(i,j) for i in range(n)for j in range(n) if (G[i]>>j)&1 and
          code((G[i]&~(1<<x))if j==x else ((G[i]>>x&1)<<j))==y]
    assert bool(T)==(y!=0 and same==[(a,x)]),(a,x,G,T,y,same)
def run():
    n=5;pairs=list(combinations(range(n),2));N=0
    for mask in range(1<<len(pairs)):
        G=[0]*n
        for i,(j,k) in enumerate(pairs):
            if mask>>i&1:G[j]|=1<<k;G[k]|=1<<j
        for a,x in product(range(n),repeat=2):
            if G[a]>>x&1:verify(G,a,x);N+=1
    print('all alternating five-role tables, directed hot requests',N)
    for d in [4,6,8]:
        n=(1<<d)-1
        G=[sum((((((x&85)<<1)^((x&170)>>1))&y).bit_count()%2)<<(y-1) for y in range(1,n+1))for x in range(1,n+1)]
        verify(G,0,1)
        print('rank',d,'roles',n,'reads',len(construct(G,0,1)),'paid',d-2)
if __name__=='__main__':run()
