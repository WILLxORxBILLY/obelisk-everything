"""Necessity of seven further reads, allowing arbitrary reversible use of the source bits."""
from gate import *
rs=[L[1],L[6]]
assert [r['h']for r in rs]==[67,67]
zs=[134,185,231]
for r in rs:
    assert [read(layout(r,z),z)for z in zs]==[(1,1,1,1),(0,1,1,1),(1,0,1,1)]
def tables(r,z):
    v=layout(r,z)
    for a in H:
        for j in range(9):
            if j!=7:yield (0,a,j),[B(a^z,v[j])]*44
    for k in range(1,9):
        # Named actors, then numbered residents
        for j,b in [(i+10,a^z)for i,a in enumerate(H)]+[(i,a)for i,a in enumerate(v)if i!=7]:
            yield (k,k,j),[B(w['g'][k]^(z*(k%2)),b)for w in W]
def mask(seq):return sum(x<<i for i,x in enumerate(seq))
N=len(W);M=(1<<N)-1;root=M|(M<<N)
def panel(z):
    return {key:mask(a+b)for (key,a),(key2,b)in zip(*(tables(r,z)for r in rs)) if key==key2}
A,U,T=map(panel,zs)
assert len(A)==144
Q=set()
for key,g in A.items():
    k,_,j=key
    flips=[g^U[key],g^T[key]]
    assert all(x in (0,root)for x in flips) and not all(flips)
    m=int(bool(flips[0]))+2*bool(flips[1])
    if not k or k==8:
        assert g in (M,root-M,0,root)
        assert not m==2 or g in (0,root)
        continue
    # Complement columns are equivalent.
    Q.add((k,min(g,g^root),m))
# Give a tag split which also discharges u, at any cut. This relaxes the problem.
Q=sorted(Q)
@lru_cache(None)
def can(g,p,b,d):
    n=((g|(g>>N))&M).bit_count()
    if n==1:return d.bit_count()<=b
    if n>1<<b:return False
    tried=set()
    for k,col,m in [(p,M,1)]+Q:
        if k<p:continue
        h=col&g
        if h==g or not h or (h,d&~m) in tried:continue
        tried.add((h,d&~m))
        if can(h,k,b-1,d&~m) and can(g-h,k,b-1,d&~m):return True
    return False
for d in (0,1,2,3):
    a=can(root,1,6,d)
    print('obligations',d,'six reads feasible in relaxation',a)
    if d==3:assert not a
assert can(root,1,7,3)
print('subproblems',can.cache_info().currsize)
save('tail',dict(states=can.cache_info().currsize,columns=Q,worlds=zs,
    six=[can(root,1,6,d)for d in range(4)],seven=True))
