"""Integer truth-table checks of the local and mixed leading residue arguments."""
from itertools import product
from math import prod
G=[0,0,0,1,2,4,8,15]
def bit(a,b): return (a&b).bit_count()&1
def weighted(w,q):return sum((-1)**(bit(w,x)^(q and x==1)) for x in G)
W=[weighted(w,False)//4 for w in range(16)]
U=[weighted(w,True)//2 for w in range(16)]
def omega(a,b):return sum(bit(a,x)*bit(b,x)for x in G)%2
def diff(f,a,b,z):return f[z^a^b]-f[z^a]-f[z^b]+f[z]
for a,b,z in product(range(16),repeat=3):
    assert diff(U,a,b,z)%4==2*omega(a,b)
    assert diff(W,a,b,z)%2==omega(a,b)
assert all(any(omega(a,b)for b in range(16))for a in range(1,16))
print('PASS all 4096 polarized differences of the two local normalized scores')
def det(rows,n):
    rows=list(rows)
    for j in range(n):
        p=next((i for i in range(j,n) if rows[i]>>j&1),None)
        if p is None:return 0
        rows[p],rows[j]=rows[j],rows[p]
        for i in range(j+1,n):
            if rows[i]>>j&1:rows[i]^=rows[j]
    return 1
# Single B block degree two, two A marks on a four-dimensional ambient
# space. The complement wedge is computed by an independent determinant.
observed=[0,0]
for a,b in product(range(16),repeat=2):
    D=sum(prod(U[(bit(v,1<<i)^(2*bit(t,p)))] for i,p in enumerate((a,b)))
          *W[t]*(-1)**v.bit_count() for t in range(16) for v in range(4))
    w=sum(omega(1<<j,1<<k)*det((1<<j,1<<k,a,b),4)
          for j in range(4) for k in range(j+1,4))%2
    assert D%8==4*w
    observed[w]+=1
assert observed==[136,120]
print('PASS 256 mixed wedge tests, zero and nonzero residues',observed)
